# Checklist de lançamento (Google Play)

## Bloqueadores que exigem ação humana
- [ ] **Revisão clínica** por cirurgião‑dentista ortodontista: base do assistente
      (`knowledge_base.dart`, `knowledgeBaseReviewed = false`), regras de alerta do
      desconforto (`safety_rules.dart`), modelos de orientação e jornada.
- [ ] **Revisão jurídica** dos textos LGPD (`legal_texts.dart`), definição de controlador,
      encarregado (DPO) e e‑mail oficial (substituir `privacidade@ortholife.app`).
- [ ] **Chave de assinatura**: gerar upload key e criar `android/key.properties`
      (`storeFile`, `storePassword`, `keyAlias`, `keyPassword`) — nunca versionar.
- [ ] Conta Google Play Console (taxa única de US$ 25).
- [ ] Testes em aparelhos reais (Android 8–16): notificações após reboot, Doze,
      biometria, câmera, exclusão de dados, modo escuro, fonte grande, TalkBack.

## Técnico
- [x] `flutter analyze` sem issues
- [x] `flutter test` verde
- [x] applicationId `com.ortholife.app`, permissões mínimas
- [x] `allowBackup=false`, regras de extração, `FLAG_SECURE`, cleartext desativado
- [x] R8 minify/shrink, desugaring
- [x] Ícone adaptativo e splash
- [x] `flutter build apk --release` (R8) compila
- [ ] `flutter build appbundle --release` assinado com chave real
- [ ] Ícone final por designer (atual é vetorial simples) e capturas de tela
- [ ] Versão em `pubspec.yaml` (`version: x.y.z+build`)

## Play Console
- [ ] Ficha da loja (`store/listing_pt-BR.md`)
- [ ] Formulário de Segurança dos dados (`store/data_safety.md`)
- [ ] Classificação de conteúdo (IARC) e público‑alvo (inclui menores → Families Policy)
- [ ] Declaração de app de saúde (Health apps declaration)
- [ ] URL pública da política de privacidade
- [ ] Teste interno → fechado (≥ 12 testadores por 14 dias, se conta pessoal nova) → produção
