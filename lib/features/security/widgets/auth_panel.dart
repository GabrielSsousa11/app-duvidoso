import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../data/attempt_limiter.dart';
import '../domain/security_models.dart';
import '../services/app_lock_service.dart';
import '../services/biometric_auth_service.dart';
import '../services/platform_security.dart';
import 'pin_pad.dart';

String formatWait(Duration d) {
  final s = d.inSeconds + (d.inMilliseconds % 1000 > 0 ? 1 : 0);
  if (s < 60) return '$s s';
  final m = s ~/ 60, r = s % 60;
  return '$m min${r > 0 ? ' ${r.toString().padLeft(2, '0')} s' : ''}';
}

/// Painel de autenticação usado pela tela de bloqueio e pela confirmação de
/// identidade em operações sensíveis. Oferece só os métodos configurados e
/// efetivamente disponíveis no aparelho.
class AuthPanel extends ConsumerStatefulWidget {
  const AuthPanel({super.key, required this.reason, required this.onSuccess, this.unlock = true, this.onForgot, this.autoStart = true});

  /// Texto mostrado no prompt do sistema.
  final String reason;
  final VoidCallback onSuccess;

  /// `true` na tela de bloqueio; `false` na confirmação de identidade.
  final bool unlock;
  final VoidCallback? onForgot;
  final bool autoStart;

  @override
  ConsumerState<AuthPanel> createState() => _AuthPanelState();
}

class _AuthPanelState extends ConsumerState<AuthPanel> {
  final _pin = StringBuffer();
  final _password = TextEditingController();
  int _pinLength = 6;
  int _errorTick = 0;
  bool _busy = false;
  bool _obscure = true;
  String? _message;
  AttemptStatus? _status;
  DeviceSecurityInfo? _info;
  Timer? _ticker;

