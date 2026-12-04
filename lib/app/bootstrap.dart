import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../core/database/database_opener.dart';
import '../core/notifications/notification_service.dart';
import '../core/notifications/reminder_sync.dart';
import '../core/security/key_manager.dart';
import '../core/security/secure_file_store.dart';
import 'app.dart';
import 'notification_actions.dart';
import 'providers.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) => NotificationService());

final reminderSyncProvider = Provider<ReminderSync>((ref) {
  final s = ReminderSync(
    db: ref.watch(databaseProvider),
    service: ref.watch(notificationServiceProvider),
    routine: ref.watch(routineRepositoryProvider),
    wear: ref.watch(wearRepositoryProvider),
    appointments: ref.watch(appointmentRepositoryProvider),
    photos: ref.watch(photoRepositoryProvider),
    settings: ref.watch(settingsRepositoryProvider),
    now: ref.watch(clockProvider),
  );
  ref.onDispose(s.dispose);
  return s;
});

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');

  final keys = KeyManager(const PlatformSecretStore());
  final db = openEncryptedDatabase(await databaseFile(), await keys.databaseKeyHex());
  final support = await getApplicationSupportDirectory();
  final files = SecureFileStore(rootDir: Directory(p.join(support.path, 'secure')), keyProvider: keys.fileKey);

  final notifications = NotificationService();
  final container = ProviderContainer(overrides: [
    databaseProvider.overrideWithValue(db),
    keyManagerProvider.overrideWithValue(keys),
    secureFileStoreProvider.overrideWithValue(files),
    notificationServiceProvider.overrideWithValue(notifications),
  ]);

  final actions = NotificationActionHandler(container);
  await notifications.init(onResponse: actions.handle);
  final sync = container.read(reminderSyncProvider)..start();
  // Reavaliação de ontem/hoje e reagendamento (também cobre reinicialização
  // do aparelho e atualização do app).
  await container.read(routineEngineProvider).catchUp();
  await sync.resync();
  final launch = await notifications.launchResponse();
  if (launch != null) actions.pending = launch;

  runApp(UncontrolledProviderScope(container: container, child: OrthoLifeApp(actions: actions)));
}
