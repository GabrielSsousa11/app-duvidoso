# Especificação do produto

## Público
Pacientes ortodônticos (crianças com responsáveis, adolescentes e adultos) e, futuramente,
profissionais e responsáveis vinculados com consentimento.

## Módulos e estado
| Módulo | Estado | Observações |
|---|---|---|
| Onboarding (8 passos, consentimentos) | ✅ | registra versão dos documentos aceitos |
| Dashboard (missões do dia, uso, semana, medalhas, dica) | ✅ | |
| Higiene (rotina editável, timer de escovação 2 min, foguinho) | ✅ | |
| Elásticos / contenção / aparelho móvel (cronômetro, uso manual, trocas, ocorrências) | ✅ | tempo calculado por intervalos, dividido à meia‑noite |
| Alinhadores (ciclos, troca, placa atual) | ✅ | |
| Prescrições versionadas | ✅ | origem paciente/profissional; nunca sugeridas pelo app |
| Orientações pós‑consulta (modelos, leitura, anexos) | ✅ | |
| Calendário de consultas (histórico, exportação .ics) | ✅ | |
| Diário de desconforto (mapa bucal, sintomas, regras de alerta) | ✅ | alertas orientam a procurar o profissional, sem diagnóstico |
| Fotos de evolução (criptografadas, sem EXIF, comparação) | ✅ | |
| Jornada do tratamento (etapas editáveis) | ✅ | modelo ilustrativo, personalizável |
| Relatórios PDF (adesão, desconforto, ocorrências) | ✅ | compartilhamento manual |
| Gamificação (XP, 12 medalhas, níveis, missões, foguinho, pausas) | ✅ | XP idempotente |
| Mascote Ortho (roupas, acessórios e cenários desbloqueáveis) | ✅ | |
| Notificações locais (categorias, horário silencioso, adiar) | ✅ | inexatas; sem permissão de alarme exato |
| Assistente Ortho (base local, regras de urgência) | ✅ | conteúdo pendente de revisão clínica |
| Central de privacidade (exportar, excluir, consentimentos, auditoria) | ✅ | |
| Configurações e bloqueio biométrico | ✅ | |
| Portal profissional, modo responsável, mensagens | ⏳ | exige backend + credenciais; esquema e RLS prontos |
| Push (FCM) | ⏳ | exige projeto Firebase (`google-services.json`) |
| iOS | ⏳ | código multiplataforma; falta configuração/assinatura Apple |

## Fora de escopo
Diagnóstico, telemedicina, prescrição, venda de dados, publicidade direcionada.
