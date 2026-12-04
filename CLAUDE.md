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

## Convenções
- `features/<módulo>/{domain,data,presentation}`; regras puras em `domain` com testes unitários.
- Repositórios recebem `DateTime Function() now` para testes determinísticos (`FakeClock`).
- Textos de UI em pt‑BR; chaves de l10n em `lib/core/localization/arb`.
