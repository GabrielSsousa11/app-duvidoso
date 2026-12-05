import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/security_models.dart';
import '../services/app_lock_service.dart';
import '../services/security_recovery_service.dart';
import '../widgets/auth_panel.dart' show formatWait;
import 'method_flows.dart';

/// "Esqueci meu PIN/senha".
class RecoveryScreen extends ConsumerStatefulWidget {
  const RecoveryScreen({super.key});
  @override
  ConsumerState<RecoveryScreen> createState() => _RecoveryScreenState();
}

class _RecoveryScreenState extends ConsumerState<RecoveryScreen> {
  final _code = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  AppLockController get _lock => ref.read(appLockProvider.notifier);

  Future<void> _verify() async {
    if (_busy || _code.text.trim().isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final r = await _lock.verifyRecoveryCode(_code.text);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r.success) return _reset();
    setState(
      () => _error = r.status?.locked == true
          ? 'Muitas tentativas. Tente novamente em ${formatWait(r.status!.lockedFor!)}.'
          : 'Código inválido. Confira letras e números.',
    );
  }

  Future<void> _device() async {
    setState(() => _busy = true);
    final ok = await _lock.recoverWithDevice();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      await _reset();
    } else {
      setState(() => _error = 'Não foi possível confirmar com o bloqueio do aparelho.');
    }
  }

  /// Após comprovar a identidade, define o novo método.
  Future<void> _reset() async {
    final current = ref.read(appLockProvider).prefs.secret ?? SecretKind.pin;
    final info = await ref.read(biometricServiceProvider).capabilities();
    if (!mounted) return;
    var kind = current == SecretKind.device ? SecretKind.pin : current;
    final chosen = await chooseSecretKind(context, info, current: kind);
    if (!mounted) return;
    kind = chosen ?? kind;
    final secret = await createSecret(context, kind);
    if (secret == null || !mounted) {
      setState(() => _error = 'Recuperação confirmada, mas nenhum novo método foi definido. Toque em "Verificar" novamente.');
      return;
    }
    final code = await _lock.completeRecovery(kind, secret);
    if (code != null && mounted) await showRecoveryCode(context, code);
  }

  Future<void> _erase() async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Apagar dados deste aparelho?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Sem o PIN, a senha ou o código de recuperação, não é possível recuperar o acesso aos dados. '
              'Esta opção apaga TODOS os registros, fotografias e chaves deste aparelho para recomeçar. Não pode ser desfeita.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              decoration: const InputDecoration(labelText: 'Digite APAGAR para confirmar'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(c).colorScheme.error),
            onPressed: () => Navigator.pop(c, ctrl.text.trim().toUpperCase() == 'APAGAR'),
            child: const Text('Apagar tudo'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (ok != true) return;
    await ref.read(securityRecoveryServiceProvider).eraseEverything();
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final prefs = ref.watch(appLockProvider).prefs;
    final online = ref.read(securityRecoveryServiceProvider).onlineAccountRecoveryAvailable;
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar acesso')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Use o código de recuperação que você anotou ao criar o PIN ou a senha.', style: t.textTheme.bodyLarge),
            const SizedBox(height: 16),
            TextField(
              controller: _code,
              enabled: !_busy,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              enableSuggestions: false,
              onSubmitted: (_) => _verify(),
              decoration: const InputDecoration(labelText: 'Código de recuperação', hintText: 'XXXXX-XXXXX-XXXXX-XXXXX'),
            ),
            if (_error != null) ...[const SizedBox(height: 8), Text(_error!, style: TextStyle(color: t.colorScheme.error))],
            const SizedBox(height: 12),
            FilledButton(onPressed: _busy ? null : _verify, child: const Text('Verificar')),
            if (prefs.allowDeviceRecovery) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _busy ? null : _device,
                icon: const Icon(Icons.phonelink_lock_rounded),
                label: const Text('Usar o bloqueio de tela do aparelho'),
              ),
            ],
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  online
                      ? 'Você também pode redefinir pelo login da sua conta online.'
                      : 'Conta online: ainda não disponível. Seus dados ficam apenas neste aparelho, por isso a '
                            'recuperação depende do código ou do bloqueio de tela do aparelho (se você autorizou).',
                  style: t.textTheme.bodySmall,
                ),
              ),
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: _busy ? null : _erase,
              style: TextButton.styleFrom(foregroundColor: t.colorScheme.error),
              icon: const Icon(Icons.delete_forever_outlined),
              label: const Text('Não tenho como recuperar: apagar dados e recomeçar'),
            ),
          ],
        ),
      ),
    );
  }
}
