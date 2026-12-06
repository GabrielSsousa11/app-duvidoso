/// Regras puras de segurança local (testadas em `test/unit/security_policy_test.dart`).
library;

// ---------------- Tentativas excessivas ----------------

/// Política progressiva: 5 erros → 30 s; 10 → 5 min; 15 ou mais → 30 min a
/// cada novo erro (com oferta de recuperação). Nunca apaga dados.
Duration? lockoutFor(int failures) {
  if (failures >= 15) return const Duration(minutes: 30);
  if (failures >= 10 && failures % 5 == 0) return const Duration(minutes: 5);
  if (failures >= 5 && failures % 5 == 0) return const Duration(seconds: 30);
  return null;
}

/// Oferecer recuperação de acesso a partir deste número de erros.
const recoveryOfferAfter = 15;

// ---------------- PIN ----------------

const _commonPins = {
  '1212',
  '1122',
  '2580',
  '1313',
  '6969',
  '1004',
  '2000',
  '4321',
  '1010',
  '2020',
  '0852',
  '1478',
  '7777',
  '121212',
  '112233',
  '123123',
  '654321',
  '696969',
  '159753',
  '147258',
  '258258',
  '102030',
  '123321',
  '010203',
  '111222',
  '789456',
  '456789',
  '147852',
  '963852',
  '000111',
  '101010',
  '202020',
};

/// Retorna o motivo da recusa ou `null` se o PIN é aceitável.
String? pinWeakness(String pin) {
  if (!RegExp(r'^\d+$').hasMatch(pin)) return 'Use apenas números.';
  if (pin.length != 4 && pin.length != 6) return 'O PIN deve ter 4 ou 6 dígitos.';
  if (pin.split('').toSet().length == 1) return 'Evite repetir o mesmo número.';
  final d = pin.codeUnits.map((c) => c - 48).toList();
  bool step(int s) {
    for (var i = 1; i < d.length; i++) {
      if ((d[i] - d[i - 1]) % 10 != s % 10) return false;
    }
    return true;
  }

  if (step(1) || step(-1)) return 'Evite sequências como 1234 ou 4321.';
  if (_commonPins.contains(pin)) return 'Este PIN é muito comum. Escolha outro.';
  // Padrões "abab" / "abcabc".
  final half = pin.length ~/ 2;
  if (pin.length == 4 && pin.substring(0, 2) == pin.substring(2)) return 'Evite padrões repetidos.';
  if (pin.length == 6 && (pin.substring(0, 3) == pin.substring(3) || pin.substring(0, 2) * 3 == pin)) {
    return 'Evite padrões repetidos.';
  }
  // Anos (19xx/20xx) são fáceis de adivinhar a partir de datas pessoais.
  if (pin.length == 4 && RegExp(r'^(19|20)\d\d$').hasMatch(pin)) return 'Evite anos e datas.';
  if (half == 3 && RegExp(r'^(0[1-9]|[12]\d|3[01])(0[1-9]|1[0-2])\d\d$').hasMatch(pin)) {
    return 'Evite datas (DDMMAA).';
  }
  return null;
}

// ---------------- Senha ----------------

const minPasswordLength = 8;
const maxPasswordLength = 128;

const _commonPasswords = {
  'password',
  'senha123',
  '12345678',
  '123456789',
  '1234567890',
  'qwertyui',
  'qwerty123',
  'iloveyou',
  'abc12345',
  'password1',
  'senhasenha',
  'ortholife',
  'ortho123',
  'aparelho',
  'dentista',
  'sorriso123',
  'brasil123',
  'admin123',
  'welcome1',
  'abcdefgh',
  '11111111',
  '00000000',
  '87654321',
  'asdfghjk',
  'mudar123',
  'trocar123',
  'minhasenha',
  'flamengo',
  'corinthians',
  'palmeiras',
  'teste123',
};

enum PasswordStrength {
  invalid('Inválida'),
  weak('Fraca'),
  fair('Razoável'),
  good('Boa'),
  strong('Forte');

  const PasswordStrength(this.label);
  final String label;
}

class PasswordCheck {
  const PasswordCheck(this.strength, this.problem);
  final PasswordStrength strength;
  final String? problem;
  bool get acceptable => problem == null;
}

