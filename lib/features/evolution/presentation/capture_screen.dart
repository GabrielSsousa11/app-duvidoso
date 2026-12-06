import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/security/secure_file_store.dart';
import '../../../shared/widgets/widgets.dart';
import '../../gamification/presentation/celebration.dart';
import '../data/photo_repository.dart';
import 'photos_screen.dart';
import '../../../core/security/auth_guard.dart';

final _previous = FutureProvider.family<ProgressPhoto?, String>((ref, angle) => ref.watch(photoRepositoryProvider).latestForAngle(angle));

/// Captura com guias de enquadramento e sobreposição opcional da foto
/// anterior do mesmo ângulo. Sem filtros e sem reconhecimento facial.
class CaptureScreen extends ConsumerStatefulWidget {
  const CaptureScreen({super.key, required this.angle});
  final String angle;
  @override
  ConsumerState<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends ConsumerState<CaptureScreen> {
  CameraController? _controller;
  String? _error;
  bool _overlay = true;
  double _opacity = .35;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      // A permissão da câmera abre um diálogo do sistema: não deve rebloquear o app.
      final cams = await AuthGuard.external(availableCameras);
      if (cams.isEmpty) throw CameraException('none', 'Nenhuma câmera');
      final cam = cams.firstWhere((c) => c.lensDirection == CameraLensDirection.front, orElse: () => cams.first);
      final c = CameraController(cam, ResolutionPreset.high, enableAudio: false, imageFormatGroup: ImageFormatGroup.jpeg);
      await AuthGuard.external(c.initialize);
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() => _controller = c);
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.code == 'CameraAccessDenied'
          ? 'Permissão de câmera negada. Você pode permitir nas configurações do Android ou importar da galeria.'
          : 'Câmera indisponível neste aparelho.');
    } on Object {
      if (mounted) setState(() => _error = 'Câmera indisponível neste aparelho.');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _shoot() async {
    final c = _controller;
    if (c == null || _busy) return;
    setState(() => _busy = true);
    try {
      final x = await c.takePicture();
      final bytes = await x.readAsBytes();
      await deleteTempFile(x.path); // não deixa a foto em texto claro no cache
      await ref.read(photoRepositoryProvider).add(bytes, angle: widget.angle);
      final o = await ref.read(routineEngineProvider).onPhotoAdded();
      if (!mounted) return;
      await celebrate(context, ref, o);
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) showSnack(context, 'Não foi possível salvar a foto.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final prev = ref.watch(_previous(widget.angle)).value;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(photoAngles[widget.angle] ?? 'Foto'),
        actions: [
          if (prev != null)
            IconButton(
              tooltip: 'Sobreposição da foto anterior',
              onPressed: () => setState(() => _overlay = !_overlay),
              icon: Icon(_overlay ? Icons.layers : Icons.layers_clear),
            ),
        ],
      ),
      body: _error != null
          ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(_error!, style: const TextStyle(color: Colors.white), textAlign: TextAlign.center)))
          : _controller == null
              ? const Center(child: CircularProgressIndicator())
              : Column(children: [
                  Expanded(
                    child: Stack(fit: StackFit.expand, children: [
                      Center(child: CameraPreview(_controller!)),
                      if (prev != null && _overlay) Opacity(opacity: _opacity, child: EncryptedPhoto(photo: prev, fit: BoxFit.contain)),
                      IgnorePointer(child: CustomPaint(painter: _GuidePainter(widget.angle))),
                    ]),
                  ),
                  if (prev != null && _overlay)
                    Slider(value: _opacity, min: .1, max: .7, onChanged: (v) => setState(() => _opacity = v), semanticFormatterCallback: (v) => 'Opacidade ${(v * 100).round()}%'),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(_hint(widget.angle), style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: FloatingActionButton.large(
                      onPressed: _busy ? null : _shoot,
                      tooltip: 'Capturar',
                      child: _busy ? const CircularProgressIndicator() : const Icon(Icons.camera_alt_rounded),
                    ),
                  ),
                ]),
    );
  }

  String _hint(String a) => switch (a) {
        'front' => 'Sorria mostrando os dentes, olhando para a câmera. Alinhe os dentes à guia.',
        'right' => 'Vire o rosto para a esquerda para mostrar o lado direito dos dentes.',
        'left' => 'Vire o rosto para a direita para mostrar o lado esquerdo dos dentes.',
        _ => 'Sorriso natural, com boa iluminação e sem filtros.',
      };
}

class _GuidePainter extends CustomPainter {
  _GuidePainter(this.angle);
  final String angle;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: .7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final c = size.center(Offset.zero);
    final w = size.width * .75;
    canvas.drawOval(Rect.fromCenter(center: c, width: w, height: w * .45), p);
    canvas.drawLine(Offset(c.dx, c.dy - w * .3), Offset(c.dx, c.dy + w * .3), p..color = Colors.white.withValues(alpha: .35));
    canvas.drawLine(Offset(c.dx - w * .5, c.dy), Offset(c.dx + w * .5, c.dy), p);
  }

  @override
  bool shouldRepaint(_GuidePainter o) => o.angle != angle;
}
