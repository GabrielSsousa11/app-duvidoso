import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'reminder_planner.dart';
import '../security/auth_guard.dart';

const _channelId = 'ortholife_reminders';
const _channelName = 'Lembretes da rotina';
const snoozeMinutes = 15;

/// Conteúdo carregado no payload para permitir adiamento em segundo plano.
class NotificationPayload {
  const NotificationPayload(this.target, this.title, this.body);
  final String? target;
  final String title;
  final String body;
  String encode() => jsonEncode({'p': target, 't': title, 'b': body});
  static NotificationPayload? decode(String? s) {
    if (s == null) return null;
    try {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return NotificationPayload(m['p'] as String?, m['t'] as String? ?? '', m['b'] as String? ?? '');
    } catch (_) {
      return null;
    }
  }
}

NotificationDetails _details({required bool lockScreenDetails, List<String> actions = const []}) {
  return NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: 'Lembretes de higiene, uso de dispositivos e consultas.',
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      // Por padrão nenhuma informação aparece na tela de bloqueio.
      visibility: lockScreenDetails ? NotificationVisibility.public : NotificationVisibility.private,
      actions: [
        if (actions.contains('done'))
          const AndroidNotificationAction('done', 'Concluir', showsUserInterface: true),
        if (actions.contains('start_wear'))
          const AndroidNotificationAction('start_wear', 'Coloquei o aparelho', showsUserInterface: true),
        if (actions.contains('snooze')) const AndroidNotificationAction('snooze', 'Adiar $snoozeMinutes min'),
      ],
    ),
    iOS: const DarwinNotificationDetails(),
  );
}

/// Handler de ações em segundo plano (isolate separado): trata o adiamento
/// sem abrir o app.
@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse response) async {
  if (response.actionId != 'snooze') return;
  final p = NotificationPayload.decode(response.payload);
  if (p == null) return;
  final service = NotificationService();
  await service.init();
  await service.snooze(p);
}

class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin}) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();
  final FlutterLocalNotificationsPlugin _plugin;
  String? _timezone;
  String? get timezone => _timezone;

  Future<void> init({void Function(NotificationResponse r)? onResponse}) async {
    tzdata.initializeTimeZones();
    await refreshTimezone();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_ortho'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: onResponse,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  /// Atualiza o fuso local. Retorna `true` se mudou (exige reagendamento).
  Future<bool> refreshTimezone() async {
    String name;
    try {
      name = (await FlutterTimezone.getLocalTimezone()).identifier;
    } catch (_) {
      name = 'America/Sao_Paulo';
    }
    try {
      tz.setLocalLocation(tz.getLocation(name));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
    }
    final changed = _timezone != null && _timezone != name;
    _timezone = name;
    return changed;
  }

  Future<NotificationResponse?> launchResponse() async {
    final d = await _plugin.getNotificationAppLaunchDetails();
    return (d?.didNotificationLaunchApp ?? false) ? d!.notificationResponse : null;
  }

  Future<bool> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) return await AuthGuard.external<bool?>(android.requestNotificationsPermission) ?? false;
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    return await AuthGuard.external<bool?>(() async => await ios?.requestPermissions(alert: true, badge: true, sound: true)) ?? false;
  }

  Future<bool> permissionGranted() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await android?.areNotificationsEnabled() ?? true;
  }

  /// Substitui todos os lembretes pendentes pelo plano atual (idempotente).
  /// Usa agendamento inexato: dispensa a permissão de alarme exato, mas o
  /// Android pode atrasar a entrega em modo de economia de energia.
  Future<int> applyPlan(List<PlannedReminder> plan, {required bool lockScreenDetails}) async {
    await _plugin.cancelAllPendingNotifications();
    var count = 0;
    for (final r in plan) {
      final details = _details(lockScreenDetails: lockScreenDetails, actions: r.actions);
      final payload = NotificationPayload(r.payload, r.title, r.body).encode();
      try {
        if (r.daily) {
          final everyDay = r.daysMask == 0x7F;
          for (var wd = 1; wd <= 7; wd++) {
            if (!everyDay && (r.daysMask & (1 << (wd - 1))) == 0) continue;
            await _plugin.zonedSchedule(
              id: everyDay ? r.id : stableId('${r.key}:$wd'),
              scheduledDate: _nextInstance(r.minutesOfDay!, everyDay ? null : wd),
              notificationDetails: details,
              androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
              title: r.title,
              body: r.body,
              payload: payload,
              matchDateTimeComponents: everyDay ? DateTimeComponents.time : DateTimeComponents.dayOfWeekAndTime,
            );
            count++;
            if (everyDay) break;
          }
        } else if (r.at != null) {
          await _plugin.zonedSchedule(
            id: r.id,
            scheduledDate: tz.TZDateTime.from(r.at!, tz.local),
            notificationDetails: details,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            title: r.title,
            body: r.body,
            payload: payload,
          );
          count++;
        }
      } catch (e) {
        // Nunca registrar conteúdo do lembrete em log.
        debugPrint('Falha ao agendar lembrete (${r.category.name}).');
      }
    }
    return count;
  }

  Future<void> snooze(NotificationPayload p) async {
    await _plugin.zonedSchedule(
      id: stableId('snooze:${p.target}'),
      scheduledDate: tz.TZDateTime.now(tz.local).add(const Duration(minutes: snoozeMinutes)),
      notificationDetails: _details(lockScreenDetails: false, actions: const ['done', 'snooze']),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      title: p.title,
      body: p.body,
      payload: p.encode(),
    );
  }

  Future<void> showNow({required String key, required String title, required String body, String? target, bool lockScreenDetails = false}) =>
      _plugin.show(
        id: stableId(key),
        title: title,
        body: body,
        notificationDetails: _details(lockScreenDetails: lockScreenDetails),
        payload: NotificationPayload(target, title, body).encode(),
      );

  Future<void> cancelAll() => _plugin.cancelAll();

  tz.TZDateTime _nextInstance(int minutes, int? weekday) {
    final now = tz.TZDateTime.now(tz.local);
    var d = tz.TZDateTime(tz.local, now.year, now.month, now.day, minutes ~/ 60, minutes % 60);
    while (!d.isAfter(now) || (weekday != null && d.weekday != weekday)) {
      d = tz.TZDateTime(tz.local, d.year, d.month, d.day + 1, d.hour, d.minute);
    }
    return d;
  }
}
