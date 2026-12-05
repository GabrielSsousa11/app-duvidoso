import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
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
          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
          child: ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text('Segurança e acesso'),
            subtitle: const Text('Biometria, PIN, senha, bloqueio automático e privacidade da tela'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/security'),
          ),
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

}
