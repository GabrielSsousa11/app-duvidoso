# Relatório de testes

**Data:** 2026‑12‑04 · **Ambiente:** Linux (container), Flutter 3.50.1 / Dart 3.14

| Verificação | Resultado |
|---|---|
| `flutter analyze` | **No issues found** |
| `flutter test` | **132 testes, todos aprovados** |
| `flutter build apk --debug` | **sucesso** (`app-debug.apk`) |
| `flutter build apk --release` | **sucesso** com R8 (`app-release.apk`, 82,1 MB universal; assinado com chave de debug) |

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
| database/encryption_test | banco ilegível sem chave, chave errada rejeitada, AES‑GCM, EXIF |
| database/engine_test | XP idempotente, desfazer, catch‑up, proteção de prescrição remota |
| database/report_test | agregação do relatório |
| database/privacy_test | exportação sem caminhos internos; exclusão de banco, arquivos e chaves |
| database/sync_test | nada sai sem autorização, backoff, coalescência, lista branca |
| widget/screens_smoke_test | documentos legais, portal profissional e tela de erro de inicialização |
| widget/all_screens_test | 31 telas com banco real em 360 px, fonte ×1,0 e ×1,6: sem exceções nem overflow |
| widget/onboarding_flow_test | fluxo completo do onboarding (termos → perfil → dispositivos → prescrição → conclusão) |
| widget/daily_flow_test | concluir missão no painel (tarefa + higiene + XP) e iniciar/pausar cronômetro |
| database/regressions_test | consulta sem reagendar, prescrição futura, anexos apagados, higiene sem duplicar, lembrete de foto |

## Não coberto (requer aparelho real)
Entrega de notificações agendadas/após reboot, biometria, câmera, Keystore real,
`FLAG_SECURE`, desempenho, acessibilidade com TalkBack.

## Build Android
O build depende do download de artefatos do Maven Central; neste ambiente o repositório
respondeu HTTP 429 (Too Many Requests) nas primeiras tentativas; com repetição e menos
workers, os builds debug e release concluíram. O APK universal inclui todas as ABIs;
o AAB/`--split-per-abi` reduz o tamanho por aparelho. O APK ainda não foi executado em
aparelho/emulador.
