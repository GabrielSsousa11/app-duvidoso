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
