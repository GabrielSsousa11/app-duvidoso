import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/settings/settings_repository.dart';
import '../services/app_lock_service.dart';

const _dismissKey = '${SettingKeys.dismissedSuggestionPrefix}app_lock';

/// Sugestão opcional após o primeiro acesso: "Proteja seu sorriso".
class ProtectSmileCard extends ConsumerWidget {
  const ProtectSmileCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lock = ref.watch(appLockProvider);
    final prefs = ref.watch(appSettingsProvider).value;
    if (!lock.ready || lock.prefs.effective || prefs == null || prefs.raw.containsKey(_dismissKey)) {
      return const SizedBox.shrink();
    }
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: t.colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.shield_rounded, color: t.colorScheme.onPrimaryContainer),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Proteja seu sorriso',
                      style: t.textTheme.titleMedium?.copyWith(color: t.colorScheme.onPrimaryContainer, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Ative a biometria ou uma senha para manter suas informações odontológicas seguras.',
                style: TextStyle(color: t.colorScheme.onPrimaryContainer),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(onPressed: () => context.push('/settings/security'), child: const Text('Ativar proteção')),
                  TextButton(
                    onPressed: () => ref.read(settingsRepositoryProvider).set(_dismissKey, '1'),
                    child: const Text('Configurar depois'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
