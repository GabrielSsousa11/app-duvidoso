import 'dart:io';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/bootstrap.dart';
import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_opener.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/legal_texts.dart';
import '../../security/data/attempt_limiter.dart';
import '../../security/services/app_lock_service.dart';
import '../data/privacy_service.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../../core/security/auth_guard.dart';

final privacyServiceProvider = Provider((ref) => PrivacyService(
      db: ref.watch(databaseProvider),
      files: ref.watch(secureFileStoreProvider),
      keys: ref.watch(keyManagerProvider),
      wipeCredentials: () async {
        await ref.read(credentialServiceProvider).clearAll();
        final store = ref.read(credentialStoreProvider);
        for (final scope in AuthenticationAttemptLimiter.allScopes) {
          await store.delete(AuthenticationAttemptLimiter.keyFor(scope));
        }
        await ref.read(biometricServiceProvider).disable();
      },
    ));

final _consents = StreamProvider((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.consentRecords)..orderBy([(t) => OrderingTerm.desc(t.at)])).watch();
});

final _audit = StreamProvider((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.auditLogs)
        ..orderBy([(t) => OrderingTerm.desc(t.at)])
        ..limit(50))
      .watch();
});

const _consentLabels = {
  'terms': 'Termos de Uso',
  'privacy_policy': 'Política de Privacidade',
  'health_data': 'Tratamento de dados de saúde',
  'guardian_consent': 'Consentimento do responsável',
};

