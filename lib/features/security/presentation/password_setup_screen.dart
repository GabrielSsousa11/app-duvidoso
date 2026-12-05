import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/security_policy.dart';

/// Cria uma senha do app (independente de qualquer senha de conta).
/// Retorna a senha pelo `Navigator.pop`.
class PasswordSetupScreen extends StatefulWidget {
  const PasswordSetupScreen({super.key, this.title = 'Criar senha'});
  final String title;
  @override
  State<PasswordSetupScreen> createState() => _PasswordSetupScreenState();
}

class _PasswordSetupScreenState extends State<PasswordSetupScreen> {
  final _pw = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _pw.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _save() {
    final check = checkPassword(_pw.text);
    if (!check.acceptable) {
      setState(() => _error = check.problem);
      return;
    }
    if (_pw.text != _confirm.text) {
      setState(() => _error = 'As senhas não coincidem.');
      return;
    }
    TextInput.finishAutofillContext(); // oferece salvar no gerenciador de senhas
    Navigator.of(context).pop(_pw.text);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final check = checkPassword(_pw.text);
    final color = switch (check.strength) {
      PasswordStrength.invalid || PasswordStrength.weak => t.colorScheme.error,
      PasswordStrength.fair => Colors.orange,
      PasswordStrength.good => Colors.lightGreen.shade700,
      PasswordStrength.strong => Colors.green.shade700,
    };
    final value = (check.strength.index / (PasswordStrength.values.length - 1)).clamp(0.05, 1.0);
    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      suffixIcon: IconButton(
        tooltip: _obscure ? 'Mostrar senha' : 'Ocultar senha',
        onPressed: () => setState(() => _obscure = !_obscure),
        icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Use uma frase ou senha longa e fácil de lembrar para você. '
              'Não há exigência de símbolos; o comprimento é o que mais protege.',
              style: t.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            AutofillGroup(
              child: Column(
                children: [
                  TextField(
                    controller: _pw,
                    obscureText: _obscure,
                    enableSuggestions: false,
                    autocorrect: false,
                    maxLength: maxPasswordLength,
                    autofillHints: const [AutofillHints.newPassword],
                    keyboardType: TextInputType.visiblePassword,
                    onChanged: (_) => setState(() => _error = null),
                    decoration: deco('Nova senha'),
                  ),
                  Semantics(
                    label: 'Qualidade da senha: ${check.strength.label}',
                    child: Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(value: _pw.text.isEmpty ? 0 : value, color: color, minHeight: 6),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(_pw.text.isEmpty ? '' : check.strength.label, style: TextStyle(color: color)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _confirm,
                    obscureText: _obscure,
                    enableSuggestions: false,
                    autocorrect: false,
                    autofillHints: const [AutofillHints.newPassword],
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _save(),
                    onChanged: (_) => setState(() => _error = null),
                    decoration: deco('Confirmar senha'),
                  ),
                ],
              ),
            ),
            if (_error != null || (_pw.text.isNotEmpty && check.problem != null)) ...[
              const SizedBox(height: 12),
              Text(_error ?? check.problem!, style: TextStyle(color: t.colorScheme.error)),
            ],
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Salvar senha')),
          ],
        ),
      ),
    );
  }
}
