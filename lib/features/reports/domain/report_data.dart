import 'dart:typed_data';

import '../../../core/utils/time_utils.dart';
import '../../wear/domain/wear_calculator.dart';

enum ReportSection {
  identification('Identificação do paciente'),
  treatment('Tratamento e etapa atual'),
  adherence('Adesão geral (metas ativas)'),
  wear('Adesão aos dispositivos'),
  hygiene('Frequência de higiene'),
  replacements('Trocas de elásticos'),
  appointments('Consultas'),
  instructions('Orientações visualizadas'),
  discomfort('Histórico de desconforto'),
  incidents('Ocorrências'),
  photos('Fotografias selecionadas'),
  charts('Gráficos'),
  notes('Observações');

  const ReportSection(this.label);
  final String label;
}

class WearReport {
  const WearReport({required this.kind, required this.days, this.currentTarget});
  final WearKind kind;
  final List<DailyWear> days;
  final double? currentTarget;

  int get daysWithRecord => days.where((d) => d.worn > Duration.zero).length;
  int get daysWithoutRecord => days.length - daysWithRecord;
  int get daysGoalMet => days.where((d) => d.goalMet).length;
  /// Dias com registro e abaixo da meta (não inclui dias sem registro).
  int get daysBelowGoal => days.where((d) => d.worn > Duration.zero && d.targetHours != null && !d.goalMet).length;
  Duration get total => days.fold(Duration.zero, (a, b) => a + b.worn);
  double? get averageAdherence {
    final withTarget = days.where((d) => d.adherencePercent != null).toList();
    if (withTarget.isEmpty) return null;
    return withTarget.map((d) => d.adherencePercent!).reduce((a, b) => a + b) / withTarget.length;
  }
}

class ReportData {
  ReportData({
    required this.generatedAt,
    required this.from,
    required this.to,
    required this.sections,
    this.patientName,
    this.ageRange,
    this.orthodontist,
    this.clinic,
    this.devices = const [],
    this.currentStage,
    this.treatmentStart,
    this.wear = const [],
    this.hygieneCounts = const {},
    this.hygieneDaysComplete = 0,
    this.hygieneDaysScheduled = 0,
    this.elasticReplacements = 0,
    this.appointments = const [],
    this.instructionsTotal = 0,
    this.instructionsRead = 0,
    this.discomfort = const [],
    this.incidents = const [],
    this.photos = const [],
    this.notes,
    this.adherenceDays = const [],
    this.elasticChanges = const [],
    this.elasticDaily = const [],
    this.elasticPrescription,
    this.justifiedChanges = 0,
  });
  final DateTime generatedAt;
  final DateTime from;
  final DateTime to;
  final Set<ReportSection> sections;
  final String? patientName;
  final String? ageRange;
  final String? orthodontist;
  final String? clinic;
  final List<String> devices;
  final String? currentStage;
  final DateTime? treatmentStart;
  final List<WearReport> wear;
  final Map<String, int> hygieneCounts;
  final int hygieneDaysComplete;
  final int hygieneDaysScheduled;
  final int elasticReplacements;
  final List<(DateTime, String, String)> appointments; // data, tipo, status
  final int instructionsTotal;
  final int instructionsRead;
  final List<(DateTime, int, String)> discomfort; // data, intensidade, descrição
  final List<(DateTime, String, String)> incidents; // data, dispositivo, tipo
  final List<(String, DateTime, Uint8List)> photos; // ângulo, data, bytes
  final String? notes;

  /// (dia, adesão geral medida ou null, tinha metas).
  final List<(DateTime, double?, bool)> adherenceDays;
  final List<(DateTime, String)> elasticChanges; // horário, origem
  final List<(DateTime, int, int)> elasticDaily; // dia, registradas, programadas
  final String? elasticPrescription;
  final int justifiedChanges;

  double? get adherenceAverage {
    final v = adherenceDays.map((d) => d.$2).whereType<double>().toList();
    return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
  }

  int get adherenceGoalDays => adherenceDays.where((d) => (d.$2 ?? 0) >= 100).length;
  int get adherenceIncompleteDays => adherenceDays.where((d) => d.$2 != null && d.$2! < 100).length;
  int get adherenceNoDataDays => adherenceDays.where((d) => d.$3 && d.$2 == null).length;

  /// Médias semanais (semana ISO → média dos dias medidos).
  List<(String, double?)> get weeklyAdherence {
    final m = <String, List<double>>{};
    final order = <String>[];
    for (final d in adherenceDays) {
      final k = isoWeekKey(d.$1);
      if (!m.containsKey(k)) order.add(k);
      final list = m.putIfAbsent(k, () => []);
      if (d.$2 != null) list.add(d.$2!);
    }
    return [for (final k in order) (k, m[k]!.isEmpty ? null : m[k]!.reduce((a, b) => a + b) / m[k]!.length)];
  }

  /// Médias mensais (aaaa-mm).
  List<(String, double?)> get monthlyAdherence {
    final m = <String, List<double>>{};
    final order = <String>[];
    for (final d in adherenceDays) {
      final k = '${d.$1.year}-${d.$1.month.toString().padLeft(2, '0')}';
      if (!m.containsKey(k)) order.add(k);
      final list = m.putIfAbsent(k, () => []);
      if (d.$2 != null) list.add(d.$2!);
    }
    return [for (final k in order) (k, m[k]!.isEmpty ? null : m[k]!.reduce((a, b) => a + b) / m[k]!.length)];
  }
}
