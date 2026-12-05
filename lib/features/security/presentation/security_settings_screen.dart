import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../shared/widgets/widgets.dart';
import '../domain/security_models.dart';
import '../services/app_lock_service.dart';
import '../services/biometric_auth_service.dart';
import '../services/platform_security.dart';
import '../services/sensitive_route_guard.dart';
import 'method_flows.dart';

/// Perfil > Configurações > Segurança e acesso.
class SecuritySettingsScreen extends ConsumerWidget {
  const SecuritySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lock = ref.watch(appLockProvider);
    final p = lock.prefs;
    final info = ref.watch(deviceSecurityProvider).value;
    final ctrl = ref.read(appLockProvider.notifier);
    final appPrefs = ref.watch(appSettingsProvider).value ?? const AppPrefs({});
    final t = Theme.of(context);

    Future<bool> confirm(String reason) => confirmIdentity(context, reason: reason, sensitivity: Sensitivity.security);

    Future<void> enable() async {
      final kind = await chooseSecretKind(context, info);
      if (kind == null || !context.mounted) return;
      final secret = await createSecret(context, kind);
      if (secret == null || !context.mounted) return;
      final code = await ctrl.setMethod(kind, secret);
      if (code != null && context.mounted) await showRecoveryCode(context, code);
      if (context.mounted) showSnack(context, 'Proteção ativada.');
    }

    Future<void> changeMethod({SecretKind? sameKind}) async {
      if (!await confirm('Confirme para alterar o método de segurança') || !context.mounted) return;
      final kind = sameKind ?? await chooseSecretKind(context, info, current: p.secret);
      if (kind == null || !context.mounted) return;
      final secret = await createSecret(context, kind, change: kind == p.secret);
      if (secret == null || !context.mounted) return;
      final code = await ctrl.setMethod(kind, secret);
      if (code != null && context.mounted) await showRecoveryCode(context, code);
      if (context.mounted) showSnack(context, 'Método de segurança atualizado.');
    }

    Future<void> setBio(bool v) async {
      if (!await confirm(v ? 'Confirme para ativar a biometria' : 'Confirme para desativar a biometria')) return;
      final r = await ctrl.setBiometric(v);
      if (!context.mounted) return;
      if (r.success) {
        showSnack(context, v ? '${info?.biometricLabel ?? 'Biometria'} ativada.' : 'Biometria desativada.');
      } else if (r.kind != BioOutcomeKind.canceled && r.message != null) {
        showSnack(context, r.message!);
      }
    }

