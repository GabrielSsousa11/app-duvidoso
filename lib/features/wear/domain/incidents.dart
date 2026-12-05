const incidentKinds = <String, String>{
  'forgot': 'Esquecimento',
  'lost': 'Perda',
  'broken': 'Quebra',
  'problem': 'Problema / desconforto',
};

/// Troca de elásticos pendente justificada pelo paciente (não concede XP).
const justifiedChangeKind = 'change_justified';

String incidentLabel(String kind) =>
    kind == justifiedChangeKind ? 'Troca não realizada (justificada)' : (incidentKinds[kind] ?? kind);
