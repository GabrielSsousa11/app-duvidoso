import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/features/privacy/presentation/legal_screen.dart';
import 'package:ortho_life/features/professional/presentation/professional_screen.dart';

void main() {
  for (final (doc, title) in [
    ('privacy', 'Política de Privacidade'),
    ('terms', 'Termos de Uso'),
    ('sensitive', 'Dados sensíveis'),
    ('retention', 'Retenção de dados'),
  ]) {
    testWidgets('documento legal "$doc" renderiza', (t) async {
      await t.pumpWidget(MaterialApp(home: LegalScreen(doc: doc)));
      expect(find.text(title), findsOneWidget);
      expect(find.byType(SelectableText), findsOneWidget);
    });
  }

  testWidgets('portal profissional informa honestamente que depende de servidor', (t) async {
    await t.pumpWidget(const MaterialApp(home: ProfessionalScreen()));
    expect(find.textContaining('ainda não estão ativos'), findsOneWidget);
    expect(find.text('Registrar'), findsOneWidget);
  });

  testWidgets('falha na inicialização mostra tela de erro com nova tentativa', (t) async {
    var retried = 0;
    await t.pumpWidget(StartupErrorApp(errorType: 'SqliteException', onRetry: () async => retried++));
    expect(find.text('Não foi possível iniciar o ORTHO LIFE'), findsOneWidget);
    expect(find.text('Código: SqliteException'), findsOneWidget);
    await t.tap(find.text('Tentar novamente'));
    expect(retried, 1);
  });
}
