import 'package:flutter/foundation.dart' show immutable;

/// Raridade representa dedicação — nunca condição clínica ou superioridade.
enum Rarity {
  common('Comum'),
  rare('Rara'),
  epic('Épica'),
  legendary('Lendária');

  const Rarity(this.label);
  final String label;
}

@immutable
class AchievementStats {
  const AchievementStats({
    this.dailyRoutineDays = 0,
    this.hygieneBestStreak = 0,
    this.elasticBestRun = 0,
    this.elasticGoalDays = 0,
    this.nightBestRun = 0,
    this.retainerGoalDays = 0,
    this.attendedAppointments = 0,
    this.instructionsTotal = 0,
    this.instructionsRead = 0,
    this.completePhotoSets = 0,
    this.elasticChallengesWeekly = 0,
    this.elasticChallengesMonthly = 0,
  });
  final int dailyRoutineDays;
  final int hygieneBestStreak;
  final int elasticBestRun;
  final int elasticGoalDays;
  final int nightBestRun;
  final int retainerGoalDays;
  final int attendedAppointments;
  final int instructionsTotal;
  final int instructionsRead;
  final int completePhotoSets;
  final int elasticChallengesWeekly;
  final int elasticChallengesMonthly;
}

class AchievementDef {
  const AchievementDef({
    required this.id,
    required this.title,
    required this.description,
    required this.rarity,
    required this.target,
    required this.progress,
  });
  final String id;
  final String title;
  final String description;
  final Rarity rarity;
  final int target;
  final int Function(AchievementStats s) progress;

  bool isUnlocked(AchievementStats s) => progress(s) >= target;
}

/// Medalhas iniciais (ícones definidos na camada de apresentação).
final List<AchievementDef> achievementCatalog = [
  AchievementDef(
    id: 'primeiros_passos', title: 'Primeiros Passos',
    description: 'Concluir a primeira rotina diária.',
    rarity: Rarity.common, target: 1,
    progress: (s) => s.dailyRoutineDays,
  ),
  AchievementDef(
    id: 'sorriso_em_chamas', title: 'Sorriso em Chamas',
    description: 'Cumprir 7 dias consecutivos de higiene personalizada.',
    rarity: Rarity.rare, target: 7,
    progress: (s) => s.hygieneBestStreak,
  ),
  AchievementDef(
    id: 'mestre_elasticos', title: 'Mestre dos Elásticos',
    description: 'Cumprir a meta prescrita de elásticos por 7 dias consecutivos (ou concluir o Desafio 7 Dias).',
    rarity: Rarity.rare, target: 7,
    progress: (s) => s.elasticChallengesWeekly > 0 && s.elasticBestRun < 7 ? 7 : s.elasticBestRun,
  ),
  AchievementDef(
    id: 'elasticos_30', title: 'Constância Elástica',
    description: 'Concluir o Desafio 30 Dias de Elásticos.',
    rarity: Rarity.epic, target: 1,
    progress: (s) => s.elasticChallengesMonthly,
  ),
  AchievementDef(
    id: 'disciplina_ouro', title: 'Disciplina de Ouro',
    description: 'Cumprir 30 dias da rotina de elásticos.',
    rarity: Rarity.epic, target: 30,
    progress: (s) => s.elasticGoalDays,
  ),
  AchievementDef(
    id: 'guardiao_noturno', title: 'Guardião Noturno',
    description: 'Cumprir 7 dias da rotina prescrita de contenção ou aparelho móvel.',
    rarity: Rarity.rare, target: 7,
    progress: (s) => s.nightBestRun,
  ),
  AchievementDef(
    id: 'mestre_contencao', title: 'Mestre da Contenção',
    description: 'Cumprir 30 dias da rotina prescrita de contenção.',
    rarity: Rarity.epic, target: 30,
    progress: (s) => s.retainerGoalDays,
  ),
  AchievementDef(
    id: 'pontualidade', title: 'Pontualidade',
    description: 'Comparecer a três consultas programadas.',
    rarity: Rarity.rare, target: 3,
    progress: (s) => s.attendedAppointments,
  ),
  AchievementDef(
    id: 'sorriso_organizado', title: 'Sorriso Organizado',
    description: 'Visualizar todas as orientações pós-consulta aplicáveis.',
    rarity: Rarity.common, target: 1,
    progress: (s) => s.instructionsTotal > 0 && s.instructionsRead >= s.instructionsTotal ? 1 : 0,
  ),
  AchievementDef(
    id: 'minha_evolucao', title: 'Minha Evolução',
    description: 'Completar a primeira sequência fotográfica (frontal, laterais e sorriso).',
    rarity: Rarity.common, target: 1,
    progress: (s) => s.completePhotoSets,
  ),
  AchievementDef(
    id: 'guardiao_sorriso', title: 'Guardião do Sorriso',
    description: 'Cumprir 30 dias da rotina personalizada.',
    rarity: Rarity.epic, target: 30,
    progress: (s) => s.dailyRoutineDays,
  ),
  AchievementDef(
    id: 'sorriso_diamante', title: 'Sorriso Diamante',
    description: 'Alcançar 90 dias de consistência.',
    rarity: Rarity.legendary, target: 90,
    progress: (s) => s.dailyRoutineDays,
  ),
  AchievementDef(
    id: 'lenda_ortodontica', title: 'Lenda Ortodôntica',
    description: 'Alcançar 365 dias de acompanhamento consistente.',
    rarity: Rarity.legendary, target: 365,
    progress: (s) => s.dailyRoutineDays,
  ),
];

AchievementDef? achievementById(String id) {
  for (final a in achievementCatalog) {
    if (a.id == id) return a;
  }
  return null;
}

/// IDs de medalhas recém-desbloqueadas (ainda não presentes em [already]).
List<String> newlyUnlocked(AchievementStats stats, Set<String> already) => [
      for (final a in achievementCatalog)
        if (!already.contains(a.id) && a.isUnlocked(stats)) a.id,
    ];
