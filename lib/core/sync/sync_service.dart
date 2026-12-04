import 'dart:math';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../providers.dart';

/// Destino remoto (ex.: Supabase). A implementação real só é ligada quando o
/// operador configura URL/chave pública *anon* e o usuário autoriza a
/// sincronização. Nenhuma chave administrativa existe no app: as permissões
/// são impostas no servidor por RLS (supabase/migrations).
abstract interface class RemoteGateway {
  Future<void> upsert(String entity, String id, Map<String, Object?> payload);
  Future<void> delete(String entity, String id);
}

class RemoteUnavailable implements Exception {
  const RemoteUnavailable(this.reason);
  final String reason;
  @override
  String toString() => 'RemoteUnavailable($reason)';
}

/// Entidades que podem sair do aparelho, e apenas com autorização explícita.
const syncableEntities = {'prescriptions', 'instructions', 'appointments', 'reports'};

/// Fila de sincronização com repetição exponencial (30 s · 2^n, até 6 h).
class SyncService {
  SyncService({required this.db, required this.now, this.gateway, this.maxAttempts = 12});
  final AppDatabase db;
  final DateTime Function() now;
  final RemoteGateway? gateway;
  final int maxAttempts;

  static Duration backoff(int attempts) =>
      Duration(seconds: min(30 * pow(2, attempts).toInt(), const Duration(hours: 6).inSeconds));

  Future<void> enqueue({required String entity, required String entityId, required String operation, required String payload}) async {
    if (!syncableEntities.contains(entity)) {
      throw ArgumentError('Entidade não sincronizável: $entity');
    }
    if (operation != 'upsert' && operation != 'delete') throw ArgumentError('Operação inválida');
    // Coalesce: mantém só a operação mais recente de cada registro.
    await (db.delete(db.syncQueue)..where((t) => t.entity.equals(entity) & t.entityId.equals(entityId))).go();
    final t = now().toUtc();
    await db.into(db.syncQueue).insert(SyncQueueCompanion.insert(
        id: newId(), entity: entity, entityId: entityId, operation: operation, payload: payload, nextAttemptAt: t, createdAt: t));
  }

  Future<int> pending() async =>
      (await (db.selectOnly(db.syncQueue)..addColumns([db.syncQueue.id.count()])).getSingle()).read(db.syncQueue.id.count()) ?? 0;

  /// Processa itens vencidos. Retorna quantos foram enviados com sucesso.
  Future<int> flush({required bool userAuthorized, Map<String, Object?> Function(String payload)? decode}) async {
    final g = gateway;
    if (!userAuthorized || g == null) return 0;
    final t = now().toUtc();
    final due = await (db.select(db.syncQueue)
          ..where((q) => q.nextAttemptAt.isSmallerOrEqualValue(t) & q.attempts.isSmallerThanValue(maxAttempts))
          ..orderBy([(q) => OrderingTerm.asc(q.createdAt)]))
        .get();
    var sent = 0;
    for (final item in due) {
      try {
        if (item.operation == 'delete') {
          await g.delete(item.entity, item.entityId);
        } else {
          await g.upsert(item.entity, item.entityId, decode?.call(item.payload) ?? {'raw': item.payload});
        }
        await (db.delete(db.syncQueue)..where((q) => q.id.equals(item.id))).go();
        sent++;
      } on Object catch (e) {
        final attempts = item.attempts + 1;
        await (db.update(db.syncQueue)..where((q) => q.id.equals(item.id))).write(SyncQueueCompanion(
          attempts: Value(attempts),
          nextAttemptAt: Value(t.add(backoff(attempts))),
          // Apenas o tipo do erro: nunca o conteúdo (pode conter dados sensíveis).
          lastError: Value(e.runtimeType.toString()),
        ));
      }
    }
    return sent;
  }
}
