import 'package:material_ui/material_ui.dart';

import '../domain/security_policy.dart';

/// Mostra o código de recuperação uma única vez. Só o verificador fica salvo.
class RecoveryCodeScreen extends StatefulWidget {
  const RecoveryCodeScreen({super.key, required this.code});
  final String code;
  @override
  State<RecoveryCodeScreen> createState() => _RecoveryCodeScreenState();
}

class _RecoveryCodeScreenState extends State<RecoveryCodeScreen> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return PopScope(
      canPop: _saved,
      child: Scaffold(
        appBar: AppBar(title: const Text('Código de recuperação'), automaticallyImplyLeading: false),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Icon(Icons.key_rounded, size: 48, color: t.colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                'Anote este código e guarde em local seguro, fora do celular.',
                style: t.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Ele permite redefinir o PIN ou a senha caso você os esqueça. '
                'Ele não será mostrado de novo e a equipe do ORTHO LIFE não consegue recuperá-lo.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                decoration: BoxDecoration(
                  color: t.colorScheme.primaryContainer.withValues(alpha: .5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Semantics(
                  label: 'Código: ${widget.code.split('').join(' ')}',
                  excludeSemantics: true,
                  child: FittedBox(
                    child: Text(
                      formatRecoveryCode(widget.code),
                      style: t.textTheme.headlineSmall?.copyWith(fontFamily: 'monospace', letterSpacing: 2, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                value: _saved,
                onChanged: (v) => setState(() => _saved = v ?? false),
                title: const Text('Anotei o código em local seguro'),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 8),
              FilledButton(onPressed: _saved ? () => Navigator.of(context).pop() : null, child: const Text('Concluir')),
            ],
          ),
        ),
      ),
    );
  }
}