  AppLockController get _lock => ref.read(appLockProvider.notifier);
  SecurityPrefs get _prefs => ref.read(appLockProvider).prefs;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cred = ref.read(credentialServiceProvider);
    final v = await cred.currentSecret();
    final info = await ref.read(biometricServiceProvider).capabilities();
    final st = await _lock.attemptStatus();
    if (!mounted) return;
    setState(() {
      _pinLength = v?.length == 4 ? 4 : 6;
      _info = info;
      _status = st;
    });
    _syncTicker();
    if (!widget.autoStart) return;
    if (_prefs.secret == SecretKind.device) {
      await _device();
    } else if (_bioAvailable) {
      await _biometric();
    }
  }

  bool get _bioAvailable => _prefs.biometricEnabled && _prefs.secret != SecretKind.device && (_info?.biometricUsable ?? false);
  bool get _lockedOut => _status?.locked ?? false;

  void _syncTicker() {
    _ticker?.cancel();
    if (!_lockedOut) return;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) async {
      final st = await _lock.attemptStatus();
      if (!mounted) return;
      setState(() => _status = st);
      if (!st.locked) _ticker?.cancel();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _password.dispose();
    super.dispose();
  }

  Future<void> _biometric() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    final r = await _lock.biometric(reason: widget.reason, unlock: widget.unlock);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _message = r.kind == BioOutcomeKind.fallback ? null : r.message;
    });
    if (r.success) widget.onSuccess();
  }

  Future<void> _device() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    final r = await _lock.device(reason: widget.reason, unlock: widget.unlock);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _message = switch (r) {
        PlatformAuthResult.success || PlatformAuthResult.canceled || PlatformAuthResult.inProgress => null,
        PlatformAuthResult.noCredential => 'O aparelho não tem bloqueio de tela configurado.',
        PlatformAuthResult.lockedOut || PlatformAuthResult.lockedOutPermanent => 'Muitas tentativas. Aguarde e tente novamente.',
        _ => 'Não foi possível confirmar. Tente novamente.',
      };
    });
    if (r == PlatformAuthResult.success) widget.onSuccess();
  }

  Future<void> _submit(String secret) async {
    if (_busy || secret.isEmpty) return;
    setState(() => _busy = true);
    final r = await _lock.verifySecret(secret, unlock: widget.unlock);
    if (!mounted) return;
    final isPin = _prefs.secret == SecretKind.pin;
    setState(() {
      _busy = false;
      _status = r.status ?? _status;
      _pin.clear();
      if (r.success) {
        _message = null;
      } else {
        _errorTick++;
        _password.clear();
        _message = r.kind == SecretResultKind.locked ? null : '${isPin ? 'PIN incorreto' : 'Senha incorreta'}.${_remainingHint(r.status)}';
      }
    });
    if (r.success) {
      widget.onSuccess();
    } else {
      _syncTicker();
    }
  }

  String _remainingHint(AttemptStatus? st) {
    if (st == null) return '';
    final left = 5 - st.failures % 5;
    return left <= 2 ? ' Restam $left tentativa${left > 1 ? 's' : ''} antes de uma pausa.' : '';
  }

  void _digit(String d) {
    if (_busy || _lockedOut || _pin.length >= _pinLength) return;
    setState(() => _pin.write(d));
    if (_pin.length == _pinLength) _submit(_pin.toString());
  }

  void _backspace() {
    if (_pin.isEmpty) return;
    final s = _pin.toString();
    setState(() {
      _pin
        ..clear()
        ..write(s.substring(0, s.length - 1));
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final prefs = ref.watch(appLockProvider).prefs;
    final haptics = ref.watch(appSettingsProvider).value?.haptics ?? true;
    final info = _info;
    final bioButton = _bioAvailable
        ? IconButton.filledTonal(
            tooltip: 'Usar ${info!.biometricLabel}',
            iconSize: 30,
            onPressed: _busy ? null : _biometric,
            icon: Icon(info.biometricIcon),
          )
        : null;

    final children = <Widget>[];
    if (_lockedOut) {
      children.addAll([
        Icon(Icons.timer_outlined, size: 40, color: t.colorScheme.error),
        const SizedBox(height: 8),
        Text('Muitas tentativas incorretas.', style: t.textTheme.titleMedium, textAlign: TextAlign.center),
        Text('Tente novamente em ${formatWait(_status!.lockedFor!)}.', textAlign: TextAlign.center),
        if (_bioAvailable) ...[
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: _busy ? null : _biometric,
            icon: Icon(info!.biometricIcon),
            label: Text('Usar ${info.biometricLabel}'),
          ),
        ],
      ]);
    } else if (prefs.secret == SecretKind.pin) {
      children.addAll([
        PinDots(length: _pinLength, filled: _pin.length, errorTick: _errorTick),
        const SizedBox(height: 20),
        PinPad(onDigit: _digit, onBackspace: _backspace, leading: bioButton, enabled: !_busy, haptics: haptics),
      ]);
    } else if (prefs.secret == SecretKind.password) {
      children.addAll([
        AutofillGroup(
          child: TextField(
            controller: _password,
            obscureText: _obscure,
            enableSuggestions: false,
            autocorrect: false,
            autofillHints: const [AutofillHints.password],
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            enabled: !_busy,
            onSubmitted: _submit,
            decoration: InputDecoration(
              labelText: 'Senha do ORTHO LIFE',
              prefixIcon: const Icon(Icons.password_rounded),
              suffixIcon: IconButton(
                tooltip: _obscure ? 'Mostrar senha' : 'Ocultar senha',
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(onPressed: _busy ? null : () => _submit(_password.text), child: const Text('Desbloquear')),
        ),
        if (bioButton != null) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _biometric,
            icon: Icon(info!.biometricIcon),
            label: Text('Usar ${info.biometricLabel}'),
          ),
        ],
      ]);
    } else {
      children.add(
        FilledButton.icon(
          onPressed: _busy ? null : _device,
          icon: Icon(prefs.biometricEnabled && info != null && info.biometricUsable ? info.biometricIcon : Icons.lock_open_rounded),
          label: const Text('Usar bloqueio do aparelho'),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...children,
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _busy
              ? const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5)),
                )
              : _message == null
              ? const SizedBox(height: 16)
              : Padding(
                  key: ValueKey(_message),
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _message!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: t.colorScheme.error),
                  ),
                ),
        ),
        if (widget.onForgot != null && prefs.secret != SecretKind.device)
          TextButton(
            onPressed: _busy ? null : widget.onForgot,
            child: Text(
              (_status?.offerRecovery ?? false)
                  ? 'Recuperar acesso'
                  : (prefs.secret == SecretKind.pin ? 'Esqueci meu PIN' : 'Esqueci minha senha'),
            ),
          ),
      ],
    );
  }
}
