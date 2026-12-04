import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/sync/sync_service.dart';

import '../helpers/harness.dart';

class FakeRemote implements RemoteGateway {
  final store = <String, Map<String, Object?>>{};
  int failuresLeft = 0;
  @override
  Future<void> upsert(String entity, String id, Map<String, Object?> payload) async {
    if (failuresLeft-- > 0) throw const RemoteUnavailable('offline');
    store['$entity/$id'] = payload;
  }

  @override
  Future<void> delete(String entity, String id) async => store.remove('$entity/$id');
}

void main() {
  test('nada é enviado sem autorização do usuário', () async {
    final h = await Harness.create(DateTime(2026, 6, 10, 9));
    final remote = FakeRemote();
    final s = SyncService(db: h.db, now: h.clock.call, gateway: remote);
    await s.enqueue(entity: 'appointments', entityId: 'a1', operation: 'upsert', payload: '{"x":1}');
    expect(await s.flush(userAuthorized: false), 0);
    expect(remote.store, isEmpty);
    expect(await s.pending(), 1);
    await h.dispose();
  });

  test('backoff exponencial e envio após recuperação', () async {
    final h = await Harness.create(DateTime(2026, 6, 10, 9));
    final remote = FakeRemote()..failuresLeft = 2;
    final s = SyncService(db: h.db, now: h.clock.call, gateway: remote);
    Map<String, Object?> dec(String p) => jsonDecode(p) as Map<String, Object?>;
    await s.enqueue(entity: 'appointments', entityId: 'a1', operation: 'upsert', payload: '{"v":1}');
    await s.enqueue(entity: 'appointments', entityId: 'a1', operation: 'upsert', payload: '{"v":2}');
    expect(await s.pending(), 1, reason: 'coalesce por registro');
    expect(await s.flush(userAuthorized: true, decode: dec), 0);
    expect(await s.flush(userAuthorized: true, decode: dec), 0, reason: 'ainda em espera');
    h.clock.advance(SyncService.backoff(1));
    expect(await s.flush(userAuthorized: true, decode: dec), 0);
    h.clock.advance(SyncService.backoff(2));
    expect(await s.flush(userAuthorized: true, decode: dec), 1);
    expect(remote.store['appointments/a1'], {'v': 2});
    expect(await s.pending(), 0);
    await h.dispose();
  });

  test('entidades sensíveis não entram na fila', () async {
    final h = await Harness.create(DateTime(2026, 6, 10, 9));
    final s = SyncService(db: h.db, now: h.clock.call);
    expect(() => s.enqueue(entity: 'discomfort_logs', entityId: 'x', operation: 'upsert', payload: '{}'), throwsArgumentError);
    expect(SyncService.backoff(20), const Duration(hours: 6));
    await h.dispose();
  });
}
