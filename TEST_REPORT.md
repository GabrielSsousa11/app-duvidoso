# Relatório de testes

**Data:** 2026‑12‑05 · **Ambiente:** Linux (container), Flutter 3.50.1 / Dart 3.14

| Verificação | Resultado |
|---|---|
| `flutter analyze` | **No issues found** |
| `flutter test` | **239 testes, todos aprovados** (inclui `test/unit/lifecycle_guard_test.dart`: atividades externas não rebloqueiam; sessão sensível deslizante) |
| `flutter build apk --debug` | **sucesso** (`app-debug.apk`) |
| `flutter build apk --release` | **sucesso** com R8 (`app-release.apk`, 84,1 MB universal; assinado com chave de debug) — v1.0.0-dev.5 |
| iOS (`AppDelegate.swift`) | **não compilado** — requer macOS + Xcode |

## Cobertura por arquivo
| Arquivo | Foco |
|---|---|
| unit/time_and_wear_test | intervalos, divisão à meia‑noite, sobreposição, adesão, validação |
| unit/gamification_test | curva de níveis, streak com pausas, medalhas |
| unit/missions_test | missões do dia, estado de higiene |
| unit/reminder_planner_test | horário silencioso, categorias, consultas, trocas de elástico, sugestão |
| unit/ics_test | exportação iCalendar |
| unit/safety_rules_test | alertas do diário de desconforto |
| unit/assistant_test | urgência, encaminhamento ao profissional, busca |
| unit/security_policy_test | tentativas, PIN previsível, senha, código de recuperação, bloqueio automático, detecção Face ID/Touch ID/digital/rosto fraco/sem hardware, notificações discretas |
| database/encryption_test | banco ilegível sem chave, chave errada rejeitada, AES‑GCM, EXIF |
| database/engine_test | XP idempotente, desfazer, catch‑up, proteção de prescrição remota |
| database/report_test | agregação do relatório |
| database/privacy_test | exportação sem caminhos internos; exclusão de banco, arquivos e chaves |
| database/sync_test | nada sai sem autorização, backoff, coalescência, lista branca |
| widget/screens_smoke_test | documentos legais, portal profissional e tela de erro de inicialização |
| widget/all_screens_test | 45 telas (inclui segurança, Central de Elásticos, estatísticas, central de notificações e 3 em tema escuro) com banco real em 360 px, fonte ×1,0 e ×1,6: sem exceções nem overflow |
| widget/onboarding_flow_test | fluxo completo do onboarding (termos → perfil → dispositivos → prescrição → conclusão) |
| widget/daily_flow_test | concluir missão no painel (tarefa + higiene + XP) e iniciar/pausar cronômetro |
| database/security_test | Argon2id (inclusive custo OWASP real), salt individual, limitador persistente e relógio atrasado, migração v1→v2 sem perda, retenção, PIN/senha/biometria/credencial, invalidação de biometria (Android e iOS), cancelamento, recuperação preservando dados, desativação, confirmação reforçada, FLAG_SECURE, cronômetro durante bloqueio |
| widget/app_lock_flow_test | app completo: abre bloqueado sem dados pessoais, PIN errado/certo, notificação/deep link e "voltar" não contornam, área sensível pede confirmação, senha com visualização |
| unit/adherence_elastics_test | exemplo 74,24%→74%, metas inativas, sem metas (nunca 0/100%), 99,6%≠100%, pesos, faixas, médias sem dias vazios; protocolos de troca (3/dia ≠ 8 h), estados, meia‑noite, "reinício", relógio atrasado, pausa; desafio semanal, horas × trocas, pausas, sequência |
| database/elastics_adherence_test | toque duplo, trocas extras sem XP, desfazer sem XP duplicado, sem prescrição, persistência entre reinícios, meta não retroativa, adesão elásticos+higiene com sessão atravessando a meia‑noite, pausa, desafio +150 XP uma vez + medalha, prescrição remota protegida, migração v2→v3 |
| widget/elastic_card_test | estado neutro sem orientação, "Informado por você", registro com toque duplo, painel atualiza sozinho, desfazer remove XP (tema escuro) |
| database/regressions_test | consulta sem reagendar, prescrição futura, anexos apagados, higiene sem duplicar, lembrete de foto |

## Não coberto (requer aparelho real)
Adesão/elásticos: notificação de troca disparando após reboot e mudança de fuso real; animações em aparelho de entrada.
Entrega de notificações agendadas/após reboot, câmera, desempenho, acessibilidade com
TalkBack/VoiceOver. Segurança: BiometricPrompt real (digital, rosto classe 3), invalidação
real da chave ao cadastrar nova digital, Face ID/Touch ID, `FLAG_SECURE` em "Recentes",
camada de privacidade do iOS, tempo do Argon2id em aparelhos de entrada, reinício do aparelho.

## Build Android
O build depende do download de artefatos do Maven Central; neste ambiente o repositório
respondeu HTTP 429 (Too Many Requests) nas primeiras tentativas; com repetição e menos
workers, os builds debug e release concluíram. O APK universal inclui todas as ABIs;
o AAB/`--split-per-abi` reduz o tamanho por aparelho. O APK ainda não foi executado em
aparelho/emulador.
