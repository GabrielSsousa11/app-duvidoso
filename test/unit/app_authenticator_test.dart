import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/app.dart';
import 'package:ortho_life/core/localization/generated/app_localizations.dart';
import 'package:local_auth/local_auth.dart';
import 'package:ortho_life/core/security/app_authenticator.dart';
import 'package:ortho_life/core/security/auth_guard.dart';

class _FakeAuth implements LocalAuthentication {
  _FakeAuth({this.result = true, this.error, this.types = const []});
  final bool result;
  final LocalAuthException? error;
  final List<BiometricType> types;
  bool? sticky;
  bool? biometricOnly;
  bool? sensitive;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    Iterable<dynamic> authMessages = const [],
    bool biometricOnly = false,
    bool sensitiveTransaction = true,
    bool persistAcrossBackgrounding = false,
  }) async {
    sticky = persistAcrossBackgrounding;
    this.biometricOnly = biometricOnly;
    sensitive = sensitiveTransaction;
    expect(AuthGuard.active, isTrue);
    if (error != null) throw error!;
    return result;
  }

  @override
  Future<bool> isDeviceSupported() async => true;
  @override
  Future<List<BiometricType>> getAvailableBiometrics() async => types;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('sucesso usa prompt persistente, aceita PIN e sem confirmação extra', () async {
    final f = _FakeAuth();
    final r = await AppAuthenticator(f).authenticate('x');
    expect(r.success, isTrue);
    expect(f.sticky, isTrue);
    expect(f.biometricOnly, isFalse);
    expect(f.sensitive, isFalse);
  });

  test('falha sem exceção pede nova tentativa', () async {
    final r = await AppAuthenticator(_FakeAuth(result: false)).authenticate('x');
    expect(r.success, isFalse);
    expect(r.message, contains('Tente novamente'));
  });

  testWidgets('tela de bloqueio abre o prompt sozinha e desbloqueia ao confirmar', (tester) async {
    var unlocked = 0;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [AppLocalizations.delegate, DefaultMaterialLocalizations.delegate, DefaultWidgetsLocalizations.delegate],
      supportedLocales: const [Locale('en')],
      home: LockScreen(authenticator: AppAuthenticator(_FakeAuth()), onUnlocked: () => unlocked++),
    ));
    await tester.pump(); // post-frame: inicia o prompt
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(unlocked, 1);
  });

  test('cancelamento pelo usuário ou pelo sistema não mostra erro', () async {
    for (final c in [LocalAuthExceptionCode.userCanceled, LocalAuthExceptionCode.systemCanceled]) {
      final r = await AppAuthenticator(_FakeAuth(error: LocalAuthException(code: c))).authenticate('x');
      expect(r.success, isFalse);
      expect(r.message, isNull);
    }
  });

  test('bloqueio por tentativas e falta de credencial têm mensagens', () async {
    final a = await AppAuthenticator(_FakeAuth(error: const LocalAuthException(code: LocalAuthExceptionCode.biometricLockout)))
        .authenticate('x');
    expect(a.message, contains('Muitas tentativas'));
    final b = await AppAuthenticator(_FakeAuth(error: const LocalAuthException(code: LocalAuthExceptionCode.noCredentialsSet)))
        .authenticate('x');
    expect(b.message, contains('bloqueio de tela'));
  });

  test('descrição dos métodos disponíveis', () async {
    expect((await AppAuthenticator(_FakeAuth(types: [BiometricType.face, BiometricType.fingerprint])).methods()).description,
        'digital, reconhecimento facial ou PIN do aparelho');
    expect((await AppAuthenticator(_FakeAuth(types: [BiometricType.strong])).methods()).description,
        contains('digital ou rosto'));
    expect((await AppAuthenticator(_FakeAuth()).methods()).description, 'PIN, padrão ou senha do aparelho');
  });
}
