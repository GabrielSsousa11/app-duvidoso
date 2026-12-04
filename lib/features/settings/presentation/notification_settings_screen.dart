import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/bootstrap.dart';
import '../../../app/providers.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';

final _permission = FutureProvider.autoDispose((ref) => ref.watch(notificationServiceProvider).permissionGranted());

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appSettingsProvider).value ?? const AppPrefs({});
    final s = ref.read(settingsRepositoryProvider);
    final granted = ref.watch(_permission).value;
    final quiet = prefs.quietStart != null && prefs.quietEnd != null;

    Future<void> pickTime(String key, int initial) async {
      final t = await showTimePicker(context: context, initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60));
      if (t != null) await s.set(key, '${t.hour * 60 + t.minute}');
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Notificações')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (granted == false)
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: const Text('As notificações estão bloqueadas no Android.'),
              trailing: TextButton(
                onPressed: () async {
                  await ref.read(notificationServiceProvider).requestPermission();
                  ref.invalidate(_permission);
                },
                child: const Text('Permitir'),
              ),
            ),
          ),
        SwitchListTile(
          value: prefs.notificationsEnabled,
          onChanged: (v) => s.setBool(SettingKeys.notifEnabled, v),
          title: const Text('Lembretes ativados'),
        ),
        const SizedBox(height: 8),
        SectionCard(
          title: 'Categorias',
          icon: Icons.category_outlined,
          child: Column(children: [
            for (final c in ReminderCategory.values)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: prefs.categoryEnabled(c.name),
                onChanged: prefs.notificationsEnabled ? (v) => s.setBool('${SettingKeys.notifCategoryPrefix}${c.name}', v) : null,
                title: Text(c.label),
              ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Horário silencioso',
          icon: Icons.bedtime_outlined,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: quiet,
              title: const Text('Não lembrar neste intervalo'),
              subtitle: const Text('Lembretes diários no intervalo são omitidos; lembretes únicos são adiados para o fim dele.'),
              onChanged: (v) async {
                if (v) {
                  await s.set(SettingKeys.notifQuietStart, '${22 * 60}');
                  await s.set(SettingKeys.notifQuietEnd, '${7 * 60}');
                } else {
                  await s.remove(SettingKeys.notifQuietStart);
                  await s.remove(SettingKeys.notifQuietEnd);
                }
              },
            ),
            if (quiet)
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => pickTime(SettingKeys.notifQuietStart, prefs.quietStart!),
                    child: Text('Início ${formatMinutesOfDay(prefs.quietStart!)}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => pickTime(SettingKeys.notifQuietEnd, prefs.quietEnd!),
                    child: Text('Fim ${formatMinutesOfDay(prefs.quietEnd!)}'),
                  ),
                ),
              ]),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Privacidade e frequência',
          icon: Icons.visibility_off_outlined,
          child: Column(children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: prefs.lockScreenDetails,
              onChanged: (v) => s.setBool(SettingKeys.notifLockScreenDetails, v),
              title: const Text('Mostrar conteúdo na tela de bloqueio'),
              subtitle: const Text('Desativado: aparece apenas "Lembrete do ORTHO LIFE".'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Lembrete de fotografia'),
              trailing: DropdownButton<int>(
                value: [0, 7, 14, 30].contains(prefs.photoEveryDays) ? prefs.photoEveryDays : 0,
                onChanged: (v) => s.set(SettingKeys.photoReminderDays, '$v'),
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Desligado')),
                  DropdownMenuItem(value: 7, child: Text('Semanal')),
                  DropdownMenuItem(value: 14, child: Text('Quinzenal')),
                  DropdownMenuItem(value: 30, child: Text('Mensal')),
                ],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Enviar notificação de teste'),
          onPressed: () => ref.read(notificationServiceProvider).showNow(
                key: 'test',
                title: 'Teste do ORTHO LIFE',
                body: 'As notificações estão funcionando.',
                lockScreenDetails: prefs.lockScreenDetails,
              ),
        ),
        TextButton(
          onPressed: () async {
            final n = await ref.read(reminderSyncProvider).resync();
            if (context.mounted) showSnack(context, '$n lembretes agendados.');
          },
          child: const Text('Reagendar todos os lembretes'),
        ),
      ]),
    );
  }
}
