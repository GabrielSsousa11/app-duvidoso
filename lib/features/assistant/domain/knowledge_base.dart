/// Base de conhecimento educativa local e versionada.
/// IMPORTANTE: conteúdo preliminar, PENDENTE de revisão por cirurgião-dentista
/// ortodontista antes da publicação. As respostas são gerais e sempre remetem
/// às orientações individuais do profissional.
const knowledgeBaseVersion = '2026.12-rascunho';
const knowledgeBaseReviewed = false;

class KbEntry {
  const KbEntry(this.id, this.category, this.question, this.keywords, this.answer);
  final String id;
  final String category;
  final String question;
  final List<String> keywords;
  final String answer;
}

const kbCategories = <String, String>{
  'hygiene': 'Higiene',
  'elastics': 'Elásticos',
  'retainer': 'Contenção',
  'removable': 'Aparelho móvel',
  'aligners': 'Alinhadores',
  'routine': 'Organização da rotina',
  'appointments': 'Preparação para consultas',
  'general': 'Cuidados gerais',
  'app': 'Uso do aplicativo',
};

const knowledgeBase = <KbEntry>[
  KbEntry('hyg_brackets', 'hygiene', 'Como escovar com aparelho fixo?', ['escovar', 'escovacao', 'escova', 'fixo', 'braquete', 'bráquete'],
      'Com aparelho fixo, a higiene costuma exigir mais atenção ao redor dos bráquetes e do fio. Use a técnica, a escova e os acessórios indicados pelo seu dentista ou ortodontista. Se tiver dúvidas sobre a técnica, peça uma demonstração na próxima consulta.'),
  KbEntry('hyg_floss', 'hygiene', 'Como usar fio dental com aparelho?', ['fio', 'dental', 'passa-fio', 'interdental'],
      'Existem acessórios como passa-fio e escovas interdentais que facilitam a limpeza entre os dentes com aparelho. Pergunte ao seu ortodontista quais são adequados para o seu caso e com que frequência usá-los.'),
  KbEntry('hyg_excess', 'hygiene', 'Escovar mais vezes é sempre melhor?', ['excesso', 'muitas vezes', 'forca', 'força', 'demais'],
      'Não necessariamente. Escovar com muita força ou em excesso pode prejudicar gengivas e dentes. Siga a frequência e a técnica orientadas pelo seu profissional. O ORTHO LIFE não incentiva higiene além da sua rotina personalizada.'),
  KbEntry('hyg_device', 'hygiene', 'Como higienizar aparelho removível ou alinhador?', ['limpar', 'higienizar', 'lavar', 'removivel', 'removível', 'alinhador', 'placa', 'contencao', 'contenção'],
      'Cada material tem cuidados próprios. Siga as instruções de limpeza do seu ortodontista e do fabricante. Evite água muito quente e produtos não recomendados, que podem deformar ou danificar o dispositivo.'),
  KbEntry('el_what', 'elastics', 'Para que servem os elásticos?', ['elastico', 'elástico', 'elasticos', 'elásticos', 'servem'],
      'Elásticos ortodônticos são usados em alguns tratamentos como parte do plano definido pelo ortodontista. A quantidade, a posição, a força e o tempo de uso são definidos individualmente. Use exatamente como orientado.'),
  KbEntry('el_forgot', 'elastics', 'Esqueci de usar os elásticos. E agora?', ['esqueci', 'esquecer', 'nao usei', 'não usei', 'elastico', 'elasticos'],
      'Retome o uso conforme a orientação recebida e registre no app. Não compense por conta própria aumentando tempo ou quantidade. Se esquecer com frequência, converse com seu ortodontista — ele pode ajudar a organizar a rotina.'),
  KbEntry('el_change', 'elastics', 'Com que frequência trocar os elásticos?', ['troca', 'trocar', 'frequencia', 'frequência', 'elastico', 'elástico'],
      'A frequência de troca é definida pelo seu ortodontista. Registre-a no módulo de Elásticos para receber lembretes no horário certo.'),
  KbEntry('el_broke', 'elastics', 'O elástico arrebentou', ['arrebentou', 'rompeu', 'quebrou', 'elastico', 'elástico'],
      'Normalmente o paciente recebe elásticos extras para substituição. Siga a orientação do seu ortodontista para a troca. Se tiver dúvidas ou acabarem, entre em contato com o consultório.'),
  KbEntry('ret_why', 'retainer', 'Por que usar a contenção?', ['contencao', 'contenção', 'porque', 'por que', 'usar'],
      'A contenção é usada após a fase ativa do tratamento conforme o plano do ortodontista. O tempo e o período de uso (diurno, noturno) são definidos individualmente.'),
  KbEntry('ret_lost', 'retainer', 'Perdi ou quebrei minha contenção', ['perdi', 'quebrei', 'quebrou', 'perda', 'contencao', 'contenção'],
      'Registre a ocorrência no app e entre em contato com seu ortodontista o quanto antes para receber orientação. Não tente consertar o dispositivo.'),
  KbEntry('rem_night', 'removable', 'Esqueci de colocar o aparelho à noite', ['noite', 'dormir', 'esqueci', 'movel', 'móvel', 'removivel'],
      'Retome conforme a orientação recebida e registre no app. A rotina noturna do ORTHO LIFE envia um lembrete antes do seu horário de dormir — você pode ajustá-lo em Configurações.'),
  KbEntry('rem_tight', 'removable', 'O aparelho móvel está apertado', ['apertado', 'aperta', 'nao encaixa', 'não encaixa', 'movel', 'móvel'],
      'Algumas sensações podem ocorrer, mas desconforto persistente ou dificuldade de encaixe devem ser comunicados ao seu ortodontista. Registre no diário de desconforto para compartilhar.'),
  KbEntry('al_hours', 'aligners', 'Quantas horas usar os alinhadores?', ['horas', 'alinhador', 'alinhadores', 'quanto tempo'],
      'O tempo diário é definido pelo seu ortodontista. Registre a meta prescrita no módulo de Alinhadores para acompanhar seu tempo de uso.'),
  KbEntry('al_change', 'aligners', 'Quando trocar de placa?', ['trocar', 'placa', 'proxima', 'próxima', 'alinhador'],
      'Troque de placa somente conforme a orientação do seu ortodontista. O app registra a placa atual e a data prevista, mas nunca avança etapas automaticamente.'),
  KbEntry('al_eat', 'aligners', 'Posso comer com os alinhadores?', ['comer', 'beber', 'alimentacao', 'alimentação', 'alinhador'],
      'Siga as orientações recebidas sobre alimentação e bebidas durante o uso. Em geral, há cuidados específicos para não manchar ou danificar as placas — confirme com seu profissional.'),
  KbEntry('food', 'general', 'Quais alimentos evitar com aparelho?', ['alimento', 'comida', 'evitar', 'duro', 'pegajoso', 'chiclete'],
      'Alguns alimentos podem soltar bráquetes ou danificar o aparelho. Seu ortodontista indicará os cuidados alimentares para o seu caso. Registre-os como orientação pós-consulta para consultar quando precisar.'),
  KbEntry('pain_after', 'general', 'É normal sentir desconforto após manutenção?', ['dor', 'doendo', 'desconforto', 'manutencao', 'manutenção', 'sensivel', 'sensível'],
      'Algum desconforto pode ocorrer, mas cada caso é individual. Registre no diário de desconforto e siga as orientações do seu ortodontista. O app não indica medicamentos. Se a dor for intensa ou houver sinais de alerta, procure atendimento.'),
  KbEntry('loose', 'general', 'Um bráquete soltou ou o fio está machucando', ['solto', 'soltou', 'fio', 'machucando', 'espetando', 'braquete', 'bráquete'],
      'Registre a ocorrência e entre em contato com seu ortodontista para orientação. Não tente remover ou cortar partes do aparelho por conta própria.'),
  KbEntry('sport', 'general', 'Posso praticar esportes?', ['esporte', 'futebol', 'luta', 'protetor'],
      'Pergunte ao seu ortodontista sobre proteção bucal adequada para esportes de contato.'),
  KbEntry('routine_tips', 'routine', 'Como não esquecer a rotina?', ['esquecer', 'lembrar', 'rotina', 'habito', 'hábito', 'organizar'],
      'Associe os cuidados a hábitos que você já tem (por exemplo, escovar logo após o café). Ative os lembretes do app, use o registro rápido e acompanhe o foguinho. Se precisar de pausa, use a pausa justificada — sem punições.'),
  KbEntry('appt_prep', 'appointments', 'Como me preparar para a consulta?', ['consulta', 'preparar', 'levar', 'manutencao', 'manutenção', 'perguntar'],
      'Antes da consulta: gere um relatório do período, anote dúvidas, revise os registros de desconforto e ocorrências e leve os elásticos ou dispositivos, se orientado. Após a consulta, registre as novas orientações no app.'),
  KbEntry('app_privacy', 'app', 'Meus dados estão seguros?', ['dados', 'privacidade', 'seguro', 'seguranca', 'segurança', 'lgpd'],
      'Seus dados ficam criptografados neste aparelho e só são compartilhados quando você escolhe. Na Central de Privacidade você pode exportar ou excluir tudo.'),
  KbEntry('app_xp', 'app', 'Como funcionam os pontos e níveis?', ['xp', 'pontos', 'nivel', 'nível', 'medalha', 'conquista'],
      'Você ganha XP ao cumprir a rotina e as metas registradas. Níveis e medalhas representam dedicação, não evolução clínica. Exceder metas não gera pontos extras.'),
];
