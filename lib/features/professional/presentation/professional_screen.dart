import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/widgets.dart';

/// Portal profissional, modo responsável e mensagens dependem de backend
/// (Supabase) com credenciais do operador. Esta tela informa honestamente o
/// estado e oferece os caminhos que já funcionam localmente.
class ProfessionalScreen extends StatelessWidget {
  const ProfessionalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    Widget step(IconData i, String title, String body, {String? route, String? action}) => Card(
          child: ListTile(
            leading: Icon(i),
            title: Text(title),
            subtitle: Text(body),
            trailing: route == null ? null : TextButton(onPressed: () => context.push(route), child: Text(action!)),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Profissional e responsáveis')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ClinicalNotice(
          text: 'A conexão online com a clínica, o modo responsável e as mensagens ainda não estão ativos nesta versão. '
              'Nenhum dado seu sai do aparelho sem a sua autorização.',
        ),
        const SizedBox(height: 16),
        Text('Como usar com seu ortodontista hoje', style: t.titleMedium),
        const SizedBox(height: 8),
        step(Icons.edit_note, 'Registrar orientações na consulta',
            'Peça ao profissional para revisar as orientações que você cadastrou ou registre-as junto com ele.',
            route: '/instructions/new', action: 'Registrar'),
        step(Icons.schedule, 'Cadastrar tempo de uso prescrito',
            'Use apenas os valores informados pelo profissional. O app não sugere metas clínicas.',
            route: '/treatment', action: 'Abrir'),
        step(Icons.picture_as_pdf_outlined, 'Levar um relatório',
            'Gere um PDF de adesão e desconfortos para mostrar ou enviar ao profissional.',
            route: '/reports', action: 'Gerar'),
        const SizedBox(height: 16),
        Text('Em breve (requer servidor)', style: t.titleMedium),
        const SizedBox(height: 8),
        step(Icons.medical_services_outlined, 'Portal do profissional',
            'Vínculo por código, prescrições remotas e acompanhamento autorizado pelo paciente.'),
        step(Icons.family_restroom, 'Modo responsável',
            'Acompanhamento de menores com consentimento explícito e escopo limitado.'),
        step(Icons.chat_bubble_outline, 'Mensagens com a clínica',
            'Canal não emergencial. Em urgências, procure atendimento diretamente.'),
      ]),
    );
  }
}
