import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/widgets.dart';
import '../../gamification/domain/levels.dart';
import 'avatar.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final level = ref.watch(levelProvider);
    final devices = ref.watch(devicesProvider).value ?? const [];
    final streak = ref.watch(hygieneStreakProvider).value;
    final t = Theme.of(context).textTheme;
    Widget nav(IconData i, String title, String route, {String? subtitle}) => ListTile(
        leading: Icon(i),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(route));
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil'), actions: [
        IconButton(tooltip: 'Configurações', icon: const Icon(Icons.settings_outlined), onPressed: () => context.push('/settings')),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          ProfileAvatar(profile: profile, size: 72),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(profile?.displayName ?? 'Paciente', style: t.titleLarge),
              Text('Nível ${level.level} · ${levelTitle(level.level)}', style: t.bodyMedium),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: level.xpForNext == 0 ? 0 : level.xpIntoLevel / level.xpForNext),
              Text('${level.totalXp} XP no total', style: t.labelSmall),
            ]),
          ),
          IconButton(tooltip: 'Editar perfil', icon: const Icon(Icons.edit_outlined), onPressed: () => context.push('/profile/edit')),
        ]),
        if (streak != null) ...[
          const SizedBox(height: 12),
          Row(children: [FlameBadge(days: streak.current, milestoneIndex: streak.milestoneIndex), const SizedBox(width: 8), Expanded(child: Text('Recorde: ${streak.best} dias'))]),
        ],
        const SizedBox(height: 16),
        SectionCard(
          title: 'Tratamento',
          icon: Icons.medical_information_outlined,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 6, runSpacing: 6, children: [for (final d in devices) Chip(label: Text(d.label))]),
            if (profile?.orthodontistName != null) Text('Ortodontista: ${profile!.orthodontistName}'),
            if (profile?.clinicName != null) Text('Clínica: ${profile!.clinicName}'),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Atalhos',
          icon: Icons.apps,
          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
          child: Column(children: [
            nav(Icons.emoji_events_outlined, 'Medalhas', '/achievements'),
            nav(Icons.pets_outlined, 'Mascote Ortho', '/mascot'),
            nav(Icons.route_outlined, 'Jornada do tratamento', '/journey'),
            nav(Icons.picture_as_pdf_outlined, 'Relatórios', '/reports'),
            nav(Icons.support_agent, 'Assistente Ortho', '/assistant'),
            nav(Icons.medical_services_outlined, 'Profissional e responsáveis', '/professional'),
            nav(Icons.shield_outlined, 'Central de privacidade', '/privacy'),
            nav(Icons.settings_outlined, 'Configurações', '/settings'),
          ]),
        ),
      ]),
    );
  }
}