/// Avalia uma senha priorizando comprimento (NIST SP 800-63B): sem regras de
/// composição obrigatórias, mas recusa senhas curtas, comuns ou triviais.
PasswordCheck checkPassword(String pw) {
  final lower = pw.toLowerCase();
  if (pw.length < minPasswordLength) {
    return const PasswordCheck(PasswordStrength.invalid, 'Use pelo menos $minPasswordLength caracteres.');
  }
  if (pw.length > maxPasswordLength) {
    return const PasswordCheck(PasswordStrength.invalid, 'Use no máximo $maxPasswordLength caracteres.');
  }
  if (_commonPasswords.contains(lower) || _commonPasswords.contains(lower.replaceAll(RegExp(r'\d+$'), ''))) {
    return const PasswordCheck(PasswordStrength.weak, 'Esta senha é muito comum.');
  }
  if (pw.runes.toSet().length <= 2) {
    return const PasswordCheck(PasswordStrength.weak, 'Evite repetir os mesmos caracteres.');
  }
  if (_isSequential(lower)) return const PasswordCheck(PasswordStrength.weak, 'Evite sequências do teclado ou do alfabeto.');

  var classes = 0;
  if (RegExp(r'[a-z]').hasMatch(pw)) classes++;
  if (RegExp(r'[A-Z]').hasMatch(pw)) classes++;
  if (RegExp(r'\d').hasMatch(pw)) classes++;
  if (RegExp(r'[^A-Za-z0-9]').hasMatch(pw)) classes++;
  final unique = pw.runes.toSet().length;
  var score = 0;
  if (pw.length >= 10) score++;
  if (pw.length >= 14) score++;
  if (pw.length >= 20) score++;
  if (classes >= 3) score++;
  if (unique >= 8) score++;
  final s = switch (score) {
    0 || 1 => PasswordStrength.fair,
    2 || 3 => PasswordStrength.good,
    _ => PasswordStrength.strong,
  };
  return PasswordCheck(s, null);
}

bool _isSequential(String s) {
  const seqs = ['abcdefghijklmnopqrstuvwxyz', '0123456789', 'qwertyuiop', 'asdfghjkl', 'zxcvbnm'];
  for (final seq in seqs) {
    if (seq.contains(s) || seq.split('').reversed.join().contains(s)) return true;
  }
  return false;
}

// ---------------- Código de recuperação ----------------

/// Alfabeto Base32 de Crockford (sem I, L, O, U para evitar confusão).
const recoveryAlphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
const recoveryCodeLength = 20; // 100 bits de entropia

/// Normaliza o que o usuário digitou: maiúsculas, sem espaços/traços e com as
/// confusões comuns corrigidas (O→0, I/L→1).
String normalizeRecoveryCode(String input) =>
    input.toUpperCase().replaceAll(RegExp(r'[\s-]'), '').replaceAll('O', '0').replaceAll(RegExp('[IL]'), '1');

String formatRecoveryCode(String code) {
  final b = StringBuffer();
  for (var i = 0; i < code.length; i++) {
    if (i > 0 && i % 5 == 0) b.write('-');
    b.write(code[i]);
  }
  return b.toString();
}

// ---------------- Bloqueio automático ----------------

/// Decide se o app deve bloquear ao voltar do segundo plano.
bool shouldAutoLock({required bool enabled, required int autoLockSeconds, required Duration away}) =>
    enabled && away.inMilliseconds >= autoLockSeconds * 1000;

/// Janela em que uma autenticação recente dispensa nova confirmação para
/// *visualizar* áreas sensíveis. A janela se renova enquanto a pessoa usa as
/// áreas sensíveis e termina quando o app é bloqueado.
const sensitiveViewGrace = Duration(minutes: 2);

/// Uma ação crítica (compartilhar, exportar, imprimir, excluir) logo após uma
/// autenticação não pede outra em seguida. Alterar a segurança sempre pede.
const criticalActionGrace = Duration(seconds: 30);

/// Retenção do histórico local de segurança.
const securityEventRetention = Duration(days: 90);
const securityEventMaxRows = 500;
