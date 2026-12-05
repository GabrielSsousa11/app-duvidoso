import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart' show newId;
import '../../../core/settings/settings_repository.dart';
import '../domain/security_models.dart';
import '../domain/security_policy.dart';

/// Usuário local (app local-first; com conta online passa a ser o id da conta).
const localUserId = 'local';

/// Preferências de segurança e histórico de acesso (banco criptografado).
class SecurityPreferencesRepository {
  SecurityPreferencesRepository(this._db, this._now, {this.userId = localUserId});
  final AppDatabase _db;
  final DateTime Function() _now;
  final String userId;

  static SecurityPrefs fromRow(SecurityPreferenceRow? r) {
    if (r == null) return const SecurityPrefs();
    final secret = SecretKind.byName(r.fallbackMethod) ?? SecretKind.byName(r.authenticationMethod);
    return SecurityPrefs(
      appLockEnabled: r.appLockEnabled,
      secret: secret,
      biometricEnabled: r.biometricEnabled,
      autoLockSeconds: r.autoLockSeconds,
      protectRecentApps: r.protectRecentApps,
      protectSensitiveScreens: r.protectSensitiveScreens,
      hideNotificationContent: r.hideNotificationContent,
      allowDeviceRecovery: r.allowDeviceRecovery,
    );
  }

  SimpleSelectStatement<$SecurityPreferencesTable, SecurityPreferenceRow> get _q =>
      _db.select(_db.securityPreferences)..where((t) => t.userId.equals(userId));

  /// Garante a linha de preferências, migrando o bloqueio da versão anterior
  /// (`security.biometric_lock` = credencial do aparelho) sem perder a escolha.
  Future<SecurityPrefs> ensure() async {
    final row = await _q.getSingleOrNull();
    if (row != null) return fromRow(row);
    final s = SettingsRepository(_db);
    final legacyLock = (await s.get(SettingKeys.biometricLock)) == '1';
    final legacyMinutes = int.tryParse(await s.get(SettingKeys.autoLockMinutes) ?? '');
    final seconds = legacyMinutes == null ? 0 : legacyMinutes * 60;
    final prefs = SecurityPrefs(
      appLockEnabled: legacyLock,
      secret: legacyLock ? SecretKind.device : null,
      autoLockSeconds: autoLockOptions.containsKey(seconds) ? seconds : 0,
    );
    await save(prefs);
    return prefs;
  }

  Future<SecurityPrefs> get() async => fromRow(await _q.getSingleOrNull());

  Stream<SecurityPrefs> watch() => _q.watchSingleOrNull().map(fromRow);

  Future<void> save(SecurityPrefs p) {
    final now = _now().toUtc();
    return _db
        .into(_db.securityPreferences)
        .insert(
          SecurityPreferencesCompanion.insert(
            userId: userId,
            appLockEnabled: Value(p.appLockEnabled),
            authenticationMethod: Value(p.authenticationMethod),
            biometricEnabled: Value(p.biometricEnabled),
            fallbackMethod: Value(p.fallbackMethod ?? p.secret?.name),
            autoLockSeconds: Value(p.autoLockSeconds),
            protectRecentApps: Value(p.protectRecentApps),
            protectSensitiveScreens: Value(p.protectSensitiveScreens),
            hideNotificationContent: Value(p.hideNotificationContent),
            allowDeviceRecovery: Value(p.allowDeviceRecovery),
            createdAt: now,
            updatedAt: now,
          ),
          onConflict: DoUpdate(
            (old) => SecurityPreferencesCompanion(
              appLockEnabled: Value(p.appLockEnabled),
              authenticationMethod: Value(p.authenticationMethod),
              biometricEnabled: Value(p.biometricEnabled),
              fallbackMethod: Value(p.fallbackMethod ?? p.secret?.name),
              autoLockSeconds: Value(p.autoLockSeconds),
              protectRecentApps: Value(p.protectRecentApps),
              protectSensitiveScreens: Value(p.protectSensitiveScreens),
              hideNotificationContent: Value(p.hideNotificationContent),
              allowDeviceRecovery: Value(p.allowDeviceRecovery),
              updatedAt: Value(now),
            ),
          ),
        );
  }

  // ---------------- Histórico ----------------

  Future<void> logEvent(SecurityEventType type, {AuthMethodUsed? method, bool success = true}) async {
    final now = _now().toUtc();
    await _db
        .into(_db.securityEvents)
        .insert(
          SecurityEventsCompanion.insert(
            id: newId(),
            userId: userId,
            eventType: type.name,
            authenticationMethod: Value(method?.name),
            success: success,
            createdAt: now,
          ),
        );
    await prune();
  }

  /// Retenção: descarta eventos com mais de 90 dias e mantém no máximo 500.
  Future<void> prune() async {
    final cutoff = _now().toUtc().subtract(securityEventRetention);
    await (_db.delete(_db.securityEvents)..where((t) => t.createdAt.isSmallerThanValue(cutoff))).go();
    await _db.customStatement(
      'DELETE FROM security_events WHERE id NOT IN '
      '(SELECT id FROM security_events ORDER BY created_at DESC LIMIT $securityEventMaxRows)',
    );
  }

  Stream<List<SecurityEvent>> watchEvents() =>
      (_db.select(_db.securityEvents)
            ..where((t) => t.userId.equals(userId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<void> clearEvents() => (_db.delete(_db.securityEvents)..where((t) => t.userId.equals(userId))).go();
}
