# Privacidade e LGPD

> Textos jurídicos do app (`lib/features/privacy/data/legal_texts.dart`) são **rascunhos
> preliminares** e precisam de revisão por advogado antes da publicação.

## Dados tratados
Dados de saúde (art. 5º, II — sensíveis): dispositivos, prescrições informadas pelo
paciente/profissional, registros de uso, higiene, desconforto, fotografias, consultas.
Dados cadastrais mínimos: apelido, faixa etária, horários de rotina.

## Bases legais
- Consentimento específico e destacado para dados de saúde (art. 11, I), registrado com
  versão do documento e data (`consent_records`).
- Menores: consentimento do responsável (art. 14), registrado no onboarding.

## Princípios aplicados
- **Necessidade**: sem coleta de localização, contatos, identificadores de publicidade.
- **Local‑first**: dados ficam no aparelho; nada é enviado sem autorização.
- **Sem comercialização** de dados pessoais ou odontológicos; sem SDKs de anúncios/analytics.
- **Transparência**: Central de Privacidade com documentos, histórico de autorizações e auditoria.

## Direitos do titular (art. 18) no app
| Direito | Como |
|---|---|
| Acesso / portabilidade | Central de privacidade → Exportar (JSON + fotos opcionais) |
| Correção | Perfil → Editar e edição de cada registro |
| Eliminação | Central de privacidade → Excluir (banco, arquivos e chaves) |
| Revogação do consentimento | Exclusão de conta; revogação granular quando houver backend |
| Informação sobre compartilhamento | Tela indica que não há vínculos ativos |

## Retenção
Enquanto o usuário mantiver o app. Desinstalar ou usar "Excluir" apaga tudo localmente.
Backup em nuvem do Android desativado para estes dados.

## Pendências
- Definir controlador, encarregado (DPO) e canal oficial de contato.
- Revisão jurídica dos textos; RIPD (relatório de impacto) antes de ativar backend.
