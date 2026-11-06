import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._internal();
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  static const String _channelId = 'reminders';
  static const String _channelName = 'Reminders';
  static const String _channelDescription =
      'Scheduled reminders for feeds, naps, medicine, doctor visits, etc.';

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(android: androidInit, iOS: iosInit);

    await _plugin.initialize(settings);

    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (androidImpl != null) {
      await androidImpl.createNotificationChannel(
        const AndroidNotificationChannel(
          _channelId,
          _channelName,
          description: _channelDescription,
          importance: Importance.high,
        ),
      );
    }

    _initialized = true;
  }

  Future<bool> requestPermission() async {
    try {
      final androidImpl = _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (androidImpl != null) {
        final granted = await androidImpl.requestNotificationsPermission();
        return granted ?? true;
      }
      final iosImpl = _plugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      if (iosImpl != null) {
        final granted = await iosImpl.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        return granted ?? true;
      }
    } catch (e) {
      debugPrint('NotificationService.requestPermission failed: $e');
    }
    return true;
  }

  Future<void> scheduleReminder({
    required String id,
    required String title,
    required String? body,
    required DateTime when,
    String repeat = 'none',
  }) async {
    if (!_initialized) {
      await init();
    }

    final r = repeat.toLowerCase();
    final bool repeating =
        r == 'daily' || r == 'weekly' || r == 'monthly';

    tz.TZDateTime scheduled = tz.TZDateTime.from(when, tz.local);
    final now = tz.TZDateTime.now(tz.local);
    if (scheduled.isBefore(now)) {
      if (!repeating) {
        return;
      }
      while (scheduled.isBefore(now)) {
        switch (r) {
          case 'daily':
            scheduled = scheduled.add(const Duration(days: 1));
            break;
          case 'weekly':
            scheduled = scheduled.add(const Duration(days: 7));
            break;
          case 'monthly':
            scheduled = tz.TZDateTime(tz.local, scheduled.year,
                scheduled.month + 1, scheduled.day, scheduled.hour, scheduled.minute);
            break;
        }
      }
    }

    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDescription,
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    DateTimeComponents? match;
    switch (r) {
      case 'daily':
        match = DateTimeComponents.time;
        break;
      case 'weekly':
        match = DateTimeComponents.dayOfWeekAndTime;
        break;
      case 'monthly':
        match = DateTimeComponents.dayOfMonthAndTime;
        break;
    }

    try {
      await _plugin.zonedSchedule(
        _intIdFor(id),
        title,
        body,
        scheduled,
        details,
        androidScheduleMode: AndroidScheduleMode.inexact,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: match,
      );
    } catch (e) {
      debugPrint('NotificationService.scheduleReminder failed for $id: $e');
    }
  }

  Future<void> cancelAll() async {
    try {
      await _plugin.cancelAll();
    } catch (e) {
      debugPrint('NotificationService.cancelAll failed: $e');
    }
  }

  Future<void> cancelReminder(String id) async {
    try {
      await _plugin.cancel(_intIdFor(id));
    } catch (e) {
      debugPrint('NotificationService.cancelReminder failed for $id: $e');
    }
  }

  int _intIdFor(String id) => id.hashCode.abs();
}
