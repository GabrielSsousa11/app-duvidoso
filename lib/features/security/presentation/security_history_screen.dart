import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/widgets.dart';
import '../domain/security_models.dart';
import '../services/app_lock_service.dart';
import '../services/sensitive_route_guard.dart';

const _methodLabels = {
  'biometric': 'biometria',
  'pin': 'PIN',
  'password': 'senha',
  'device': 'credencial do aparelho',
  'recoveryCode': 'código de recuperação',
};

/// Histórico local de acesso (sem credenciais; retenção de 90 dias).
class SecurityHistoryScreen extends ConsumerWidget {
  const SecurityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(securityEventsProvider);
    final df = DateFormat("dd/MM/yyyy 'às' HH:mm");
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico de acesso'),
        actions: [
          IconButton(
            tooltip: 'Limpar histórico',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () async {
              if (!await confirmDialog(
                context,
                title: 'Limpar histórico?',
                message: 'Os registros de acesso deste aparelho serão apagados.',
                destructive: true,
              )) {
                return;
              }
              if (!context.mounted ||
                  !await confirmIdentity(
                    context,
                    reason: 'Confirme para limpar o histórico de acesso',
                    sensitivity: Sensitivity.security,
                  )) {
                return;
              }
              await ref.read(securityPrefsRepositoryProvider).clearEvents();
            },
          ),
        ],
      ),
      body: AsyncView(
        value: events,
        data: (list) => list.isEmpty
            ? const EmptyState(icon: Icons.history_rounded, title: 'Sem registros', message: 'Os acessos ao app aparecerão aqui.')
            : ListView.separated(
                padding: const EdgeInsets.all(8),
                itemCount: list.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final e = list[i];
                  final type = SecurityEventType.byName(e.eventType);
                  final m = _methodLabels[e.authenticationMethod];
                  return ListTile(
                    leading: Icon(
                      e.success ? Icons.check_circle_outline : Icons.error_outline,
                      color: e.success ? Colors.green.shade700 : Theme.of(context).colorScheme.error,
                    ),
                    title: Text(type.label),
                    subtitle: Text('${df.format(e.createdAt.toLocal())}${m != null ? ' · $m' : ''}'),
                  );
                },
              ),
      ),
    );
  }
}
