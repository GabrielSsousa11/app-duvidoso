import 'package:flutter/foundation.dart' show immutable;

/// Categorias que podem compor a adesão do dia. Só entram no cálculo quando
/// existe uma meta registrada e ativa para o dia.
enum AdherenceCategory {
  elastics('Elásticos', 'h', '/elastics'),
  hygiene('Higiene', '', '/hygiene'),
  retainer('Contenção', 'h', '/wear/retainer'),
  removable('Aparelho móvel', 'h', '/wear/removable'),
  aligner('Alinhadores', 'h', '/wear/aligner');

  const AdherenceCategory(this.label, this.unit, this.route);
  final String label;
  final String unit;
  final String route;

  static AdherenceCategory? tryParse(String n) {
    for (final c in values) {
      if (c.name == n) return c;
    }
    return null;
  }
}

/// Situação da meta no dia. Apenas [active] conta para a adesão; metas
/// inativas nunca reduzem o percentual.
enum GoalState {
  active('Ativa'),
  notStarted('Ainda não iniciada'),
  paused('Pausada por orientação'),
  suspended('Suspensa'),
  completed('Concluída'),
  notApplicable('Não se aplica'),
  noGoal('Sem meta cadastrada');

  const GoalState(this.label);
  final String label;
  bool get counts => this == GoalState.active;

  static GoalState parse(String n) => values.firstWhere((e) => e.name == n, orElse: () => GoalState.noGoal);
}

@immutable
class CategoryInput {
  const CategoryInput({
    required this.category,
    required this.state,
    this.goal,
    this.registered = 0,
    this.hasRecords = false,
    this.goalVersionId,
  });
  final AdherenceCategory category;
  final GoalState state;

  /// Meta do dia (horas ou quantidade). Sem meta → categoria ignorada.
  final double? goal;
  final double registered;

  /// Diferencia "sem registro" (nenhum dado lançado) de "registro abaixo da meta".
  final bool hasRecords;
  final String? goalVersionId;
}

@immutable
class CategoryResult {
  const CategoryResult(this.input, this.percent);
  final CategoryInput input;

  /// `null` quando a categoria não conta (inativa ou sem meta).
  final double? percent;

  AdherenceCategory get category => input.category;
  bool get counts => percent != null;
  double get remaining {
    final g = input.goal;
    if (g == null) return 0;
    final r = g - input.registered;
    return r < 0 ? 0 : r;
  }
}

@immutable
class AdherenceResult {
  const AdherenceResult({required this.categories, required this.overall});
  final List<CategoryResult> categories;

  /// Média ponderada das categorias ativas. `null` = nenhuma meta para hoje
  /// (nunca é convertido automaticamente em 0% ou 100%).
  final double? overall;

  bool get hasGoals => overall != null;
  bool get hasAnyRecord => categories.any((c) => c.counts && c.input.hasRecords);

  /// Percentual exibido: arredondado, mas nunca "100%" sem todas as metas cumpridas.
  int? get displayPercent {
    final o = overall;
    if (o == null) return null;
    final r = o.round();
    if (r >= 100 && o < 100) return 99;
    return r;
  }

  AdherenceBand? get band => displayPercent == null ? null : AdherenceBand.of(displayPercent!);
}

/// Faixas de cor e mensagens motivacionais (sem tom de culpa).
enum AdherenceBand {
  starting(0, 'Sua rotina está começando!'),
  building(40, 'Continue acompanhando suas atividades.'),
  close(70, 'Você está perto da sua meta diária.'),
  almost(90, 'Você está perto da sua meta diária.'),
  complete(100, 'Parabéns! Rotina registrada.');

  const AdherenceBand(this.from, this.message);
  final int from;
  final String message;

  static AdherenceBand of(int percent) {
    if (percent >= 100) return complete;
    if (percent >= 90) return almost;
    if (percent >= 70) return close;
    if (percent >= 40) return building;
    return starting;
  }
}

/// Mensagem exibida quando não há metas para o dia.
const noGoalsMessage = 'Nenhuma meta cadastrada para hoje';

/// Cálculo de adesão — função pura, sem dados simulados.
///
/// * Categoria: min(100, registrado ÷ meta × 100).
/// * Geral: média ponderada das categorias ativas (pesos iguais por padrão).
abstract final class AdherenceEngine {
  static double categoryPercent(double registered, double goal) {
    if (goal <= 0) return 0;
    final p = registered / goal * 100;
    if (p.isNaN || p < 0) return 0;
    return p > 100 ? 100 : p;
  }

  static AdherenceResult compute(
    List<CategoryInput> inputs, {
    Map<AdherenceCategory, double> weights = const {},
  }) {
    final results = <CategoryResult>[];
    var sum = 0.0, wsum = 0.0;
    for (final i in inputs) {
      final g = i.goal;
      if (!i.state.counts || g == null || g <= 0) {
        results.add(CategoryResult(i, null));
        continue;
      }
      final p = categoryPercent(i.registered, g);
      final w = weights[i.category] ?? 1.0;
      if (w <= 0) {
        results.add(CategoryResult(i, null));
        continue;
      }
      results.add(CategoryResult(i, p));
      sum += p * w;
      wsum += w;
    }
    return AdherenceResult(categories: results, overall: wsum == 0 ? null : sum / wsum);
  }
}

/// Resumo de um período (estatísticas). Dias sem metas ou sem nenhum registro
/// são sinalizados e não entram nas médias como valores medidos.
@immutable
class AdherenceDay {
  const AdherenceDay({required this.day, required this.result});
  final DateTime day;
  final AdherenceResult result;

  bool get hasGoals => result.hasGoals;
  bool get measured => result.hasGoals && result.hasAnyRecord;
  bool get goalMet => measured && (result.overall ?? 0) >= 100;
}

@immutable
class AdherenceSummary {
  const AdherenceSummary({
    required this.average,
    required this.measuredDays,
    required this.daysWithoutData,
    required this.goalDays,
    required this.incompleteDays,
    required this.bestStreak,
    required this.currentStreak,
  });
  final double? average;
  final int measuredDays;
  final int daysWithoutData;
  final int goalDays;
  final int incompleteDays;
  final int bestStreak;
  final int currentStreak;

  static AdherenceSummary of(List<AdherenceDay> days) {
    final measured = days.where((d) => d.measured).toList();
    final avg = measured.isEmpty
        ? null
        : measured.map((d) => d.result.overall!).reduce((a, b) => a + b) / measured.length;
    var best = 0, run = 0;
    for (final d in days) {
      if (d.goalMet) {
        run++;
        if (run > best) best = run;
      } else if (d.hasGoals) {
        run = 0;
      }
      // Dias sem metas (pausas, sem prescrição) não quebram a sequência.
    }
    // Sequência atual: conta de trás para frente; hoje em andamento não quebra.
    var current = 0;
    for (var i = days.length - 1; i >= 0; i--) {
      final d = days[i];
      if (d.goalMet) {
        current++;
      } else if (!d.hasGoals || i == days.length - 1) {
        continue;
      } else {
        break;
      }
    }
    return AdherenceSummary(
      average: avg,
      measuredDays: measured.length,
      daysWithoutData: days.where((d) => d.hasGoals && !d.measured).length,
      goalDays: days.where((d) => d.goalMet).length,
      incompleteDays: days.where((d) => d.measured && !d.goalMet).length,
      bestStreak: best,
      currentStreak: current,
    );
  }
}
