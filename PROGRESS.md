# Progresso

| Fase | Conteúdo | Estado |
|---|---|---|
| 0 Auditoria | repositório vazio (template Flutter); plano e decisões de dependências | ✅ |
| 1 Fundação | pubspec, l10n, tema, utilidades de tempo | ✅ |
| 2 Dados e segurança | 30 tabelas Drift, SQLite3MC, Keystore, AES‑GCM, auditoria | ✅ |
| 3 Motor | uso, prescrições versionadas, XP idempotente, medalhas, streak, missões | ✅ |
| 4 Notificações | planejador puro, serviço, sincronização automática, ações | ✅ |
| 5 Telas do paciente | dashboard, onboarding, higiene, uso, alinhadores, orientações, calendário, desconforto, fotos, jornada, mascote, relatórios | ✅ |
| 6 Assistente | base local + regras de urgência | ✅ (revisão clínica pendente) |
| 7 Privacidade/config/perfil | exportação, exclusão, consentimentos, tema, biometria, perfil | ✅ |
| 8 Backend opcional | fila de sync + migrações com RLS | ✅ esquema · ⏳ cliente (credenciais) |
| 9 Android | manifesto, gradle, R8, ícones, splash | ✅ APK debug e release (R8) gerados |
| 10 Documentação | 12 documentos + materiais da loja | ✅ |
| 12 Central de Segurança | PIN/senha Argon2id, biometria forte nativa (Kotlin/Swift), bloqueio automático, recuperação, áreas sensíveis, histórico, notificações discretas | ✅ Android compilado · ⏳ iOS requer Xcode · ⏳ aparelhos reais |
| 13 Adesão e Elásticos | AdherenceEngine, ElasticScheduleEngine, ChallengeEngine, cartões do painel, Central de Elásticos, estatísticas, central de notificações, banco v3, relatório | ✅ Android compilado · ⏳ imagens de referência não recebidas · ⏳ aparelhos reais |
| 11 Publicação | assinatura, Play Console, revisões | ⏳ ação humana |

## Pendências da fase 13
- Ajustes visuais finos quando as imagens de referência forem enviadas.
- Pesos por categoria configuráveis na interface (o motor já aceita pesos).
- Integração do portal profissional remoto com os novos campos (esquema local pronto).
