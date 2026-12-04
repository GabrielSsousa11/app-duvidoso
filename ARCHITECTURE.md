# Arquitetura

## Camadas
- **domain**: regras puras e testáveis (cálculo de uso, níveis, streak, missões, planejador
  de lembretes, regras de segurança do desconforto, motor do assistente, ICS).
- **data**: repositórios sobre Drift; recebem relógio injetável; auditam operações sensíveis.
- **presentation**: telas Riverpod 3 + go_router 18 (`StatefulShellRoute` com 5 abas).
- **core**: banco criptografado, `KeyManager`, `SecureFileStore`, notificações,
  `ReminderSync`, `SyncService`, tema e l10n.

## Fluxo de inicialização (`app/bootstrap.dart`)
1. `KeyManager` obtém/gera a chave do banco (Keystore via flutter_secure_storage).
2. Abre o SQLite3MultipleCiphers com `PRAGMA hexkey` em isolate de fundo.
3. Cria `ProviderContainer` com overrides (db, chaves, arquivos).
4. Inicializa notificações, `ReminderSync.start()` (observa tabelas e reagenda com debounce)
   e `RoutineEngine.catchUp()` (fecha dias pendentes, concede XP idempotente).

## Motor de rotina e gamificação
`RoutineEngine` é a única porta para concluir tarefas e conceder XP. Cada concessão usa
`idempotencyKey` (ex.: `daily:2026-06-10`), garantindo que reaberturas, toques duplos e
catch‑up nunca dupliquem XP. Medalhas são avaliadas a partir de `AchievementStats`.

## Notificações
`planReminders()` (puro) produz `PlannedReminder`s a partir de rotina, prescrições,
consultas e preferências; `NotificationService.applyPlan()` aplica o diff com IDs estáveis
(FNV‑1a). Horário silencioso: diários dentro da janela são omitidos; únicos são adiados.

## Sincronização (opcional)
`SyncService` mantém fila com backoff exponencial (30 s·2ⁿ, máx. 6 h), coalescência por
registro e lista branca de entidades. Só envia com autorização explícita e gateway
configurado. Autorização real fica no servidor (RLS em `supabase/migrations`).

## Desvios documentados em relação ao prompt
- `wear_sessions` única com coluna `kind` (em vez de tabelas separadas) — simplifica
  cálculos e relatórios.
- Removidos: `sqlite3_flutter_libs` (EOL; substituído pelos hooks do `sqlite3`),
  `workmanager` (desnecessário com agendamento do sistema + catch‑up na abertura),
  `lottie` (animações desenhadas com CustomPainter, sem assets de terceiros).
- Supabase/FCM: interface `RemoteGateway` pronta; cliente não incluído até haver credenciais.
