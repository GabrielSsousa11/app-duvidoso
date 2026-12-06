import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/security/secure_file_store.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../gamification/presentation/celebration.dart';
import '../data/photo_repository.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../../core/security/auth_guard.dart';

final photosProvider = StreamProvider((ref) => ref.watch(photoRepositoryProvider).watchAll());

/// Bytes decriptados em memória (nunca gravados em claro no disco).
final photoBytesProvider = FutureProvider.family<Uint8List, ProgressPhoto>((ref, photo) => ref.watch(photoRepositoryProvider).bytes(photo));

class EncryptedPhoto extends ConsumerWidget {
  const EncryptedPhoto({super.key, required this.photo, this.fit = BoxFit.cover});
  final ProgressPhoto photo;
  final BoxFit fit;
  @override
  Widget build(BuildContext context, WidgetRef ref) => ref.watch(photoBytesProvider(photo)).when(
        data: (b) => Image.memory(b, fit: fit, gaplessPlayback: true, semanticLabel: photoAngles[photo.angle]),
        loading: () => const Skeleton(height: double.infinity, radius: 0),
        error: (_, _) => const Center(child: Icon(Icons.broken_image_outlined)),
      );
}

class PhotosScreen extends ConsumerWidget {
  const PhotosScreen({super.key});

  Future<void> _addFrom(BuildContext context, WidgetRef ref) async {
    final angle = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const ListTile(title: Text('Qual ângulo?')),
          for (final e in photoAngles.entries) ListTile(title: Text(e.value), onTap: () => Navigator.pop(c, e.key)),
        ]),
      ),
    );
    if (angle == null || !context.mounted) return;
    try {
      final x = await AuthGuard.external(() => ImagePicker().pickImage(source: ImageSource.gallery));
      if (x == null) return;
      final bytes = await x.readAsBytes();
      await deleteTempFile(x.path); // cópia em texto claro do cache
      await ref.read(photoRepositoryProvider).add(bytes, angle: angle);
      final o = await ref.read(routineEngineProvider).onPhotoAdded();
      if (context.mounted) await celebrate(context, ref, o);
    } on FormatException catch (e) {
      if (context.mounted) showSnack(context, e.message);
    } on Object {
      if (context.mounted) showSnack(context, 'Não foi possível importar a foto.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(photosProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Fotografias'), actions: [
        IconButton(tooltip: 'Comparar', onPressed: () => context.push('/photos/compare'), icon: const Icon(Icons.compare_rounded)),
        IconButton(tooltip: 'Importar da galeria', onPressed: () => _addFrom(context, ref), icon: const Icon(Icons.add_photo_alternate_outlined)),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final angle = await showModalBottomSheet<String>(
            context: context,
            builder: (c) => SafeArea(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const ListTile(title: Text('Sequência fotográfica')),
                for (final e in photoAngles.entries.where((e) => e.key != 'other'))
                  ListTile(leading: const Icon(Icons.photo_camera_outlined), title: Text(e.value), onTap: () => Navigator.pop(c, e.key)),
              ]),
            ),
          );
          if (angle != null && context.mounted) context.push('/photos/capture?angle=$angle');
        },
        icon: const Icon(Icons.photo_camera_rounded),
        label: const Text('Capturar'),
      ),
      body: AsyncView<List<ProgressPhoto>>(
        value: photos,
        data: (list) {
          if (list.isEmpty) {
            return const EmptyState(
              icon: Icons.photo_camera_back_rounded,
              title: 'Comece sua linha do tempo',
              message: 'Registre fotos frontal, laterais e do sorriso. Elas ficam criptografadas apenas neste aparelho.',
            );
          }
          final byDay = <String, List<ProgressPhoto>>{};
          for (final ph in list) {
            byDay.putIfAbsent(dayKey(ph.takenAt), () => []).add(ph);
          }
          return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
            for (final e in byDay.entries) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(DateFormat("dd 'de' MMMM 'de' yyyy", 'pt_BR').format(parseDayKey(e.key)),
                    style: Theme.of(context).textTheme.titleSmall),
              ),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                children: [
                  for (final ph in e.value)
                    GestureDetector(
                      onTap: () => _open(context, ref, ph),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Stack(fit: StackFit.expand, children: [
                          EncryptedPhoto(photo: ph),
                          Positioned(
                            left: 6,
                            bottom: 6,
                            child: InfoPill(label: photoAngles[ph.angle]!, color: Colors.white),
                          ),
                        ]),
                      ),
                    ),
                ],
              ),
            ],
          ]);
        },
      ),
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref, ProgressPhoto ph) => Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (c) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            title: Text('${photoAngles[ph.angle]} · ${DateFormat('dd/MM/yyyy').format(ph.takenAt.toLocal())}'),
            actions: [
              IconButton(
                tooltip: 'Compartilhar',
                icon: const Icon(Icons.share),
                onPressed: () async {
                  if (!await confirmDialog(c,
                      title: 'Compartilhar fotografia?',
                      message: 'Uma cópia sem metadados será enviada pelo aplicativo que você escolher. Depois disso ela segue as regras desse aplicativo.')) {
                    return;
                  }
                  if (!c.mounted || !await confirmIdentity(c, reason: 'Confirme para compartilhar a fotografia')) return;
                  final bytes = await ref.read(photoRepositoryProvider).bytes(ph);
                  final dir = await getTemporaryDirectory();
                  final f = File(p.join(dir.path, 'ortholife_${ph.angle}.jpg'));
                  try {
                    await f.writeAsBytes(bytes, flush: true);
                    await AuthGuard.external(() => SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'image/jpeg')])));
                  } finally {
                    await deleteTempFile(f.path);
                  }
                },
              ),
              IconButton(
                tooltip: 'Excluir',
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  if (await confirmDialog(c, title: 'Excluir fotografia?', message: 'O arquivo criptografado será apagado.', destructive: true) &&
                      c.mounted &&
                      await confirmIdentity(c, reason: 'Confirme para excluir a fotografia')) {
                    await ref.read(photoRepositoryProvider).delete(ph);
                    if (c.mounted) Navigator.pop(c);
                  }
                },
              ),
            ],
          ),
          body: InteractiveViewer(child: Center(child: EncryptedPhoto(photo: ph, fit: BoxFit.contain))),
        ),
      ));
}
