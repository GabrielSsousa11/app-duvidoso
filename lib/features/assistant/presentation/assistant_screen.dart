import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../domain/assistant_engine.dart';
import '../domain/knowledge_base.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});
  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _Msg {
  _Msg(this.text, {this.user = false, this.reply});
  final String text;
  final bool user;
  final AssistantReply? reply;
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _msgs = [
    _Msg('Olá! Sou o Ortho Assistant, um guia educativo que funciona sem internet. '
        'Posso ajudar com dúvidas gerais sobre rotina e cuidados. Para questões do seu caso, fale com seu ortodontista.'),
  ];
  String? _category;

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send(String text) {
    if (text.trim().isEmpty) return;
    final r = ask(text);
    setState(() {
      _msgs.add(_Msg(text, user: true));
      _msgs.add(_Msg(r.text, reply: r));
    });
    _ctrl.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final faq = knowledgeBase.where((e) => _category == null || e.category == _category).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Ortho Assistant')),
      body: Column(children: [
        Expanded(
          child: ListView(controller: _scroll, padding: const EdgeInsets.all(16), children: [
            for (final m in _msgs)
              Align(
                alignment: m.user ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 320),
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: m.user
                        ? t.colorScheme.primary
                        : (m.reply?.kind == AssistantKind.urgent ? OrthoColors.danger.withValues(alpha: .15) : t.colorScheme.surfaceContainerHighest),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(m.text, style: TextStyle(color: m.user ? t.colorScheme.onPrimary : null)),
                    if (m.reply?.entry != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('Tema: ${kbCategories[m.reply!.entry!.category]}', style: t.textTheme.labelSmall),
                      ),
                    for (final r in m.reply?.related ?? const <KbEntry>[])
                      TextButton(onPressed: () => _send(r.question), child: Text(r.question)),
                  ]),
                ),
              ),
            const SizedBox(height: 8),
            Text('Perguntas frequentes', style: t.textTheme.titleSmall),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              ChoiceChip(label: const Text('Todas'), selected: _category == null, onSelected: (_) => setState(() => _category = null)),
              for (final e in kbCategories.entries)
                ChoiceChip(label: Text(e.value), selected: _category == e.key, onSelected: (_) => setState(() => _category = e.key)),
            ]),
            const SizedBox(height: 6),
            for (final e in faq) ListTile(dense: true, contentPadding: EdgeInsets.zero, title: Text(e.question), trailing: const Icon(Icons.chevron_right), onTap: () => _send(e.question)),
            const SizedBox(height: 8),
            ClinicalNotice(
                text: 'Conteúdo educativo geral (versão $knowledgeBaseVersion${knowledgeBaseReviewed ? '' : ', em revisão profissional'}). '
                    'Não diagnostica, não prescreve e não altera tratamentos.'),
          ]),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _send,
                  maxLength: 300,
                  decoration: const InputDecoration(hintText: 'Digite sua dúvida', counterText: ''),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(tooltip: 'Enviar', onPressed: () => _send(_ctrl.text), icon: const Icon(Icons.send)),
            ]),
          ),
        ),
      ]),
    );
  }
}
