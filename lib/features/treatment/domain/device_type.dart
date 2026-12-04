import '../../wear/domain/wear_calculator.dart';

/// Tipos de tratamento/dispositivo e os módulos que cada um habilita.
enum DeviceType {
  fixedMetal('Aparelho fixo metálico', fixed: true),
  fixedEsthetic('Aparelho fixo estético', fixed: true),
  selfLigating('Aparelho autoligado', fixed: true),
  aligners('Alinhadores transparentes', wear: WearKind.aligner),
  removable('Aparelho móvel', wear: WearKind.removable),
  fixedRetainer('Contenção fixa'),
  removableRetainer('Contenção removível', wear: WearKind.retainer),
  expander('Expansor ortodôntico'),
  other('Outros');

  const DeviceType(this.label, {this.fixed = false, this.wear});
  final String label;
  final bool fixed;
  final WearKind? wear;

  static DeviceType byName(String n) =>
      DeviceType.values.firstWhere((e) => e.name == n, orElse: () => DeviceType.other);
}

/// Módulos de uso cronometrado relevantes para os dispositivos cadastrados.
/// Elásticos aparecem para aparelhos fixos e alinhadores (podem ser
/// prescritos em ambos) ou quando já existe prescrição de elásticos.
Set<WearKind> relevantWearKinds(Iterable<DeviceType> devices, {Set<WearKind> withPrescription = const {}}) {
  final out = <WearKind>{...withPrescription};
  for (final d in devices) {
    if (d.wear != null) out.add(d.wear!);
    if (d.fixed || d == DeviceType.aligners) out.add(WearKind.elastics);
  }
  return out;
}

/// Itens de higienização de dispositivo fazem sentido para removíveis.
bool hasRemovableDevice(Iterable<DeviceType> devices) => devices.any((d) =>
    d == DeviceType.aligners || d == DeviceType.removable || d == DeviceType.removableRetainer);
