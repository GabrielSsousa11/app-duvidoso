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
| AUTH‑2 | Bloqueio opcional por biometria/PIN do aparelho e bloqueio automático por inatividade | `app/app.dart` |
| NETWORK‑1 | `usesCleartextTraffic=false`; nenhuma chamada de rede no modo local | manifesto |
| PLATFORM‑1 | Componentes não exportados (receivers de notificação `exported=false`) | manifesto |
| PLATFORM‑3 | `FLAG_SECURE`: conteúdo oculto em apps recentes e capturas | `MainActivity.kt` |
| PLATFORM | Notificações com visibilidade privada por padrão | `notification_service.dart` |
| CODE‑4 | Validação de entrada (faixas, tamanhos, tipos de imagem por assinatura) | repositórios |
| RESILIENCE | R8 (minify/shrink/ofuscação), remoção de `Log.d/v/i` nativo | `build.gradle.kts`, `proguard-rules.pro` |
| PRIVACY | Exportação e exclusão completas pelo usuário | `features/privacy` |

## Backend (quando ativado)
- O app usará apenas a chave pública *anon*; **nunca** `service_role`.
- Todas as permissões são verificadas no servidor por RLS (`supabase/migrations`).
  Escopos por vínculo; profissional só acessa após verificação de CRO; convites com hash
  SHA‑256 e expiração. `access_audit` (legível pelo paciente) hoje registra apenas o aceite de
  convites; **leituras de dados por profissionais ainda não são auditadas** (pendência).

## Riscos residuais
- Convites: `accept_invite` não limita tentativas; o código gerado pelo cliente deve ter alta
  entropia (≥ 12 caracteres aleatórios) e curta validade. Adicionar limitação de taxa (Edge Function/pg_net) antes de ativar.
- Aparelho com root/comprometido pode ler a memória do processo.
- Exportações (JSON/fotos) saem da proteção do app por decisão do usuário (há aviso).
- `FLAG_SECURE` impede capturas de tela do app; avaliar com usuários.
- Revisão de segurança independente e testes em aparelhos reais ainda não realizados.

## Relato de vulnerabilidades
Envie para o contato de segurança a ser definido pelo titular antes do lançamento.
