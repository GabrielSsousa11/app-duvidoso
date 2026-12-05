import 'package:material_ui/material_ui.dart';

import '../domain/security_models.dart';
import '../services/platform_security.dart';
import 'password_setup_screen.dart';
import 'pin_setup_screen.dart';
import 'recovery_code_screen.dart';

/// Escolha do método principal. A credencial do aparelho só aparece se existir.
Future<SecretKind?> chooseSecretKind(BuildContext context, DeviceSecurityInfo? info, {SecretKind? current}) {
  return showModalBottomSheet<SecretKind>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (c) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text('Como você quer proteger o ORTHO LIFE?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            ListTile(
              leading: const Icon(Icons.pin_outlined),
              title: const Text('PIN de segurança'),
              subtitle: const Text('Recomendado: 6 dígitos. Funciona com biometria.'),
              trailing: current == SecretKind.pin ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(c, SecretKind.pin),
            ),
            ListTile(
              leading: const Icon(Icons.password_rounded),
              title: const Text('Senha personalizada'),
              subtitle: const Text('Independente da senha de qualquer conta. Funciona com biometria.'),
              trailing: current == SecretKind.password ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(c, SecretKind.password),
            ),
            if (info?.deviceCredential ?? false)
              ListTile(
                leading: const Icon(Icons.phonelink_lock_rounded),
                title: const Text('Credencial do aparelho'),
                subtitle: const Text('Usa o PIN, padrão ou senha da tela de bloqueio do celular.'),
                trailing: current == SecretKind.device ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(c, SecretKind.device),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}

/// Abre a tela de criação do segredo e devolve o valor (null = cancelado).
Future<String?> createSecret(BuildContext context, SecretKind kind, {bool change = false}) {
  if (kind == SecretKind.device) return Future.value('');
  return Navigator.of(context).push<String>(
    MaterialPageRoute(
      builder: (_) => kind == SecretKind.pin
          ? PinSetupScreen(title: change ? 'Alterar PIN' : 'Criar PIN')
          : PasswordSetupScreen(title: change ? 'Alterar senha' : 'Criar senha'),
    ),
  );
}

Future<void> showRecoveryCode(BuildContext context, String code) =>
    Navigator.of(context).push<void>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => RecoveryCodeScreen(code: code)));