    final bioLabel = info?.biometricLabel ?? 'Biometria';
    final fallbackName = switch (p.secret) {
      SecretKind.pin => 'PIN',
      SecretKind.password => 'senha',
      SecretKind.device => 'credencial do aparelho',
      null => '',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Segurança e acesso')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StatusCard(active: p.effective, method: p.effective ? p.secret!.label : null, biometric: p.biometricEnabled ? bioLabel : null),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Bloqueio do aplicativo',
            icon: Icons.lock_outline,
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: p.effective,
                  title: const Text('Ativar bloqueio do aplicativo'),
                  subtitle: const Text('Pede autenticação ao abrir e ao voltar ao app.'),
                  onChanged: (v) async {
                    if (v) return enable();
                    if (!await confirm('Confirme para desativar o bloqueio')) return;
                    await ctrl.disableLock();
                    if (context.mounted) showSnack(context, 'Bloqueio desativado.');
                  },
                ),
                if (p.effective) ...[
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(switch (p.secret!) {
                      SecretKind.pin => Icons.pin_outlined,
                      SecretKind.password => Icons.password_rounded,
                      SecretKind.device => Icons.phonelink_lock_rounded,
                    }),
                    title: Text(p.secret!.label),
                    subtitle: Text(p.biometricEnabled ? 'Método alternativo à biometria' : 'Método principal'),
                  ),
                  if (p.secret == SecretKind.pin)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.edit_outlined),
                      title: const Text('Alterar PIN'),
                      onTap: () => changeMethod(sameKind: SecretKind.pin),
                    ),
                  if (p.secret == SecretKind.password)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.edit_outlined),
                      title: const Text('Alterar senha'),
                      onTap: () => changeMethod(sameKind: SecretKind.password),
                    ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.swap_horiz_rounded),
                    title: const Text('Configurar método alternativo'),
                    subtitle: const Text('PIN, senha ou credencial do aparelho'),
                    onTap: () => changeMethod(),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Biometria',
            icon: info?.biometricIcon ?? Icons.fingerprint,
            child: info == null
                ? const LinearProgressIndicator()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (info.biometricUsable)
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          secondary: Icon(info.biometricIcon),
                          value: p.biometricEnabled,
                          title: Text(bioLabel),
                          subtitle: Text(
                            !p.effective
                                ? 'Ative o bloqueio do aplicativo primeiro.'
                                : 'Com $fallbackName como alternativa. Validação feita pelo sistema; o app nunca acessa sua biometria.',
                          ),
                          onChanged: p.effective ? setBio : null,
                        )
                      else
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(info.biometricIcon, color: t.disabledColor),
                          title: Text(bioLabel),
                          subtitle: Text(info.biometricUnavailableReason ?? ''),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(_deviceSummary(info), style: t.textTheme.labelSmall),
                      ),
                    ],
                  ),
          ),
          if (p.effective) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Bloqueio automático e recuperação',
              icon: Icons.timer_outlined,
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Bloquear'),
                    trailing: DropdownButton<int>(
                      value: autoLockOptions.containsKey(p.autoLockSeconds) ? p.autoLockSeconds : 0,
                      onChanged: (v) async {
                        if (v == null || v == p.autoLockSeconds) return;
                        if (v > p.autoLockSeconds && !await confirm('Confirme para aumentar o tempo de bloqueio')) return;
                        await ctrl.updatePrefs((x) => x.copyWith(autoLockSeconds: v));
                      },
                      items: [for (final e in autoLockOptions.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.lock_clock_outlined),
                    title: const Text('Bloquear aplicativo agora'),
                    onTap: ctrl.lockNow,
                  ),
                  if (p.secret != SecretKind.device)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.key_rounded),
                      title: const Text('Gerar novo código de recuperação'),
                      subtitle: const Text('O código anterior deixa de funcionar.'),
                      onTap: () async {
                        if (!await confirm('Confirme para gerar um novo código de recuperação') || !context.mounted) return;
                        final code = await ctrl.regenerateRecoveryCode();
                        if (context.mounted) await showRecoveryCode(context, code);
                      },
                    ),
                  if (p.secret != SecretKind.device && (info?.deviceCredential ?? false))
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: p.allowDeviceRecovery,
                      title: const Text('Permitir recuperar com o bloqueio de tela do aparelho'),
                      subtitle: const Text('Quem souber o PIN do celular poderá redefinir o acesso ao app.'),
                      onChanged: (v) async {
                        if (!await confirm('Confirme para alterar a recuperação de acesso')) return;
                        await ctrl.updatePrefs((x) => x.copyWith(allowDeviceRecovery: v));
                      },
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          SectionCard(
            title: 'Privacidade da tela',
            icon: Icons.visibility_off_outlined,
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: p.protectRecentApps,
                  title: const Text('Ocultar conteúdo em segundo plano'),
                  subtitle: Text(
                    info?.os == 'ios'
                        ? 'Cobre o app no seletor de aplicativos. O iOS não permite bloquear capturas de tela.'
                        : 'Oculta o app em "Recentes" e bloqueia capturas de tela em todo o app.',
                  ),
                  onChanged: (v) async {
                    if (!v && !await confirm('Confirme para desativar a proteção de tela')) return;
                    await ctrl.updatePrefs((x) => x.copyWith(protectRecentApps: v));
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: p.protectSensitiveScreens,
                  title: const Text('Proteger áreas sensíveis'),
                  subtitle: const Text('Pede confirmação para ver fotos e para exportar, compartilhar ou excluir registros.'),
                  onChanged: (v) async {
                    if (!v && !await confirm('Confirme para desativar a proteção de áreas sensíveis')) return;
                    await ctrl.updatePrefs((x) => x.copyWith(protectSensitiveScreens: v));
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: p.hideNotificationContent,
                  title: const Text('Notificações discretas'),
                  subtitle: const Text('Ex.: "Você possui uma tarefa pendente no ORTHO LIFE." sem detalhes do tratamento.'),
                  onChanged: (v) => ctrl.updatePrefs((x) => x.copyWith(hideNotificationContent: v)),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: appPrefs.lockScreenDetails,
                  title: const Text('Mostrar notificações na tela de bloqueio do celular'),
                  subtitle: const Text('Desativado: o Android/iOS mostra apenas "conteúdo oculto".'),
                  onChanged: (v) => ref.read(settingsRepositoryProvider).setBool(SettingKeys.notifLockScreenDetails, v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Acessos',
            icon: Icons.devices_other_rounded,
            padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.history_rounded),
                  title: const Text('Histórico de tentativas de acesso'),
                  subtitle: const Text('Registro local dos últimos 90 dias.'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/security/history'),
                ),
                const ListTile(
                  leading: Icon(Icons.devices_rounded),
                  title: Text('Dispositivos conectados'),
                  subtitle: Text('Disponível quando a conta online for ativada. Hoje seus dados ficam somente neste aparelho.'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'O bloqueio impede o acesso pela interface do app. Os dados já ficam cifrados no aparelho '
            '(banco SQLCipher e arquivos AES-256-GCM) com chaves guardadas no cofre do sistema, '
            'independentemente do bloqueio. Nenhuma proteção é absoluta.',
            style: t.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _deviceSummary(DeviceSecurityInfo i) {
    final os = switch (i.os) {
      'android' => 'Android${i.sdk != null ? ' (API ${i.sdk})' : ''}',
      'ios' => 'iOS',
      _ => 'Sistema',
    };
    final strong = switch (i.strong) {
      BioStatus.ok => 'biometria forte disponível',
      BioStatus.noneEnrolled => 'biometria sem cadastro',
      BioStatus.noHardware => i.weakAvailable ? 'somente biometria de segurança básica' : 'sem biometria compatível',
      BioStatus.lockedOut => 'biometria bloqueada pelo sistema',
      BioStatus.updateRequired => 'biometria requer atualização',
      BioStatus.unavailable => i.weakAvailable ? 'somente biometria de segurança básica' : 'biometria indisponível',
    };
    final dev = i.deviceCredential ? 'bloqueio de tela configurado' : 'sem bloqueio de tela no aparelho';
    return 'Detectado: $os · $strong · $dev.';
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.active, this.method, this.biometric});
  final bool active;
  final String? method;
  final String? biometric;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final color = active ? t.colorScheme.primary : t.colorScheme.outline;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withValues(alpha: .15),
              child: Icon(active ? Icons.verified_user_rounded : Icons.shield_outlined, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(active ? 'Proteção ativa' : 'Proteção desativada', style: t.textTheme.titleMedium),
                  Text(
                    active
                        ? [?biometric, method!].join(' + ')
                        : 'Ative um método para proteger fotos, relatórios e históricos.',
                    style: t.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
