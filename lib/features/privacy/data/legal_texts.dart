/// Documentos jurídicos PRELIMINARES. Devem ser revisados por profissional
/// especializado (LGPD / direito digital / saúde) antes da publicação.
abstract final class LegalTexts {
  static const version = '2026-12-04-preliminar';
  static const contactEmail = 'privacidade@ortholife.app'; // definir canal oficial antes do lançamento

  static const draftNotice =
      'Versão preliminar sujeita a revisão jurídica especializada antes da publicação.';

  static const privacyPolicy = '''
POLÍTICA DE PRIVACIDADE — ORTHO LIFE
Versão $version · $draftNotice

1. Quem somos
O ORTHO LIFE é um aplicativo de organização da rotina de pacientes ortodônticos. O controlador dos dados será identificado na versão final deste documento.

2. Dados tratados
• Dados de cadastro: nome ou apelido, faixa etária, horários habituais.
• Dados de saúde bucal (dados pessoais sensíveis — LGPD, art. 5º, II): tipo de aparelho, orientações e prescrições registradas, tempo de uso de dispositivos, registros de higiene, diário de desconforto, fotografias de acompanhamento e consultas.
• Dados técnicos mínimos necessários ao funcionamento (ex.: preferências de notificação).

3. Onde os dados ficam
Por padrão, todos os dados permanecem somente neste aparelho, em banco de dados criptografado (AES-256) com chave protegida pelo Android Keystore. Fotografias e anexos são criptografados individualmente. Não há envio a servidores sem ação e autorização sua.

4. Finalidades e bases legais
• Organizar sua rotina, lembretes, relatórios e gamificação — consentimento específico e destacado (art. 11, I) e tutela da saúde quando aplicável (art. 11, II, "f").
• Compartilhamento de relatórios com seu ortodontista — somente quando você escolher compartilhar.
• Menores de idade — tratamento com consentimento específico de pelo menos um dos pais ou responsável legal (art. 14).

5. Compartilhamento
Não vendemos nem comercializamos dados pessoais ou odontológicos. Não usamos dados de saúde para publicidade. Relatórios e fotografias só saem do aparelho quando você os compartilha (WhatsApp, e-mail ou compartilhamento do Android) e, nesse caso, passam a seguir as regras do serviço escolhido. Metadados das fotos (como localização) são removidos antes do armazenamento.

6. Funcionalidades online futuras
A sincronização com o portal do ortodontista, quando disponível, será opcional, exigirá conta, vínculo autorizado e novo consentimento, com servidores protegidos por controle de acesso por linha (Row Level Security).

7. Seus direitos (art. 18)
Confirmação e acesso, correção, anonimização ou eliminação, portabilidade (exportação em arquivo), informação sobre compartilhamentos, revogação do consentimento e eliminação dos dados. Use a Central de Privacidade do app ou o contato abaixo.

8. Retenção
Os dados permanecem enquanto você usar o app. A exclusão de conta apaga o banco, os arquivos e as chaves de criptografia deste aparelho de forma irreversível.

9. Segurança
Adotamos criptografia em repouso, bloqueio biométrico opcional, ausência de dados clínicos em logs e princípio do menor privilégio. Nenhum sistema é invulnerável; em caso de incidente relevante, comunicaremos conforme a legislação.

10. Contato do encarregado
$contactEmail
''';

  static const terms = '''
TERMOS DE USO — ORTHO LIFE
Versão $version · $draftNotice

1. Finalidade
O ORTHO LIFE auxilia o paciente a organizar a rotina do tratamento ortodôntico, registrar informações e se comunicar com seu ortodontista.

2. O app NÃO é serviço médico ou de emergência
O app não realiza diagnósticos, não prescreve medicamentos, não altera prescrições e não substitui consultas. Metas de uso exibidas são aquelas registradas a partir da orientação do seu ortodontista. Em situações de urgência (dificuldade para respirar ou engolir, sangramento intenso, inchaço importante), procure atendimento de urgência imediatamente.

3. Responsabilidade pelos registros
As informações são autorrelatadas e devem refletir as orientações recebidas. Em caso de dúvida, consulte seu profissional.

4. Gamificação
Pontos, níveis e medalhas são recursos motivacionais sem valor monetário e não representam evolução clínica.

5. Gratuidade
As funcionalidades essenciais de acompanhamento são gratuitas. Eventuais recursos empresariais para clínicas serão informados previamente.

6. Menores de idade
O uso por menores exige autorização de pai, mãe ou responsável legal.

7. Alterações
Mudanças relevantes destes termos serão informadas no app, com registro da versão aceita.
''';

  static const sensitiveDataNotice = '''
AVISO SOBRE DADOS SENSÍVEIS
Informações sobre sua saúde bucal são dados pessoais sensíveis. No ORTHO LIFE elas ficam criptografadas no seu aparelho, não aparecem na tela de bloqueio por padrão e só são compartilhadas por ação sua. Você pode exportar ou apagar tudo a qualquer momento na Central de Privacidade.
''';

  static const retention = '''
POLÍTICA DE RETENÇÃO
• Registros de rotina, uso, higiene, desconforto, consultas e fotografias: mantidos enquanto a conta local existir.
• Histórico de versões de prescrições e orientações: mantido para rastreabilidade enquanto a conta existir.
• Registros de auditoria (sem conteúdo clínico): mantidos enquanto a conta existir.
• Relatórios gerados: arquivos temporários removidos após o compartilhamento.
• Exclusão de conta: remoção imediata e irreversível de banco, arquivos e chaves deste aparelho.
''';
}
