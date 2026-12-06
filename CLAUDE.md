# CLAUDE.md — guia para agentes neste repositório

## Ambiente
- `export PATH=/opt/flutter/bin:$PATH` · `ANDROID_HOME=/opt/android-sdk`
- Flutter 3.50: importe Material de `package:material_ui/material_ui.dart`
  (`package:flutter/material.dart` está obsoleto).
- Após mudar tabelas: `dart run build_runner build --delete-conflicting-outputs`.
- Após mudar `.arb`: `flutter gen-l10n`.
- Sempre rodar `flutter analyze` (meta: zero issues) e `flutter test` antes de commitar.

## Regras invioláveis
- Nunca inventar metas clínicas, diagnosticar ou alterar prescrições automaticamente.
  Prescrição `professional_remote` não pode ser sobrescrita pelo paciente.
- Nunca colocar chaves administrativas/`service_role` no app; autorização é RLS no servidor.
- Nunca registrar dados odontológicos em logs (`AuditLogger` guarda só ação/entidade).
- Nunca enviar dados sem autorização explícita (`SyncService.flush(userAuthorized:)`).
- Notificações: conteúdo oculto na tela de bloqueio por padrão.
- Ícones devem ser `const IconData` (tree‑shaking de release).
- Datas no banco em UTC; dias calculados em horário local (`time_utils.dart`).
- XP sempre com `idempotencyKey` único.
- Segurança de acesso (`features/security`): PIN/senha/código de recuperação só como
  verificador Argon2id no cofre (`PlatformSecretStore.credentials()`); nunca no banco,
  em SharedPreferences, em logs ou em mensagens de erro. Biometria só pelos mecanismos do
  sistema (canal `com.ortholife.app/security`); nunca câmera/reconhecimento próprio.
- Adesão/elásticos (`features/adherence`, `features/elastics`): só dados reais. Sem meta ativa
  → "Nenhuma meta cadastrada para hoje" (nunca 0%/100% automáticos); metas pausadas/suspensas/
  concluídas não entram no cálculo; dias sem registro ficam fora das médias. Próxima troca vem
  de timestamps persistidos (`ElasticScheduleEngine`), nunca de Timer; "3 trocas/dia" ≠ "a cada
  8 h". Registrar troca só por `RoutineEngine.logElasticChange` (anti‑duplicidade, XP limitado
  às trocas programadas, desfazer remove o XP). Registros retroativos não pontuam.
- Telas externas abertas a pedido do usuário (galeria, câmera/permissões, compartilhar,
  imprimir, permissão de notificação) devem ser chamadas dentro de `AuthGuard.external`
  (senão o app rebloqueia e pede biometria de novo ao voltar).
- Rotas com fotos/relatórios: envolver em `SensitiveGate`. Exportar, compartilhar,
  imprimir ou excluir registros: chamar `confirmIdentity(context, reason: ...)` antes.
- Nunca apagar dados clínicos por tentativas erradas; o bloqueio visual não substitui a
  criptografia (banco e arquivos já são cifrados independentemente).

## Convenções
- `features/<módulo>/{domain,data,presentation}`; regras puras em `domain` com testes unitários.
- Repositórios recebem `DateTime Function() now` para testes determinísticos (`FakeClock`).
- Textos de UI em pt‑BR; chaves de l10n em `lib/core/localization/arb`.
- Banco v3: migrações idempotentes (`_addColumnIfMissing`); meta e versão da prescrição ficam
  congeladas em `daily_adherence_records` ao finalizar o dia (não retroativo).
- Testes que montam telas/app usam `...securityOverrides()` (`test/helpers/security_fakes.dart`):
  cofre em memória, Argon2id de custo baixo e `FakePlatformSecurity`.
