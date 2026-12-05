import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/widgets.dart';

IconData _icon(String kind) => switch (kind) {
  'achievement' => Icons.military_tech_rounded,
  'challenge' => Icons.emoji_events_rounded,
  'elastic' => Icons.all_inclusive_rounded,
  _ => Icons.notifications_rounded,
};

/// Central de notificações do app (conquistas, desafios e avisos gerados
/// localmente). Textos genéricos, sem dados clínicos.
class NotificationCenterScreen extends ConsumerWidget {
  const NotificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inbox = ref.watch(inboxProvider);
    final repo = ref.read(adherenceRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificações'),
        actions: [
          IconButton(
            tooltip: 'Marcar todas como lidas',
            icon: const Icon(Icons.done_all_rounded),
            onPressed: () => repo.markAllRead(),
          ),
          IconButton(
            tooltip: 'Configurar lembretes',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () => context.push('/settings/notifications'),
          ),
        ],
      ),
      body: AsyncView(
        value: inbox,
        loading: const SkeletonList(),
        data: (list) => list.isEmpty
            ? const EmptyState(
                icon: Icons.notifications_none_rounded,
                title: 'Nenhuma notificação',
                message: 'Conquistas, desafios concluídos e avisos do app aparecem aqui.',
              )
            : ListView.separated(
                padding: const EdgeInsets.all(8),
                itemCount: list.length + 1,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  if (i == list.length) {
                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          if (await confirmDialog(
                            context,
                            title: 'Limpar notificações?',
                            message: 'As mensagens da central serão apagadas. Seus registros não são afetados.',
                          )) {
                            await repo.clearInbox();
                          }
                        },
                        icon: const Icon(Icons.delete_sweep_rounded),
                        label: const Text('Limpar central'),
                      ),
                    );
                  }
                  final n = list[i];
                  final unread = n.readAt == null;
                  return ListTile(
                    leading: Badge(isLabelVisible: unread, smallSize: 8, child: Icon(_icon(n.kind))),
                    title: Text(n.title, style: TextStyle(fontWeight: unread ? FontWeight.w700 : FontWeight.w400)),
                    subtitle: Text([?n.body, DateFormat("dd/MM 'às' HH:mm").format(n.createdAt.toLocal())].join(' · ')),
                    trailing: n.route == null ? null : const Icon(Icons.chevron_right_rounded),
                    onTap: () async {
                      await repo.markRead(n.id);
                      if (n.route != null && context.mounted) {
                        const tabs = {'/home', '/treatment', '/evolution', '/achievements', '/profile'};
                        tabs.contains(n.route) ? context.go(n.route!) : context.push(n.route!);
                      }
                    },
                  );
                },
              ),
      ),
    );
  }
}
