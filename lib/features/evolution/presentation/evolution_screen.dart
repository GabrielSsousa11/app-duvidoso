import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../../treatment_journey/data/journey_repository.dart';
import 'photos_screen.dart';

final _stages = StreamProvider((ref) => ref.watch(journeyRepositoryProvider).watchStages());

class EvolutionScreen extends ConsumerWidget {
  const EvolutionScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(photosProvider).value ?? const [];
    final stages = ref.watch(_stages).value ?? const [];
    final current = JourneyRepository.currentStage(stages);
    final done = stages.where((s) => s.completedAt != null).length;
    Widget tile(IconData i, String title, String sub, String route, Color c) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(backgroundColor: c.withValues(alpha: .15), child: Icon(i, color: c)),
            title: Text(title, style: Theme.of(context).textTheme.titleMedium),
            subtitle: Text(sub),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(route),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Evolução')),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
        tile(Icons.photo_library_rounded, 'Fotografias', '${photos.length} fotos · linha do tempo e comparação', '/photos', OrthoColors.blue),
        tile(Icons.route_rounded, 'Jornada ortodôntica',
            current == null ? 'Defina as etapas do seu tratamento' : 'Etapa atual: ${current.name} · $done etapas concluídas', '/journey', OrthoColors.emerald),
        tile(Icons.healing_rounded, 'Diário de desconforto', 'Registros, intensidade e frequência', '/discomfort', OrthoColors.danger),
        tile(Icons.picture_as_pdf_rounded, 'Relatórios', 'Gere PDF para compartilhar com seu ortodontista', '/reports', OrthoColors.purple),
        const SizedBox(height: 8),
        const ClinicalNotice(
            text: 'A evolução fotográfica é apenas um registro visual. O app não estima movimentação dentária nem resultados clínicos.'),
      ]),
    );
  }
}
