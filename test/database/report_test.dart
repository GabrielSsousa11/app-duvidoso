import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/reports/data/report_pdf.dart';
import 'package:ortho_life/features/reports/data/report_service.dart';
import 'package:ortho_life/features/reports/domain/report_data.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

import '../helpers/harness.dart';

void main() {
  test('relatório diferencia sem registro de abaixo da meta e gera PDF', () async {
    final h = await Harness.create(DateTime(2026, 6, 10, 20));
    await h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: 10, startDate: DateTime(2026, 6, 1));
    await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, 8, 8), DateTime(2026, 6, 8, 19)); // meta cumprida
    await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, 9, 8), DateTime(2026, 6, 9, 12)); // abaixo
    await h.discomfort.add(at: DateTime(2026, 6, 9, 10), intensity: 4, regions: {'upper_front'}, symptoms: {'sensitivity'});
    final service = ReportService(
      profile: h.profile, routine: h.routine, wear: h.wear, appointments: h.appointments, instructions: h.instructions,
      discomfort: h.discomfort, photos: h.photos, journey: h.journey, gamification: h.gamification, now: h.clock.call,
    );
    final data = await service.build(from: DateTime(2026, 6, 7), to: DateTime(2026, 6, 10), sections: ReportSection.values.toSet(), notes: 'Ação → teste • ok');
    final w = data.wear.single;
    expect(w.daysGoalMet, 1);
    expect(w.daysBelowGoal, 1);
    expect(w.daysWithoutRecord, 2);
    expect(data.discomfort.single.$2, 4);
    // Adesão geral: dias sem registro sinalizados e fora da média.
    expect(data.adherenceDays, hasLength(4));
    expect(data.adherenceAverage, closeTo((100 + 40) / 2, .01));
    expect(data.adherenceNoDataDays, 2);
    expect(data.weeklyAdherence, isNotEmpty);
    final pdf = await buildReportPdf(data);
    expect(String.fromCharCodes(pdf.sublist(0, 4)), '%PDF');
    expect(pdf.length, greaterThan(2000));
    await h.dispose();
  });
}
