import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/security/app_authenticator.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appSettingsProvider).value ?? const AppPrefs({});
    final s = ref.read(settingsRepositoryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        SectionCard(
          title: 'Aparência',
          icon: Icons.palette_outlined,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('Sistema')),
                ButtonSegment(value: ThemeMode.light, label: Text('Claro')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Escuro')),
              ],
              selected: {prefs.themeMode},
              onSelectionChanged: (v) => s.set(SettingKeys.themeMode, v.first.name),
            ),
            const SizedBox(height: 16),
            const Text('Cor principal'),
            const SizedBox(height: 8),
            Wrap(spacing: 12, children: [
              for (final seed in ThemeSeed.values)
                Semantics(
                  label: seed.label,
                  selected: prefs.seed == seed,
                  button: true,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => s.set(SettingKeys.themeSeed, seed.name),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: seed.color,
                      child: prefs.seed == seed ? const Icon(Icons.check, color: Colors.white) : null,
                    ),
                  ),
                ),
            ]),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs.reduceMotion,
              onChanged: (v) => s.setBool(SettingKeys.reduceMotion, v),
              title: const Text('Reduzir animações'),
              subtitle: const Text('Desativa confetes e transições.'),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs.haptics,
              onChanged: (v) => s.setBool(SettingKeys.haptics, v),
              title: const Text('Vibração ao concluir tarefas'),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs.mascotEnabled,
              onChanged: (v) => s.setBool(SettingKeys.mascotEnabled, v),
              title: const Text('Mostrar o mascote Ortho'),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Segurança',
          icon: Icons.lock_outline,
          child: Column(children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs.biometricLock,
              onChanged: (v) => _toggleLock(context, ref, v),
              title: const Text('Bloquear o app com biometria ou PIN do aparelho'),
              subtitle: const Text('Digital ou reconhecimento facial, conforme o que estiver cadastrado no aparelho.'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              enabled: prefs.biometricLock,
              title: const Text('Bloquear após'),
              trailing: DropdownButton<int>(
                value: [0, 1, 5, 15].contains(prefs.autoLockMinutes) ? prefs.autoLockMinutes : 5,
                onChanged: prefs.biometricLock ? (v) => s.set(SettingKeys.autoLockMinutes, '$v') : null,
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Imediatamente')),
                  DropdownMenuItem(value: 1, child: Text('1 minuto')),
                  DropdownMenuItem(value: 5, child: Text('5 minutos')),
                  DropdownMenuItem(value: 15, child: Text('15 minutos')),
                ],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Mais',
          icon: Icons.more_horiz,
          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
          child: Column(children: [
            ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text('Notificações'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/settings/notifications')),
            ListTile(
                leading: const Icon(Icons.shield_outlined),
                title: const Text('Central de privacidade'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/privacy')),
            ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Sobre o ORTHO LIFE'),
                onTap: () => showAboutDialog(
                      context: context,
                      applicationName: 'ORTHO LIFE',
                      applicationVersion: '1.0.0',
                      applicationLegalese:
                          'Ferramenta de apoio à rotina ortodôntica. Não substitui avaliação ou orientação profissional.',
                    )),
          ]),
        ),
      ]),
    );
  }

  Future<void> _toggleLock(BuildContext context, WidgetRef ref, bool enable) async {
    final auth = AppAuthenticator();
    final methods = await auth.methods();
    if (enable && !methods.deviceSupported) {
      if (context.mounted) showSnack(context, 'Configure um bloqueio de tela no aparelho para usar este recurso.');
      return;
    }
    final r = await auth.authenticate('Confirme sua identidade para alterar o bloqueio');
    if (!r.success) {
      if (r.message != null && context.mounted) showSnack(context, r.message!);
      return;
    }
    await ref.read(settingsRepositoryProvider).setBool(SettingKeys.biometricLock, enable);
    if (enable && context.mounted) showSnack(context, 'Bloqueio ativado: use ${methods.description}.');
  }
}
