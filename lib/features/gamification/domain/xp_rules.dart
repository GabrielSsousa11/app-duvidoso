import '../../../core/utils/time_utils.dart';

/// Tabela inicial de pontuação. Cada concessão usa uma chave de idempotência
/// única: a mesma atividade nunca gera XP duas vezes, e exceder metas clínicas
/// não gera pontos adicionais.
enum XpActivity {
  scheduledBrushing(20, 'Escovação programada'),
  scheduledFloss(30, 'Fio dental programado'),
  interdental(20, 'Escova interdental programada'),
  elasticGoal(50, 'Meta prescrita de elásticos'),
  elasticChange(15, 'Troca programada de elásticos'),
  retainerGoal(50, 'Meta prescrita de contenção'),
  removableGoal(50, 'Meta prescrita de aparelho móvel'),
  alignerGoal(50, 'Meta prescrita de alinhadores'),
  deviceCleaning(25, 'Higienização do dispositivo'),
  scheduledPhoto(30, 'Fotografia programada'),
  appointmentAttended(100, 'Consulta realizada'),
  instructionRead(10, 'Leitura de nova orientação'),
  dailyRoutine(50, 'Rotina diária concluída'),
  weeklyRoutine(200, 'Rotina semanal concluída'),
  elasticChallenge7(150, 'Desafio 7 Dias de Elásticos'),
  elasticChallenge30(500, 'Desafio 30 Dias de Elásticos');

  const XpActivity(this.amount, this.label);
  final int amount;
  final String label;
}

class XpGrant {
  const XpGrant(this.activity, this.idempotencyKey);
  final XpActivity activity;
  final String idempotencyKey;
  int get amount => activity.amount;
}

/// Construtores de chaves de idempotência.
abstract final class XpKeys {
  static String routineItem(String routineItemId, DateTime day) =>
      'routine:$routineItemId:${dayKey(day)}';
  static String wearGoal(String kind, DateTime day) => 'wear:$kind:${dayKey(day)}';
  static String elasticChange(DateTime day, int index) =>
      'elastic_change:${dayKey(day)}:$index';
  static String photo(DateTime day) => 'photo:${isoWeekKey(day)}';
  static String appointment(String id) => 'appointment:$id';
  static String instruction(String id) => 'instruction:$id';
  static String daily(DateTime day) => 'daily:${dayKey(day)}';
  static String weekly(DateTime day) => 'weekly:${isoWeekKey(day)}';
  static String elasticChallenge7(String weekKey) => 'challenge:elastic7:$weekKey';
  static String elasticChallenge30(String runStartKey, int block) => 'challenge:elastic30:$runStartKey:$block';
}

/// Quantas trocas de elásticos por dia podem gerar XP, conforme a frequência
/// prescrita. Sem frequência registrada: nenhuma troca pontua.
int maxScoredElasticChanges({double? changeEveryHours, double? hoursPerDay}) {
  if (changeEveryHours == null || changeEveryHours <= 0) return 0;
  final window = (hoursPerDay != null && hoursPerDay > 0) ? hoursPerDay : 24.0;
  final n = (window / changeEveryHours).floor();
  return n.clamp(1, 12);
}
