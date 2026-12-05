import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/bootstrap.dart' show notificationServiceProvider;
import '../../../core/database/database_opener.dart';
import '../../privacy/presentation/privacy_screen.dart' show privacyServiceProvider;

/// Recuperação de acesso.
///
/// - Código de recuperação (100 bits, verificado com Argon2id) — sempre;
/// - credencial do aparelho — somente se o usuário autorizou antes;
/// - conta online — ainda não disponível: o app não tem cliente de backend
///   integrado, então não há como validar identidade remotamente;
/// - último recurso: apagar os dados deste aparelho (confirmação explícita).
///
/// Não existem senhas universais nem códigos administrativos. Como o banco é
/// protegido por uma chave aleatória no cofre do sistema (e não pelo PIN),
/// redefinir o PIN preserva todos os dados.
class SecurityRecoveryService {
  SecurityRecoveryService(this._ref);
  final Ref _ref;

  bool get onlineAccountRecoveryAvailable => false;

  Future<void> eraseEverything() async {
    await _ref.read(notificationServiceProvider).cancelAll();
    await _ref.read(privacyServiceProvider).deleteEverything(databaseFile: await databaseFile());
  }
}

final securityRecoveryServiceProvider = Provider(SecurityRecoveryService.new);
