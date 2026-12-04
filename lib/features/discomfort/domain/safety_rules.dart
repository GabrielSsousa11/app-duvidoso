/// Sintomas autorrelatados. Nenhum diagnóstico é feito pelo app.
const symptomLabels = <String, String>{
  'sensitivity': 'Sensibilidade',
  'irritation': 'Irritação',
  'sore': 'Ferida / afta',
  'bleeding': 'Sangramento leve',
  'loose_bracket': 'Bráquete solto',
  'wire_poking': 'Fio incomodando',
  'broken_appliance': 'Aparelho quebrado',
  'chewing_difficulty': 'Dificuldade para mastigar',
  'other': 'Outros sintomas',
};

/// Sinais de alerta que exigem orientação de atendimento urgente.
const urgentSymptomLabels = <String, String>{
  'breathing_difficulty': 'Dificuldade para respirar',
  'swallowing_difficulty': 'Dificuldade para engolir',
  'heavy_bleeding': 'Sangramento intenso',
  'major_swelling': 'Inchaço importante',
};

const mouthRegions = <String, String>{
  'upper_right': 'Superior direita',
  'upper_front': 'Superior frontal',
  'upper_left': 'Superior esquerda',
  'lower_right': 'Inferior direita',
  'lower_front': 'Inferior frontal',
  'lower_left': 'Inferior esquerda',
  'tongue': 'Língua',
  'cheeks': 'Bochechas',
  'lips': 'Lábios',
  'gums': 'Gengiva',
};

enum SafetyLevel { none, contactOrthodontist, urgent }

class SafetyGuidance {
  const SafetyGuidance(this.level, this.title, this.message);
  final SafetyLevel level;
  final String title;
  final String message;
}

/// Regras fixas e conservadoras. Textos PENDENTES de revisão por
/// profissional qualificado antes da publicação (ver PROJECT_SPEC.md).
SafetyGuidance evaluateSafety(Set<String> symptoms, int intensity) {
  if (symptoms.any(urgentSymptomLabels.containsKey)) {
    return const SafetyGuidance(
      SafetyLevel.urgent,
      'Procure atendimento de urgência',
      'Dificuldade para respirar ou engolir, sangramento intenso ou inchaço importante exigem avaliação imediata. '
          'Procure um pronto-atendimento ou ligue 192 (SAMU). O ORTHO LIFE não é um serviço de emergência.',
    );
  }
  if (symptoms.contains('broken_appliance') || symptoms.contains('loose_bracket') || symptoms.contains('wire_poking') || intensity >= 8) {
    return const SafetyGuidance(
      SafetyLevel.contactOrthodontist,
      'Entre em contato com seu ortodontista',
      'Informe o ocorrido ao seu ortodontista para receber orientação. Não tente ajustar ou remover partes do aparelho por conta própria. '
          'Se a dor ficar intensa ou surgirem sinais de alerta, procure atendimento.',
    );
  }
  return const SafetyGuidance(SafetyLevel.none, '', '');
}
