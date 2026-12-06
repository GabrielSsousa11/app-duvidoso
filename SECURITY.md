# Segurança

Nenhum software é inviolável. Este documento descreve os controles adotados, alinhados
ao OWASP MASVS v2, e os riscos residuais conhecidos.

## Controles por categoria MASVS
| Categoria | Controle | Onde |
|---|---|---|
| STORAGE‑1 | Banco inteiro criptografado (SQLite3MultipleCiphers, ChaCha20‑Poly1305 padrão) com chave aleatória de 256 bits | `core/database/database_opener.dart` |
| STORAGE‑1 | Fotos/anexos com AES‑256‑GCM (nonce aleatório por arquivo) e EXIF removido | `core/security/secure_file_store.dart` |
| STORAGE‑1 | Chaves no Android Keystore via `flutter_secure_storage` | `core/security/key_manager.dart` |
| STORAGE‑2 | `allowBackup=false` + regras de extração excluindo tudo | `AndroidManifest.xml`, `res/xml/*` |
| STORAGE‑2 | Logs sem conteúdo clínico; auditoria guarda só ação/entidade; erro de sync guarda só o tipo | `core/audit.dart`, `core/sync` |
| CRYPTO‑1/2 | Somente bibliotecas consolidadas (`cryptography`, SQLite3MC); nenhuma criptografia caseira | — |
| AUTH‑2 | Bloqueio do app: PIN (4/6), senha, credencial do aparelho e/ou biometria forte; bloqueio automático de imediato a 30 min | `features/security` |
| AUTH‑2 | PIN/senha/código de recuperação como verificador Argon2id (m=19 MiB, t=2, p=1, salt 16 B) no Keystore/Keychain; comparação em tempo constante | `security/data/secure_credential_service.dart` |
| AUTH‑2 | Limite persistente de tentativas (5→30 s, 10→5 min, 15+→30 min), não zera ao reabrir o app nem ao atrasar o relógio | `security/data/attempt_limiter.dart` |
| AUTH‑2 | Biometria só pelo sistema; Android exige classe 3 e chave do Keystore invalidada por novo cadastro; iOS compara `evaluatedPolicyDomainState` | `MainActivity.kt`, `AppDelegate.swift` |
| AUTH‑2 | Reconfirmação: telas sensíveis em sessão deslizante (2 min após sair; encerra ao bloquear); ações críticas dispensam por 30 s após autenticar; atividades externas pedidas pelo usuário (galeria, câmera, compartilhar, imprimir) toleram até 5 min sem rebloquear | `security_policy.dart`, `auth_guard.dart` |
| AUTH‑3 | Confirmação reforçada para exportar, compartilhar, imprimir, excluir e alterar segurança; fotos e relatórios atrás de `SensitiveGate` | `security/services/sensitive_route_guard.dart` |
| NETWORK‑1 | `usesCleartextTraffic=false`; nenhuma chamada de rede no modo local | manifesto |
| PLATFORM‑1 | Componentes não exportados (receivers de notificação `exported=false`) | manifesto |
| PLATFORM‑3 | `FLAG_SECURE` (configurável: global ou só em telas sensíveis); iOS: camada de privacidade no seletor de apps e conteúdo oculto durante gravação | `MainActivity.kt`, `AppDelegate.swift` |
| PLATFORM | Notificações com visibilidade privada e texto discreto por padrão ("Você possui uma tarefa pendente no ORTHO LIFE.") | `notification_service.dart`, `reminder_planner.dart` |
| CODE‑4 | Validação de entrada (faixas, tamanhos, tipos de imagem por assinatura) | repositórios |
| RESILIENCE | R8 (minify/shrink/ofuscação), remoção de `Log.d/v/i` nativo | `build.gradle.kts`, `proguard-rules.pro` |
| PRIVACY | Exportação e exclusão completas pelo usuário | `features/privacy` |

## Backend (quando ativado)
- O app usará apenas a chave pública *anon*; **nunca** `service_role`.
- Todas as permissões são verificadas no servidor por RLS (`supabase/migrations`).
  Escopos por vínculo; profissional só acessa após verificação de CRO; convites com hash
  SHA‑256 e expiração. `access_audit` (legível pelo paciente) hoje registra apenas o aceite de
  convites; **leituras de dados por profissionais ainda não são auditadas** (pendência).

## Central de Segurança — limitações por plataforma
- O bloqueio protege a **interface**; os dados já são cifrados em repouso independentemente
  dele. O PIN não é chave de criptografia (seria fraco); por isso redefini‑lo não apaga dados.
- **Android**: rostos de classe 2 (câmera) não são oferecidos — só biometria forte. O
  Android não deixa escolher a modalidade quando há digital e rosto fortes: aparece
  "Biometria do aparelho". No Android 9–10 o prompt de credencial do aparelho pode aceitar
  biometria fraca (limitação do sistema). Capturas de tela são bloqueadas por `FLAG_SECURE`.
- **iOS**: não há bloqueio de capturas de tela; o app cobre o conteúdo no seletor de apps e
  durante gravação/espelhamento. O código iOS foi escrito mas **não compilado nem testado**
  (requer macOS + Xcode).
- Recuperação offline depende do código de recuperação (ou da credencial do aparelho, se
  autorizada). Sem eles, só resta apagar os dados locais. Recuperação por conta online não
  existe enquanto o cliente de backend não estiver integrado.
- Ações rápidas de notificação ("Concluir", "Adiar") funcionam sem desbloquear, por
  conveniência; não exibem dados. Abrir uma área pela notificação exige autenticação.
- Atraso de relógio é tratado; um aparelho com root pode apagar os contadores do cofre.

## Riscos residuais
- Convites: `accept_invite` não limita tentativas; o código gerado pelo cliente deve ter alta
  entropia (≥ 12 caracteres aleatórios) e curta validade. Adicionar limitação de taxa (Edge Function/pg_net) antes de ativar.
- Aparelho com root/comprometido pode ler a memória do processo.
- Exportações (JSON/fotos) saem da proteção do app por decisão do usuário (há aviso).
- `FLAG_SECURE` impede capturas de tela do app quando "Ocultar conteúdo em segundo plano" está ativo (padrão); pode ser restrito às telas sensíveis.
- Revisão de segurança independente e testes em aparelhos reais ainda não realizados.

## Relato de vulnerabilidades
Envie para o contato de segurança a ser definido pelo titular antes do lançamento.
