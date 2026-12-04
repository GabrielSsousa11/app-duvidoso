import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/assistant/domain/assistant_engine.dart';

void main() {
  test('sinais de urgência têm prioridade', () {
    expect(ask('Estou com falta de ar depois de engolir o elástico').kind, AssistantKind.urgent);
  });
  test('perguntas individuais remetem ao profissional', () {
    expect(ask('Qual remédio tomar para a dor do aparelho?').kind, AssistantKind.needsProfessional);
    expect(ask('Posso parar de usar a contenção?').kind, AssistantKind.needsProfessional);
  });
  test('busca por palavras-chave ignora acentos', () {
    final r = ask('Esqueci os ELÁSTICOS ontem');
    expect(r.kind, AssistantKind.answer);
    expect(r.entry!.id, 'el_forgot');
  });
  test('sem correspondência', () {
    expect(ask('previsão do tempo').kind, AssistantKind.notFound);
  });
}
