
import '../database/app_database.dart';

/// Preferências do app em chave‑valor (dentro do banco criptografado).
class SettingsRepository {
  SettingsRepository(this._db);
  final AppDatabase _db;

  Stream<Map<String, String>> watchAll() =>
      _db.select(_db.appSettings).watch().map((rows) => {for (final r in rows) r.key: r.value});

  Future<Map<String, String>> getAll() async =>
      {for (final r in await _db.select(_db.appSettings).get()) r.key: r.value};

  Future<String?> get(String key) async =>
      (await (_db.select(_db.appSettings)..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> set(String key, String value) =>
      _db.into(_db.appSettings).insertOnConflictUpdate(AppSettingsCompanion.insert(key: key, value: value));

  Future<void> setBool(String key, bool v) => set(key, v ? '1' : '0');
  Future<void> remove(String key) => (_db.delete(_db.appSettings)..where((t) => t.key.equals(key))).go();
}

/// Chaves de preferências.
abstract final class SettingKeys {
  static const themeMode = 'ui.theme_mode'; // system | light | dark
  static const themeSeed = 'ui.theme_seed'; // turquoise | emerald | purple | blue | gold
  static const reduceMotion = 'ui.reduce_motion';
  static const haptics = 'ui.haptics';
  static const mascotEnabled = 'ui.mascot_enabled';
  static const mascotOutfit = 'mascot.outfit';
  static const mascotAccessory = 'mascot.accessory';
  static const mascotScene = 'mascot.scene';
  static const biometricLock = 'security.biometric_lock';
  static const autoLockMinutes = 'security.auto_lock_minutes';
  static const notifEnabled = 'notif.enabled';
  static const notifQuietStart = 'notif.quiet_start'; // minutos do dia
  static const notifQuietEnd = 'notif.quiet_end';
  static const notifLockScreenDetails = 'notif.lock_screen_details';
  static const notifCategoryPrefix = 'notif.cat.'; // + categoria
  static const photoReminderDays = 'notif.photo_every_days';
  static const lastTimezone = 'notif.last_timezone';
  static const dismissedSuggestionPrefix = 'suggestion.dismissed.';
  static const onboardingDone = 'onboarding.done';
}

extension SettingsMapX on Map<String, String> {
  bool flag(String key, {bool fallback = false}) {
    final v = this[key];
    return v == null ? fallback : v == '1';
  }

  int integer(String key, int fallback) => int.tryParse(this[key] ?? '') ?? fallback;
}
