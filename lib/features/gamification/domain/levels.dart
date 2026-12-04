/// Progressão de níveis de gamificação. Totalmente independente da evolução
/// clínica do tratamento.
library;

import 'dart:math' as math;

/// XP necessário para avançar do [level] atual para o próximo:
/// arredondar para cima (100 × nível^1,35).
int xpToAdvance(int level) {
  assert(level >= 1);
  return (100 * math.pow(level, 1.35)).ceil();
}

class LevelState {
  const LevelState({
    required this.level,
    required this.xpIntoLevel,
    required this.xpForNext,
    required this.totalXp,
  });
  final int level;
  final int xpIntoLevel;
  final int xpForNext;
  final int totalXp;
  double get progress => xpForNext == 0 ? 0 : xpIntoLevel / xpForNext;
}

LevelState levelFromTotalXp(int totalXp) {
  var level = 1;
  var remaining = totalXp < 0 ? 0 : totalXp;
  while (true) {
    final need = xpToAdvance(level);
    if (remaining < need) {
      return LevelState(level: level, xpIntoLevel: remaining, xpForNext: need, totalXp: totalXp);
    }
    remaining -= need;
    level++;
    if (level > 10000) {
      return LevelState(level: level, xpIntoLevel: 0, xpForNext: xpToAdvance(level), totalXp: totalXp);
    }
  }
}

const Map<int, String> _titles = {
  1: 'Iniciante do Sorriso',
  5: 'Aprendiz da Higiene',
  10: 'Explorador Ortodôntico',
  20: 'Guardião do Sorriso',
  30: 'Mestre da Rotina',
  50: 'Herói Ortodôntico',
  75: 'Sorriso Diamante',
  100: 'Lenda Ortodôntica',
};

/// Título do nível (o maior marco alcançado).
String levelTitle(int level) {
  var t = _titles[1]!;
  for (final e in _titles.entries) {
    if (level >= e.key) t = e.value;
  }
  return t;
}

/// Próximo marco de título após [level], se houver.
MapEntry<int, String>? nextTitleMilestone(int level) {
  for (final e in _titles.entries) {
    if (e.key > level) return e;
  }
  return null;
}
