# ORTHO LIFE — Smart Orthodontic Care

Aplicativo Flutter (Android primeiro, iOS preparado) que apoia pacientes ortodônticos
na rotina do tratamento: higiene, elásticos, contenções, aparelhos móveis, alinhadores,
orientações pós‑consulta, consultas, diário de desconforto, fotografias, jornada,
relatórios em PDF e gamificação (XP, níveis, medalhas, missões, foguinho e o mascote Ortho).

> O ORTHO LIFE **não** diagnostica, **não** prescreve e **não** cria metas clínicas.
> Tempos de uso e trocas vêm sempre do profissional responsável.

## Princípios
- **Local‑first e offline**: tudo funciona sem internet e sem conta.
- **Privacidade por padrão (LGPD)**: banco criptografado (SQLite3MultipleCiphers),
  fotos com AES‑256‑GCM e sem EXIF, chaves no Android Keystore, nenhum envio automático.
- **Somente ferramentas livres/gratuitas.**

## Requisitos
- Flutter 3.50+ / Dart 3.14+
- Android SDK (compileSdk 37 exigido por `flutter_local_notifications`)
- JDK 17

## Comandos
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # gera Drift
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release      # requer android/key.properties para assinatura real
flutter build appbundle --release
```

## Estrutura
```
lib/
  app/            bootstrap, roteamento, providers globais, bloqueio
  core/           banco, segurança, notificações, sync, tema, utilidades, l10n
  features/<x>/   domain (regras puras) · data (repositórios) · presentation (telas)
  shared/         widgets reutilizáveis
supabase/         migrações SQL com RLS (backend opcional)
test/             unit/ e database/ (banco real em memória/criptografado)
```

## Documentação
[PROJECT_SPEC](PROJECT_SPEC.md) · [ARCHITECTURE](ARCHITECTURE.md) ·
[DATABASE_SCHEMA](DATABASE_SCHEMA.md) · [SECURITY](SECURITY.md) · [PRIVACY](PRIVACY.md) ·
[ROADMAP](ROADMAP.md) · [PROGRESS](PROGRESS.md) · [CHANGELOG](CHANGELOG.md) ·
[TEST_REPORT](TEST_REPORT.md) · [RELEASE_CHECKLIST](RELEASE_CHECKLIST.md) · [CLAUDE](CLAUDE.md)

## Licença
Código proprietário do titular do projeto. Dependências sob suas licenças (MIT/BSD/Apache).
SQLite3MultipleCiphers é distribuído sob licença MIT.
