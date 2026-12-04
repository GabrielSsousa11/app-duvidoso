# Changelog

## [1.0.0‑dev] — 2026‑12‑04
### Adicionado
- Banco local criptografado (30 tabelas), chaves no Keystore, arquivos AES‑GCM.
- Motor de rotina e gamificação: XP idempotente, níveis, 12 medalhas, missões, foguinho, pausas.
- Módulos: higiene, elásticos, contenção, aparelho móvel, alinhadores, prescrições
  versionadas, orientações, calendário (.ics), desconforto com mapa bucal, fotos,
  jornada, relatórios PDF, mascote Ortho, assistente local.
- Notificações locais com categorias, horário silencioso, adiar e reagendamento automático.
- Central de privacidade (exportação, exclusão total, consentimentos, auditoria).
- Configurações (tema, cores, movimento reduzido, biometria), perfil, portal profissional informativo.
- Fila de sincronização com backoff e migrações Supabase com RLS.
- Configuração Android: `com.ortholife.app`, permissões mínimas, sem backup, FLAG_SECURE,
  R8, desugaring, ícone adaptativo e splash.

## [1.0.0‑dev.1] — 2026‑12‑04
### Corrigido
- App travava na tela de abertura na versão release: `shrinkResources` removia o ícone
  de notificação `ic_stat_ortho` (referenciado só pelo nome), e a inicialização falhava
  antes de desenhar a interface. Adicionado `res/raw/keep.xml`.
- Inicialização resiliente: falhas de notificações/lembretes não impedem a abertura;
  falha fatal (banco) mostra tela de erro com "Tentar novamente".

## [1.0.0‑dev.2] — 2026‑12‑04 (auditoria geral)
### Corrigido
- Bloqueio por biometria podia reativar em loop com bloqueio "imediato".
- Lembrete de fotografia nunca disparava (âncora deslizante) e resync concorrente podia perder lembretes.
- Consulta: editar sem mudar o horário reagendava e reabria o status (comparação UTC × local).
- Prescrição: nova versão valia um dia antes da data de início; início futuro deixava dias sem meta.
- Registros de higiene duplicados ao concluir/desfazer/refazer.
- Onboarding não era atômico (repetir após falha duplicava registros); agora tudo ou nada.
- Fotos: cópias temporárias em texto claro no cache agora são apagadas; processamento em isolate;
  anexos de desconforto removidos ao excluir o registro ou abandonar o formulário.
- Painel não virava o dia à meia-noite com o app aberto; metas de ontem agora são reavaliadas ao parar o cronômetro.
- Overflows de layout (dashboard, perfil, formulários, calendário, cronômetro, anéis) com fonte ampliada.
- `prefs!` nulo no painel/medalhas antes do carregamento; aviso de localização Cupertino.
### Adicionado
- Testes de widget para todas as telas e fluxos principais (132 testes no total).
- Tela de erro de inicialização com "Tentar novamente" e "Apagar dados e recomeçar".
