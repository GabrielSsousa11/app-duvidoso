# Changelog

## [1.0.0-dev.6] — 2026‑12‑06
### Corrigido — biometria pedida repetidamente
- Voltar da galeria, câmera/permissão da câmera, compartilhar, imprimir/PDF ou da permissão de
  notificações não bloqueia mais o app (atividades externas abertas pelo usuário, via
  `AuthGuard.external`, toleram até 5 min fora; acima disso o bloqueio volta a valer).
- Áreas protegidas (Fotos, Comparar, Relatórios): a sessão sensível agora é deslizante —
  enquanto uma tela protegida autorizada estiver aberta não há nova confirmação; ao sair, vale
  por mais 2 min. Bloquear o app encerra a sessão.
- Ações críticas (compartilhar, exportar, excluir) dispensam nova confirmação por 30 s após
  uma autenticação. Configurações de segurança continuam pedindo sempre.

## [1.0.0-dev.5] — 2026‑12‑05
### Adicionado — Dashboard de Adesão e Central Inteligente de Elásticos
- Cabeçalho inteligente (logo, sequência, notificações com contador, perfil) e acesso rápido
  aos módulos com rolagem horizontal.
- Cartão **Adesão de Hoje**: indicador circular animado, faixas de cor, mensagens sem culpa,
  linhas por módulo; média ponderada só das metas ativas; "Nenhuma meta cadastrada para hoje".
- Cartão **Troca dos Elásticos** com 6 estados, contagem regressiva baseada em horários
  persistidos, botão "Troquei os Elásticos Agora (+15 XP)" com desfazer, proteção a toque
  duplo, troca extra sem XP e justificativa de troca pendente.
- **Desafio 7 Dias de Elásticos** (seg.–dom., horas + trocas, +150 XP uma vez, medalha
  "Mestre dos Elásticos") e desafio de 30 dias (+500 XP, medalha "Constância Elástica").
- Telas: Central de Elásticos (`/elastics`), Estatísticas de adesão (`/adherence`),
  Central de notificações (`/notifications`).
- Orientação dos elásticos: tipo, classe, tamanho, força, posicionamento, protocolo de troca
  (intervalo, horários, momentos da rotina, quantidade), situação (ativa/pausada/suspensa/
  concluída) e término. Origem sempre indicada ("Informado por você" ≠ profissional verificado).
- Lembretes de troca por horário da agenda, com ação "Concluir" e respeito ao silêncio.
- Relatório: adesão geral (médias semanais/mensais), trocas registradas × programadas,
  histórico de trocas e justificativas.
- Tema padrão turquesa (#0891B2) com fundo #F3F7FA, adaptado ao modo escuro.
- Banco v3 (não destrutivo): colunas novas em `prescriptions`, `elastic_replacements` e
  `notification_history`; tabelas `daily_adherence_records` e `challenge_progress`.

## [1.0.0-dev.4] — 2026‑12‑05
### Adicionado — Central de Segurança Biométrica e Controle de Acesso
- Perfil > Configurações > **Segurança e acesso**: bloqueio do app com PIN (4 ou 6 dígitos,
  6 recomendado), senha personalizada ou credencial do aparelho, com biometria opcional
  (Face ID, Touch ID, impressão digital, reconhecimento facial forte ou "biometria do
  aparelho" quando o Android não distingue).
- Detecção do aparelho: classe da biometria no Android (fraca não é aceita), Face ID/Touch ID
  no iOS, credencial configurada, bloqueio pelo sistema.
- PIN e senha protegidos por Argon2id no Keystore/Keychain; PINs previsíveis e senhas comuns
  recusados; indicador de qualidade; compatível com gerenciadores de senha.
- Limite de tentativas persistente (30 s / 5 min / 30 min) com oferta de recuperação.
- Código de recuperação (mostrado uma vez), recuperação opcional pelo bloqueio de tela do
  aparelho e opção explícita de apagar dados como último recurso.
- Bloqueio automático (imediato, 30 s, 1, 2, 5, 10, 15 ou 30 min), "Bloquear agora",
  bloqueio sempre ao abrir o app.
- Tela de desbloqueio com teclado numérico acessível, sem dados pessoais.
- Áreas sensíveis (fotos, comparação, relatórios) e confirmação de identidade para
  exportar, compartilhar, imprimir e excluir registros.
- Proteção de tela configurável (FLAG_SECURE / camada de privacidade no iOS) e conteúdo
  oculto durante gravação de tela no iOS.
- Notificações discretas por padrão.
- Histórico local de acesso (90 dias) e sugestão opcional "Proteja seu sorriso".
- Banco v2: tabelas `security_preferences` e `security_events` (migração não destrutiva;
  o bloqueio da versão anterior é preservado como "credencial do aparelho").
### Corrigido
- Botão "voltar" com o app bloqueado podia fechar a tela protegida por baixo.

## [1.0.0-dev.3]
### Corrigido
- Bloqueio por biometria não desbloqueava: o prompt era aberto enquanto o app ainda voltava do segundo plano e o sistema o cancelava. Agora a autenticação espera o app estar em primeiro plano, usa prompt persistente (retoma se o sistema pausar o app) e trata cancelamentos e bloqueio por tentativas com mensagens claras.
- Tema Android passou a herdar de `Theme.AppCompat` (exigência do BiometricPrompt).
### Adicionado
- Desbloqueio por reconhecimento facial quando o aparelho o oferece a apps (Face ID no iOS, com `NSFaceIDUsageDescription`), além de digital e PIN do aparelho.
- Tela de bloqueio mostra os métodos disponíveis e pede de novo ao voltar ao app.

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
