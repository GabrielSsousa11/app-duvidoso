# Roadmap

## v1.0 (local) — atual
Todos os módulos locais (ver PROJECT_SPEC). Pendente: revisão clínica e jurídica,
testes em aparelhos reais, assinatura de release, materiais da Play Store.

## v1.1 — backend opcional (requer credenciais e custo do operador)
- Projeto Supabase; aplicar `supabase/migrations`; Auth por e‑mail/OTP.
- `SupabaseGateway` implementando `RemoteGateway`; tela de autorização de sincronização.
- Vínculo por código com profissional/responsável; escopos granulares e revogação.
- Push via FCM (`google-services.json`), sem conteúdo sensível no payload.

## v1.2 — portal profissional
- Painel web (Flutter Web ou framework livre) com prescrições remotas versionadas,
  orientações, relatórios compartilhados e mensagens não emergenciais.
- Verificação de CRO pelo operador.

## v1.3 — iOS
- Configuração de capabilities, Face ID (`NSFaceIDUsageDescription`), câmera, notificações.

## Futuro
- Widgets de tela inicial, Wear OS, mais idiomas (estrutura i18n já pronta: pt, en).