class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appSettingsProvider).value;
    final consents = ref.watch(_consents).value ?? const <ConsentRecord>[];
    final df = DateFormat('dd/MM/yyyy HH:mm');
    Widget link(IconData i, String title, String route) =>
        ListTile(leading: Icon(i), title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: () => context.push(route));
    return Scaffold(
      appBar: AppBar(title: const Text('Central de privacidade')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ClinicalNotice(text: LegalTexts.sensitiveDataNotice),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Documentos',
          icon: Icons.description_outlined,
          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
          child: Column(children: [
            link(Icons.privacy_tip_outlined, 'Política de Privacidade (finalidades e bases legais)', '/legal/privacy'),
            link(Icons.gavel_outlined, 'Termos de Uso', '/legal/terms'),
            link(Icons.health_and_safety_outlined, 'Aviso sobre dados sensíveis', '/legal/sensitive'),
            link(Icons.history_toggle_off, 'Política de retenção', '/legal/retention'),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text('Versão ${LegalTexts.version}. ${LegalTexts.draftNotice}', style: Theme.of(context).textTheme.labelSmall),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Compartilhamento e permissões',
          icon: Icons.tune,
          child: Column(children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs?.lockScreenDetails ?? false,
              onChanged: (v) => ref.read(settingsRepositoryProvider).setBool(SettingKeys.notifLockScreenDetails, v),
              title: const Text('Mostrar detalhes das notificações na tela de bloqueio'),
              subtitle: const Text('Desativado por padrão para proteger informações de saúde.'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.notifications_outlined),
              title: const Text('Permissão de notificações'),
              subtitle: const Text('Necessária apenas para lembretes.'),
              trailing: TextButton(
                onPressed: () async {
                  final ok = await ref.read(notificationServiceProvider).requestPermission();
                  if (context.mounted) showSnack(context, ok ? 'Notificações permitidas.' : 'Permissão não concedida. Ajuste nas configurações do Android.');
                },
                child: const Text('Verificar'),
              ),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.photo_camera_outlined),
              title: Text('Permissão de câmera'),
              subtitle: Text('Solicitada somente ao capturar fotografias. Pode ser revogada nas configurações do Android.'),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.link_off),
              title: Text('Vínculos com profissionais e responsáveis'),
              subtitle: Text('Nenhum vínculo online ativo: seus dados não são compartilhados com terceiros.'),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Seus direitos',
          icon: Icons.verified_user_outlined,
          child: Column(children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.download_outlined),
              title: const Text('Exportar meus dados (portabilidade)'),
              subtitle: const Text('Arquivo JSON com todos os registros. Fotografias opcionais.'),
              onTap: () => _export(context, ref),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Corrigir minhas informações'),
              onTap: () => context.push('/profile/edit'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.mail_outline),
              title: const Text('Contato sobre privacidade'),
              subtitle: const Text(LegalTexts.contactEmail),
              onTap: () => Clipboard.setData(const ClipboardData(text: LegalTexts.contactEmail))
                  .then((_) => context.mounted ? showSnack(context, 'E-mail copiado.') : null),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.delete_forever_outlined, color: Theme.of(context).colorScheme.error),
              title: Text('Excluir conta e todos os dados', style: TextStyle(color: Theme.of(context).colorScheme.error)),
              subtitle: const Text('Também revoga o consentimento. Irreversível.'),
              onTap: () => _delete(context, ref),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Histórico de autorizações',
          icon: Icons.fact_check_outlined,
          child: consents.isEmpty
              ? const Text('Nenhum registro.')
              : Column(children: [
                  for (final c in consents)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(c.granted ? Icons.check_circle : Icons.cancel, color: c.granted ? Colors.green : Colors.grey),
                      title: Text(_consentLabels[c.consentType] ?? c.consentType),
                      subtitle: Text('${c.granted ? 'Concedido' : 'Revogado'} em ${df.format(c.at.toLocal())} · v${c.documentVersion}'),
                    ),
                ]),
        ),
        const SizedBox(height: 12),
        ExpansionTile(
          title: const Text('Registro de auditoria'),
          subtitle: const Text('Operações sensíveis, sem conteúdo clínico'),
          children: [
            for (final a in ref.watch(_audit).value ?? const <AuditLog>[])
              ListTile(dense: true, title: Text(a.action), subtitle: Text('${df.format(a.at.toLocal())} · ${a.entity}')),
          ],
        ),
      ]),
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    if (!await confirmIdentity(context, reason: 'Confirme para exportar seus dados') || !context.mounted) return;
    final withPhotos = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Exportar dados'),
        content: const Text('Deseja incluir cópias das fotografias (sem metadados)? Os arquivos exportados deixam de ser protegidos pela criptografia do app.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Somente dados')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Incluir fotos')),
        ],
      ),
    );
    if (withPhotos == null) return;
    final dir = Directory(p.join((await getTemporaryDirectory()).path, 'export_${DateTime.now().millisecondsSinceEpoch}'));
    await dir.create(recursive: true);
    final json = File(p.join(dir.path, 'ortholife_dados.json'));
    await json.writeAsString(await ref.read(privacyServiceProvider).exportJsonString(), flush: true);
    final files = [XFile(json.path, mimeType: 'application/json')];
    if (withPhotos) {
      final repo = ref.read(photoRepositoryProvider);
      for (final ph in await repo.all()) {
        final f = File(p.join(dir.path, 'foto_${DateFormat('yyyyMMdd_HHmm').format(ph.takenAt.toLocal())}_${ph.angle}.jpg'));
        await f.writeAsBytes(await repo.bytes(ph), flush: true);
        files.add(XFile(f.path, mimeType: 'image/jpeg'));
      }
    }
    await ref.read(auditProvider).log('privacy.export', 'all', detail: withPhotos ? 'with_photos' : 'data_only');
    await AuthGuard.external(() => SharePlus.instance.share(ShareParams(files: files, subject: 'Exportação de dados ORTHO LIFE')));
    Future<void>.delayed(const Duration(minutes: 2), () async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await confirmDialog(context,
        title: 'Excluir tudo?',
        message: 'Todos os registros, fotografias e chaves de criptografia deste aparelho serão apagados de forma irreversível. '
            'Considere exportar seus dados antes.',
        confirm: 'Excluir definitivamente',
        destructive: true);
    if (!ok || !context.mounted) return;
    final ctrl = TextEditingController();
    final typed = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Confirmação final'),
        content: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'Digite EXCLUIR para confirmar')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(c, ctrl.text.trim().toUpperCase() == 'EXCLUIR'), child: const Text('Confirmar')),
        ],
      ),
    );
    if (typed != true || !context.mounted) return;
    if (!await confirmIdentity(context, reason: 'Confirme para excluir a conta e todos os dados') || !context.mounted) return;
    await ref.read(notificationServiceProvider).cancelAll();
    await ref.read(privacyServiceProvider).deleteEverything(databaseFile: await databaseFile());
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        title: const Text('Dados excluídos'),
        content: const Text('Todos os dados foram apagados deste aparelho. O aplicativo será fechado.'),
        actions: [FilledButton(onPressed: () => SystemNavigator.pop(), child: const Text('Fechar'))],
      ),
    );
  }
}
