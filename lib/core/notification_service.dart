import 'dart:math';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'rooster_tips.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (_) {},
    );

    _initialized = true;
  }

  Future<void> scheduleDailyReminder() async {
    await _cancelAll();

    final now = DateTime.now();
    final scheduledDate = DateTime(now.year, now.month, now.day, 16, 0);
    final scheduledTz = tz.TZDateTime.from(scheduledDate, tz.local);

    final fireTime = scheduledTz.isBefore(tz.TZDateTime.now(tz.local))
        ? scheduledTz.add(const Duration(days: 1))
        : scheduledTz;

    final random = Random();
    final allTips = RoosterTips.allTips;
    final body = allTips[random.nextInt(allTips.length)];

    const androidDetails = AndroidNotificationDetails(
      'daily_reminder',
      'Daily Reminder',
      channelDescription: 'Reminds you to play EduTrivia daily',
      importance: Importance.high,
      priority: Priority.high,
      icon: 'mipmap/ic_launcher',
    );
    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.zonedSchedule(
      id: 0,
      title: 'The Wise Rooster is waiting! 🐓',
      body: body,
      scheduledDate: fireTime,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _cancelAll() async {
    await _plugin.cancelAll();
  }
}
