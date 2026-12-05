import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../domain/security_policy.dart';
import '../widgets/pin_pad.dart';

/// Cria um PIN (4 ou 6 dígitos, 6 recomendado) com confirmação.
/// Retorna o PIN pelo `Navigator.pop`; quem chama decide como salvá-lo.
class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key, this.title = 'Criar PIN'});
  final String title;
  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  int _length = 6;
  String _first = '';
  String _current = '';
  String? _error;
  int _errorTick = 0;
  bool get _confirming => _first.isNotEmpty;

  void _digit(String d) {
    if (_current.length >= _length) return;
    setState(() {
      _current += d;
      _error = null;
    });
    if (_current.length == _length) _complete();
  }

  void _complete() {
    if (!_confirming) {
      final weak = pinWeakness(_current);
      if (weak != null) {
        setState(() {
          _error = weak;
          _current = '';
          _errorTick++;
        });
        return;
      }
      setState(() {
        _first = _current;
        _current = '';
      });
      return;
    }
    if (_current != _first) {
      setState(() {
        _error = 'Os PINs não coincidem. Comece de novo.';
        _first = '';
        _current = '';
        _errorTick++;
      });
      return;
    }
    Navigator.of(context).pop(_current);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final haptics = ref.watch(appSettingsProvider).value?.haptics ?? true;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!_confirming) ...[
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 6, label: Text('6 dígitos (recomendado)')),
                      ButtonSegment(value: 4, label: Text('4 dígitos')),
                    ],
                    selected: {_length},
                    onSelectionChanged: (v) => setState(() {
                      _length = v.first;
                      _current = '';
                      _error = null;
                    }),
                  ),
                  const SizedBox(height: 20),
                ],
                Text(_confirming ? 'Digite o PIN novamente' : 'Escolha um PIN de $_length dígitos', style: t.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  _confirming ? 'Para confirmar.' : 'Evite datas, sequências e números repetidos.',
                  style: t.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                PinDots(length: _length, filled: _current.length, errorTick: _errorTick),
                SizedBox(
                  height: 44,
                  child: Center(
                    child: _error == null
                        ? null
                        : Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: t.colorScheme.error),
                          ),
                  ),
                ),
                PinPad(
                  haptics: haptics,
                  onDigit: _digit,
                  onBackspace: () {
                    if (_current.isNotEmpty) setState(() => _current = _current.substring(0, _current.length - 1));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
