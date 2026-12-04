// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ORTHO LIFE';

  @override
  String get appTagline => 'Smart Orthodontic Care';

  @override
  String get navHome => 'Home';

  @override
  String get navTreatment => 'Treatment';

  @override
  String get navEvolution => 'Progress';

  @override
  String get navAchievements => 'Achievements';

  @override
  String get navProfile => 'Profile';

  @override
  String greetingMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String greetingAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String greetingEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get unlockTitle => 'ORTHO LIFE is locked';

  @override
  String get unlockAction => 'Unlock';

  @override
  String get unlockReason =>
      'Confirm your identity to access your treatment data';
}
