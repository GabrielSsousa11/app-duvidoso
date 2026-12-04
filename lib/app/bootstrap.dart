import 'dart:io';

import 'package:flutter/foundation.dart';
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

/// Executa uma etapa não essencial sem impedir a abertura do app.
/// Em caso de erro registra apenas o tipo (nunca dados do usuário).
Future<T?> _optional<T>(String step, Future<T> Function() run) async {
  try {
    return await run();
  } on Object catch (e) {
    if (kDebugMode) debugPrint('bootstrap: etapa "$step" falhou (${e.runtimeType})');
    return null;
  }
}

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await _start();
  } on Object catch (e) {
    if (kDebugMode) debugPrint('bootstrap: falha fatal (${e.runtimeType})');
    runApp(StartupErrorApp(errorType: e.runtimeType.toString(), onRetry: bootstrap));
  }
}

Future<void> _start() async {
  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');

  final keys = KeyManager(const PlatformSecretStore());
  final db = openEncryptedDatabase(await databaseFile(), await keys.databaseKeyHex());
  // Força a abertura agora para que erro de chave/biblioteca seja detectado aqui.
  await db.customSelect('SELECT 1').get();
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
  final notificationsReady = await _optional('notificações', () async {
    await notifications.init(onResponse: actions.handle);
    return true;
  });
  // Reavaliação de ontem/hoje (também cobre reinicialização e atualização).
  await _optional('catch-up', () => container.read(routineEngineProvider).catchUp());
  if (notificationsReady == true) {
    final sync = container.read(reminderSyncProvider)..start();
    await _optional('lembretes', sync.resync);
    final launch = await _optional('abertura por notificação', notifications.launchResponse);
    if (launch != null) actions.pending = launch;
  }

  runApp(UncontrolledProviderScope(container: container, child: OrthoLifeApp(actions: actions)));
}

/// Tela exibida quando o app não consegue abrir o banco de dados.
/// Último recurso quando o banco não abre (ex.: chave perdida): apaga banco,
/// arquivos e chaves locais para permitir um novo começo. Irreversível.
Future<void> resetLocalData() async {
  final file = await databaseFile();
  for (final suffix in ['', '-wal', '-shm', '-journal']) {
    final f = File('${file.path}$suffix');
    if (await f.exists()) await f.delete();
  }
  final support = await getApplicationSupportDirectory();
  final secure = Directory(p.join(support.path, 'secure'));
  if (await secure.exists()) await secure.delete(recursive: true);
  await KeyManager(const PlatformSecretStore()).destroyAll();
}

class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.errorType, required this.onRetry});
  final String errorType;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.error_outline, size: 64),
                const SizedBox(height: 16),
                const Text('Não foi possível iniciar o ORTHO LIFE',
                    textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                const Text('Seus dados não foram apagados. Tente novamente; se o problema continuar, '
                    'reinicie o aparelho ou entre em contato com o suporte informando o código abaixo.',
                    textAlign: TextAlign.center),
                const SizedBox(height: 12),
                SelectableText('Código: $errorType', textAlign: TextAlign.center),
                const SizedBox(height: 24),
                FilledButton(onPressed: onRetry, child: const Text('Tentar novamente')),
                const SizedBox(height: 8),
                Builder(
                  builder: (context) => TextButton(
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (c) => AlertDialog(
                          title: const Text('Apagar dados e recomeçar?'),
                          content: const Text(
                              'Use somente se "Tentar novamente" não resolver. Todos os dados deste aparelho serão apagados de forma irreversível.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
                            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Apagar tudo')),
                          ],
                        ),
                      );
                      if (ok == true) {
                        await resetLocalData();
                        await onRetry();
                      }
                    },
                    child: const Text('Apagar dados e recomeçar'),
                  ),
                ),
              ]),
            ),
          ),
        ),
      );
}
