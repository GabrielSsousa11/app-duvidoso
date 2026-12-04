// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'ORTHO LIFE';

  @override
  String get appTagline => 'Smart Orthodontic Care';

  @override
  String get navHome => 'Início';

  @override
  String get navTreatment => 'Tratamento';

  @override
  String get navEvolution => 'Evolução';

  @override
  String get navAchievements => 'Conquistas';

  @override
  String get navProfile => 'Perfil';

  @override
  String greetingMorning(String name) {
    return 'Bom dia, $name';
  }

  @override
  String greetingAfternoon(String name) {
    return 'Boa tarde, $name';
  }

  @override
  String greetingEvening(String name) {
    return 'Boa noite, $name';
  }

  @override
  String get unlockTitle => 'ORTHO LIFE está bloqueado';

  @override
  String get unlockAction => 'Desbloquear';

  @override
  String get unlockReason =>
      'Confirme sua identidade para acessar seus dados de tratamento';
}
