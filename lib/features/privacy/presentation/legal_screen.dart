import 'package:material_ui/material_ui.dart';

import '../data/legal_texts.dart';

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.doc});
  final String doc;
  @override
  Widget build(BuildContext context) {
    final (title, text) = switch (doc) {
      'terms' => ('Termos de Uso', LegalTexts.terms),
      'sensitive' => ('Dados sensíveis', LegalTexts.sensitiveDataNotice),
      'retention' => ('Retenção de dados', LegalTexts.retention),
      _ => ('Política de Privacidade', LegalTexts.privacyPolicy),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        SelectableText(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
      ]),
    );
  }
}
