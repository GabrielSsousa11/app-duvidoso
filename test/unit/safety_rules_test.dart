import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/discomfort/domain/safety_rules.dart';

void main() {
  test('sinais de alerta sempre orientam atendimento urgente', () {
    for (final k in urgentSymptomLabels.keys) {
      expect(evaluateSafety({k}, 0).level, SafetyLevel.urgent);
    }
  });
  test('problemas no aparelho orientam contato com o ortodontista', () {
    expect(evaluateSafety({'broken_appliance'}, 2).level, SafetyLevel.contactOrthodontist);
    expect(evaluateSafety({'sensitivity'}, 9).level, SafetyLevel.contactOrthodontist);
  });
  test('desconforto leve não gera alerta nem diagnóstico', () {
    final g = evaluateSafety({'sensitivity'}, 3);
    expect(g.level, SafetyLevel.none);
    expect(g.message, isEmpty);
  });
}
