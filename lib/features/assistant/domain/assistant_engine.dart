import 'knowledge_base.dart';

enum AssistantKind { answer, urgent, needsProfessional, notFound }

class AssistantReply {
  const AssistantReply(this.kind, this.text, {this.entry, this.related = const []});
  final AssistantKind kind;
  final String text;
  final KbEntry? entry;
  final List<KbEntry> related;
}

String normalize(String s) {
  const from = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
  const to = 'aaaaaeeeeiiiiooooouuuucn';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString().replaceAll(RegExp(r'[^a-z0-9\s-]'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
}

const _urgentTerms = [
  'nao consigo respirar', 'falta de ar', 'dificuldade para respirar', 'dificuldade de respirar',
  'nao consigo engolir', 'dificuldade para engolir', 'engoli', 'sangramento intenso', 'sangrando muito',
  'muito inchado', 'inchaco', 'rosto inchado', 'desmaio', 'febre alta',
];

const _professionalTerms = [
  'remedio', 'medicamento', 'antibiotico', 'analgesico', 'dose', 'posso parar', 'parar de usar', 'aumentar', 'diminuir',
  'quanto tempo falta', 'quando vou tirar', 'meu caso', 'diagnostico', 'e grave', 'esta errado', 'mudar o elastico',
  'trocar a posicao', 'cortar o fio',
];

/// Motor local baseado em regras e palavras-chave. Nunca diagnostica,
/// prescreve ou altera tratamentos.
AssistantReply ask(String question) {
  final q = normalize(question);
  if (q.isEmpty) return const AssistantReply(AssistantKind.notFound, 'Digite sua dúvida ou escolha um tema abaixo.');

  if (_urgentTerms.any(q.contains)) {
    return const AssistantReply(
      AssistantKind.urgent,
      'Isso pode exigir atendimento imediato. Procure um pronto-atendimento ou ligue 192 (SAMU). '
      'O ORTHO LIFE não é um serviço de emergência.',
    );
  }

  final scored = <(KbEntry, int)>[];
  final tokens = q.split(' ').where((t) => t.length > 2).toSet();
  for (final e in knowledgeBase) {
    var score = 0;
    // Palavras-chave normalizadas e sem duplicatas (acentos não contam em dobro).
    for (final k in e.keywords.map(normalize).toSet()) {
      if (k.contains(' ') ? q.contains(k) : tokens.contains(k)) {
        score += k.contains(' ') ? 3 : 2;
      } else if (tokens.any((t) => t.length > 4 && (t.startsWith(k) || k.startsWith(t)))) {
        score += 1;
      }
    }
    if (score > 0) scored.add((e, score));
  }
  scored.sort((a, b) => b.$2.compareTo(a.$2));

  if (_professionalTerms.any(q.contains)) {
    return AssistantReply(
      AssistantKind.needsProfessional,
      'Essa pergunta depende de uma avaliação individual. Entre em contato com seu ortodontista — '
      'o app não indica medicamentos nem altera tratamentos.',
      related: scored.take(2).map((e) => e.$1).toList(),
    );
  }
  if (scored.isEmpty) {
    return const AssistantReply(
      AssistantKind.notFound,
      'Não encontrei uma resposta educativa para isso. Anote a dúvida para levar ao seu ortodontista ou use o canal de contato do consultório.',
    );
  }
  return AssistantReply(AssistantKind.answer, scored.first.$1.answer,
      entry: scored.first.$1, related: scored.skip(1).take(2).map((e) => e.$1).toList());
}
