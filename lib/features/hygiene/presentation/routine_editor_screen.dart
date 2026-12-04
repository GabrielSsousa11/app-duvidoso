import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/domain/missions.dart';
import '../../dashboard/presentation/dashboard_widgets.dart';

const _weekdayLabels = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

class RoutineEditorScreen extends ConsumerWidget {
  const RoutineEditorScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(routineItemsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Minha rotina')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(context, ref, null),
        icon: const Icon(Icons.add),
        label: const Text('Adicionar'),
      ),
      body: AsyncView<List<RoutineItem>>(
        value: items,
        data: (list) => list.isEmpty
            ? const EmptyState(icon: Icons.tune_rounded, title: 'Rotina vazia', message: 'Adicione itens de higiene e cuidados para gerar missões.')
            : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
                const ClinicalNotice(
                    text: 'Itens marcados como orientação profissional devem seguir a prescrição. Itens pessoais podem ser ajustados livremente.'),
                const SizedBox(height: 12),
                for (final i in list)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Icon(missionIcon(Mission(
                          key: '', type: MissionType.routine, title: '', description: '', status: MissionStatus.pending, xp: 0,
                          origin: TaskOrigin.personal, routineKind: RoutineKind.byName(i.kind)))),
                      title: Text(i.title),
                      subtitle: Text([
                        if (i.minutesOfDay != null) formatMinutesOfDay(i.minutesOfDay!),
                        _daysLabel(i.daysMask),
                        TaskOrigin.byName(i.origin).label,
                      ].join(' · ')),
                      trailing: Switch(
                        value: i.enabled,
                        onChanged: (v) => ref.read(routineRepositoryProvider).updateItem(i.id, RoutineItemsCompanion(enabled: Value(v))),
                      ),
                      onTap: () => _edit(context, ref, i),
                    ),
                  ),
              ]),
      ),
    );
  }

  static String _daysLabel(int mask) {
    if (mask == everyDayMask) return 'Todos os dias';
    return [for (var i = 0; i < 7; i++) if (mask & (1 << i) != 0) _weekdayLabels[i]].join(' ');
  }

  static Future<void> _edit(BuildContext context, WidgetRef ref, RoutineItem? item) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: _RoutineItemForm(item: item),
      ),
    );
  }
}

class _RoutineItemForm extends ConsumerStatefulWidget {
  const _RoutineItemForm({this.item});
  final RoutineItem? item;
  @override
  ConsumerState<_RoutineItemForm> createState() => _RoutineItemFormState();
}

class _RoutineItemFormState extends ConsumerState<_RoutineItemForm> {
  late RoutineKind _kind = widget.item == null ? RoutineKind.brushing : RoutineKind.byName(widget.item!.kind);
  late final _title = TextEditingController(text: widget.item?.title ?? _kind.label);
  late int? _minutes = widget.item?.minutesOfDay ?? 8 * 60;
  late int _mask = widget.item?.daysMask ?? everyDayMask;
  late bool _remind = widget.item?.remind ?? true;
  late TaskOrigin _origin = widget.item == null ? TaskOrigin.personal : TaskOrigin.byName(widget.item!.origin);

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repo = ref.read(routineRepositoryProvider);
    final title = _title.text.trim();
    if (title.isEmpty || _mask == 0) {
      showSnack(context, 'Informe um título e ao menos um dia.');
      return;
    }
    if (widget.item == null) {
      await repo.addItem(kind: _kind, title: title, minutesOfDay: _minutes, daysMask: _mask, origin: _origin, remind: _remind);
    } else {
      await repo.updateItem(
          widget.item!.id,
          RoutineItemsCompanion(
            kind: Value(_kind.name),
            title: Value(title),
            minutesOfDay: Value(_minutes),
            daysMask: Value(_mask),
            remind: Value(_remind),
            origin: Value(_origin.name),
          ));
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), children: [
        Text(widget.item == null ? 'Novo item' : 'Editar item', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        DropdownButtonFormField<RoutineKind>(
          isExpanded: true,
          initialValue: _kind,
          decoration: const InputDecoration(labelText: 'Tipo'),
          items: [for (final k in RoutineKind.values) DropdownMenuItem(value: k, child: Text(k.label))],
          onChanged: (k) => setState(() {
            if (_title.text == _kind.label) _title.text = k!.label;
            _kind = k!;
          }),
        ),
        const SizedBox(height: 12),
        TextField(controller: _title, maxLength: 80, decoration: const InputDecoration(labelText: 'Título')),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Horário'),
          trailing: Text(_minutes == null ? 'Sem horário' : formatMinutesOfDay(_minutes!)),
          onTap: () async {
            final m = _minutes ?? 480;
            final tm = await showTimePicker(context: context, initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60));
            if (tm != null) setState(() => _minutes = tm.hour * 60 + tm.minute);
          },
        ),
        Wrap(spacing: 4, children: [
          for (var i = 0; i < 7; i++)
            FilterChip(
              label: Text(_weekdayLabels[i]),
              selected: _mask & (1 << i) != 0,
              onSelected: (v) => setState(() => _mask = v ? _mask | (1 << i) : _mask & ~(1 << i)),
            ),
        ]),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _remind,
          onChanged: (v) => setState(() => _remind = v),
          title: const Text('Lembrete local'),
        ),
        SegmentedButton<TaskOrigin>(
          segments: const [
            ButtonSegment(value: TaskOrigin.personal, label: Text('Pessoal')),
            ButtonSegment(value: TaskOrigin.prescription, label: Text('Orientação profissional')),
          ],
          selected: {_origin == TaskOrigin.professional ? TaskOrigin.prescription : _origin},
          onSelectionChanged: (s) => setState(() => _origin = s.first),
        ),
        const SizedBox(height: 16),
        Row(children: [
          if (widget.item != null)
            TextButton.icon(
              onPressed: () async {
                if (await confirmDialog(context, title: 'Excluir item?', message: 'O histórico de conclusões é mantido.', destructive: true)) {
                  await ref.read(routineRepositoryProvider).deleteItem(widget.item!.id);
                  if (context.mounted) Navigator.pop(context);
                }
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Excluir'),
            ),
          const Spacer(),
          FilledButton(onPressed: _save, child: const Text('Salvar')),
        ]),
      ]),
    );
  }
}
