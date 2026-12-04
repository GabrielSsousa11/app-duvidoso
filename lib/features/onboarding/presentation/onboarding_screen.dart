import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/bootstrap.dart';
import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/domain/missions.dart';
import '../../mascot/domain/mascot_catalog.dart';
import '../../mascot/presentation/mascot_painter.dart';
import '../../privacy/data/legal_texts.dart';
import '../../treatment/domain/device_type.dart';
import '../../wear/domain/wear_calculator.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _HygienePreset {
  _HygienePreset(this.kind, this.title, this.minutes, this.enabled);
  final RoutineKind kind;
  final String title;
  int minutes;
  bool enabled;
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _page = PageController();
  int _step = 0;
  static const _steps = 8;
  bool _saving = false;

  // Consentimentos
  bool _acceptTerms = false;
  bool _acceptHealthData = false;
  bool _guardianConsent = false;

  // Perfil
  final _name = TextEditingController();
  String _ageRange = 'adult';
  DateTime? _treatmentStart;
  final Set<DeviceType> _devices = {};
  final _orthodontist = TextEditingController();
  final _clinic = TextEditingController();
  DateTime? _nextAppointment;
  int _wake = 7 * 60;
  int _sleep = 23 * 60;

  List<_HygienePreset> _hygiene = [];
  final Map<WearKind, TextEditingController> _hours = {};
  final _elasticChange = TextEditingController();
  bool _notifications = true;

  @override
  void dispose() {
    _page.dispose();
    _name.dispose();
    _orthodontist.dispose();
    _clinic.dispose();
    _elasticChange.dispose();
    for (final c in _hours.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _buildHygienePresets() {
    final removable = hasRemovableDevice(_devices);
    final nightDevice = _devices.contains(DeviceType.removable) || _devices.contains(DeviceType.removableRetainer);
    final old = {for (final h in _hygiene) h.title: h};
    _HygienePreset p(RoutineKind k, String title, int min, bool on) {
      final o = old[title];
      return o ?? _HygienePreset(k, title, min.clamp(0, 1439), on);
    }

    _hygiene = [
      p(RoutineKind.brushing, 'Escovação da manhã', _wake + 15, true),
      p(RoutineKind.brushing, 'Escovação após o almoço', 13 * 60, false),
      p(RoutineKind.brushing, 'Escovação noturna', _sleep - 30, true),
      p(RoutineKind.floss, 'Fio dental', _sleep - 25, true),
      if (removable) p(RoutineKind.deviceCleaning, 'Higienização do aparelho', _sleep - 20, true),
      if (nightDevice) p(RoutineKind.bedtime, 'Rotina noturna: colocar o aparelho', _sleep - 10, true),
    ];
  }

  bool get _canContinue => switch (_step) {
        0 => _acceptTerms && _acceptHealthData,
        1 => _name.text.trim().isNotEmpty && (_ageRange == 'adult' || _guardianConsent),
        2 => _devices.isNotEmpty,
        _ => true,
      };

  void _next() {
    if (_step == 4 || _step == 1 || _step == 2) _buildHygienePresets();
    if (_step < _steps - 1) {
      setState(() => _step++);
      _page.animateToPage(_step, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    } else {
      _finish();
    }
  }

  void _back() {
    if (_step == 0) return;
    setState(() => _step--);
    _page.animateToPage(_step, duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
  }

  Future<void> _finish() async {
    setState(() => _saving = true);
    final db = ref.read(databaseProvider);
    final now = ref.read(clockProvider)();
    try {
      // Tudo ou nada: falha no meio não deixa registros duplicados ao tentar de novo.
      await db.transaction(() async {
        await ref.read(profileRepositoryProvider).saveProfile(PatientProfilesCompanion(
              displayName: Value(_name.text.trim()),
              ageRange: Value(_ageRange),
              treatmentStart: Value(_treatmentStart?.toUtc()),
              orthodontistName: Value(_orthodontist.text.trim().isEmpty ? null : _orthodontist.text.trim()),
              clinicName: Value(_clinic.text.trim().isEmpty ? null : _clinic.text.trim()),
              wakeMinutes: Value(_wake),
              sleepMinutes: Value(_sleep),
              guardianConsent: Value(_guardianConsent),
            ));
        await ref.read(profileRepositoryProvider).setDevices(_devices, startDate: _treatmentStart);
        final routine = ref.read(routineRepositoryProvider);
        var order = 0;
        for (final h in _hygiene.where((h) => h.enabled)) {
          final id = await routine.addItem(kind: h.kind, title: h.title, minutesOfDay: h.minutes);
          await routine.updateItem(id, RoutineItemsCompanion(sortOrder: Value(order++)));
        }
        final wear = ref.read(wearRepositoryProvider);
        for (final e in _hours.entries) {
          final hrs = double.tryParse(e.value.text.replaceAll(',', '.'));
          final change = e.key == WearKind.elastics ? double.tryParse(_elasticChange.text.replaceAll(',', '.')) : null;
          if (hrs == null && change == null) continue;
          await wear.savePrescription(kind: e.key, hoursPerDay: hrs, changeEveryHours: change, startDate: now);
          if (e.key == WearKind.elastics && change != null) {
            await routine.addItem(kind: RoutineKind.elasticChange, title: 'Troca dos elásticos', origin: TaskOrigin.prescription, remind: false);
          }
        }
        if (_nextAppointment != null) {
          await ref.read(appointmentRepositoryProvider).save(
                type: 'maintenance',
                startAt: _nextAppointment!,
                professional: _orthodontist.text.trim().isEmpty ? null : _orthodontist.text.trim(),
                clinic: _clinic.text.trim().isEmpty ? null : _clinic.text.trim(),
              );
        }
        final journey = ref.read(journeyRepositoryProvider);
        await journey.seedTemplateIfEmpty();
        for (final c in [
          ('terms', LegalTexts.version, _acceptTerms),
          ('privacy_policy', LegalTexts.version, _acceptTerms),
          ('health_data', LegalTexts.version, _acceptHealthData),
          if (_ageRange != 'adult') ('guardian_consent', LegalTexts.version, _guardianConsent),
        ]) {
          await db.into(db.consentRecords).insert(ConsentRecordsCompanion.insert(
              id: newId(), consentType: c.$1, documentVersion: c.$2, granted: c.$3, at: now.toUtc()));
        }
        final settings = ref.read(settingsRepositoryProvider);
        await settings.setBool(SettingKeys.notifEnabled, _notifications);
        await ref.read(gamificationRepositoryProvider).unlockItems(
            mascotCatalog.where((i) => i.minLevel <= 1 && i.achievementId == null).map((i) => i.id));
        // Por último e na mesma transação: só marca como concluído se tudo foi gravado.
        await settings.setBool(SettingKeys.onboardingDone, true);
      });
      if (_notifications) {
        // Melhor esforço: a permissão pode ser concedida depois em Configurações.
        try {
          await ref.read(notificationServiceProvider).requestPermission();
        } on Object {
          // ignorado
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showSnack(context, 'Não foi possível salvar: verifique os dados informados.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(children: [
              if (_step > 0) IconButton(onPressed: _back, icon: const Icon(Icons.arrow_back), tooltip: 'Voltar'),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: (_step + 1) / _steps, minHeight: 8),
                ),
              ),
              const SizedBox(width: 12),
              Text('${_step + 1}/$_steps', style: t.textTheme.labelLarge),
            ]),
          ),
          Expanded(
            child: PageView(
              controller: _page,
              physics: const NeverScrollableScrollPhysics(),
              children: [_welcome(), _identity(), _treatment(), _care(), _schedule(), _routine(), _prescriptions(), _notificationsStep()],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Row(children: [
              if (_step >= 3 && _step < _steps - 1)
                TextButton(onPressed: _next, child: const Text('Pular')),
              const Spacer(),
              FilledButton(
                onPressed: _canContinue && !_saving ? _next : null,
                child: _saving
                    ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(_step == _steps - 1 ? 'Começar' : 'Continuar'),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _pageScaffold({required String title, String? subtitle, required List<Widget> children}) {
    final t = Theme.of(context);
    return ListView(padding: const EdgeInsets.all(24), children: [
      Text(title, style: t.textTheme.headlineSmall),
      if (subtitle != null) ...[
        const SizedBox(height: 6),
        Text(subtitle, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
      ],
      const SizedBox(height: 20),
      ...children,
    ]);
  }

  Widget _welcome() {
    final t = Theme.of(context);
    return ListView(padding: const EdgeInsets.all(24), children: [
      const Center(child: OrthoMascot(size: 150, mood: MascotMood.cheering, scene: 'scene_meadow')),
      const SizedBox(height: 20),
      Text('Bem-vindo ao ORTHO LIFE', style: t.textTheme.headlineMedium, textAlign: TextAlign.center),
      const SizedBox(height: 8),
      Text('Organize sua rotina ortodôntica, acompanhe sua evolução e mantenha o cuidado em dia.',
          textAlign: TextAlign.center, style: t.textTheme.bodyLarge),
      const SizedBox(height: 20),
      const ClinicalNotice(),
      const SizedBox(height: 12),
      CheckboxListTile(
        value: _acceptTerms,
        onChanged: (v) => setState(() => _acceptTerms = v ?? false),
        title: const Text('Li e aceito os Termos de Uso e a Política de Privacidade'),
        subtitle: Wrap(children: [
          TextButton(onPressed: () => _showLegal('terms'), child: const Text('Termos')),
          TextButton(onPressed: () => _showLegal('privacy'), child: const Text('Privacidade')),
        ]),
        controlAffinity: ListTileControlAffinity.leading,
      ),
      CheckboxListTile(
        value: _acceptHealthData,
        onChanged: (v) => setState(() => _acceptHealthData = v ?? false),
        title: const Text('Autorizo o tratamento dos meus dados de saúde bucal para as finalidades descritas'),
        subtitle: const Text('Os dados ficam criptografados neste aparelho. Nada é enviado sem sua autorização.'),
        controlAffinity: ListTileControlAffinity.leading,
      ),
    ]);
  }

  void _showLegal(String doc) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: .85,
          builder: (_, c) => ListView(controller: c, padding: const EdgeInsets.all(20), children: [
            Text(doc == 'terms' ? LegalTexts.terms : LegalTexts.privacyPolicy),
          ]),
        ),
      );

  Widget _identity() => _pageScaffold(
        title: 'Como podemos te chamar?',
        subtitle: 'Pode ser seu nome ou um apelido.',
        children: [
          TextField(
            controller: _name,
            maxLength: 60,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nome ou apelido'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          Text('Faixa etária', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'child', label: Text('Até 12')),
              ButtonSegment(value: 'teen', label: Text('13 a 17')),
              ButtonSegment(value: 'adult', label: Text('18+')),
            ],
            selected: {_ageRange},
            onSelectionChanged: (s) => setState(() => _ageRange = s.first),
          ),
          if (_ageRange != 'adult') ...[
            const SizedBox(height: 16),
            CheckboxListTile(
              value: _guardianConsent,
              onChanged: (v) => setState(() => _guardianConsent = v ?? false),
              title: const Text('Sou pai, mãe ou responsável legal e autorizo o uso do app e o tratamento dos dados'),
              subtitle: const Text('Exigido para menores de idade (LGPD, art. 14).'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ],
      );

  Widget _treatment() => _pageScaffold(
        title: 'Seu tratamento',
        subtitle: 'Selecione um ou mais dispositivos que você usa. O app mostra apenas os módulos relevantes.',
        children: [
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final d in DeviceType.values)
              FilterChip(
                label: Text(d.label),
                selected: _devices.contains(d),
                onSelected: (v) => setState(() => v ? _devices.add(d) : _devices.remove(d)),
              ),
          ]),
          const SizedBox(height: 20),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_rounded),
            title: const Text('Data de início do tratamento'),
            subtitle: Text(_treatmentStart == null ? 'Opcional' : DateFormat('dd/MM/yyyy').format(_treatmentStart!)),
            onTap: () async {
              final now = DateTime.now();
              final d = await showDatePicker(
                  context: context, firstDate: DateTime(now.year - 15), lastDate: now, initialDate: _treatmentStart ?? now);
              if (d != null) setState(() => _treatmentStart = d);
            },
          ),
        ],
      );

  Widget _care() => _pageScaffold(
        title: 'Seu ortodontista',
        subtitle: 'Opcional. Ajuda a organizar consultas e relatórios.',
        children: [
          TextField(controller: _orthodontist, decoration: const InputDecoration(labelText: 'Nome do ortodontista')),
          const SizedBox(height: 12),
          TextField(controller: _clinic, decoration: const InputDecoration(labelText: 'Clínica')),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_month_rounded),
            title: const Text('Próxima consulta'),
            subtitle: Text(_nextAppointment == null
                ? 'Opcional — registro pessoal, não confirmado pela clínica'
                : DateFormat("dd/MM/yyyy 'às' HH:mm").format(_nextAppointment!)),
            onTap: () async {
              final now = DateTime.now();
              final d = await showDatePicker(context: context, firstDate: now, lastDate: DateTime(now.year + 2), initialDate: now);
              if (d == null || !mounted) return;
              final tm = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 14, minute: 0));
              if (tm == null) return;
              setState(() => _nextAppointment = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
            },
          ),
        ],
      );

  Widget _timeTile(String label, int minutes, ValueChanged<int> onChanged, {IconData icon = Icons.schedule}) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon),
        title: Text(label),
        trailing: Text(formatMinutesOfDay(minutes), style: Theme.of(context).textTheme.titleMedium),
        onTap: () async {
          final tm = await showTimePicker(context: context, initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60));
          if (tm != null) onChanged(tm.hour * 60 + tm.minute);
        },
      );

  Widget _schedule() => _pageScaffold(
        title: 'Sua rotina diária',
        subtitle: 'Usamos esses horários para sugerir lembretes. Você pode alterar depois.',
        children: [
          _timeTile('Costumo acordar às', _wake, (v) => setState(() => _wake = v), icon: Icons.wb_sunny_rounded),
          _timeTile('Costumo dormir às', _sleep, (v) => setState(() => _sleep = v), icon: Icons.bedtime_rounded),
        ],
      );

  Widget _routine() => _pageScaffold(
        title: 'Rotina de higiene',
        subtitle: 'Ative os itens que fazem parte da sua rotina. Escovação após refeições só se orientada.',
        children: [
          for (final h in _hygiene)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: SwitchListTile(
                value: h.enabled,
                onChanged: (v) => setState(() => h.enabled = v),
                title: Text(h.title),
                subtitle: InkWell(
                  onTap: () async {
                    final tm = await showTimePicker(context: context, initialTime: TimeOfDay(hour: h.minutes ~/ 60, minute: h.minutes % 60));
                    if (tm != null) setState(() => h.minutes = tm.hour * 60 + tm.minute);
                  },
                  child: Text('Lembrete às ${formatMinutesOfDay(h.minutes)} · alterar'),
                ),
              ),
            ),
        ],
      );

  Widget _prescriptions() {
    final kinds = relevantWearKinds(_devices);
    for (final k in kinds) {
      _hours.putIfAbsent(k, TextEditingController.new);
    }
    return _pageScaffold(
      title: 'Orientações prescritas',
      subtitle: 'Preencha somente o que seu ortodontista orientou. Sem orientação, o app mostra apenas o tempo registrado.',
      children: [
        if (kinds.isEmpty) const Text('Nenhum dispositivo com tempo de uso cronometrado foi selecionado.'),
        for (final k in kinds) ...[
          TextField(
            controller: _hours[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: '${k.label}: horas por dia prescritas', suffixText: 'h'),
          ),
          if (k == WearKind.elastics) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _elasticChange,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Trocar os elásticos a cada', suffixText: 'h'),
            ),
          ],
          const SizedBox(height: 12),
        ],
        const ClinicalNotice(text: 'O app não recomenda nem altera prescrições. Em caso de dúvida, consulte seu ortodontista.'),
      ],
    );
  }

  Widget _notificationsStep() => _pageScaffold(
        title: 'Lembretes',
        subtitle: 'Receba lembretes locais da sua rotina — funcionam mesmo sem internet.',
        children: [
          SwitchListTile(
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
            title: const Text('Ativar lembretes'),
            subtitle: const Text('Por padrão, nenhum detalhe aparece na tela de bloqueio.'),
          ),
          const SizedBox(height: 8),
          const ClinicalNotice(
              text: 'O Android pode atrasar notificações em modo de economia de bateria. '
                  'Você pode ajustar categorias e horário silencioso em Configurações.'),
        ],
      );
}
