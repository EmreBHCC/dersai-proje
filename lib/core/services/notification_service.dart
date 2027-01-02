import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService();

  static const int focusEndId = 9001;

  static const AndroidNotificationDetails _examChannel =
      AndroidNotificationDetails(
        'exam_reminders',
        'Sınav hatırlatıcıları',
        channelDescription: 'Yaklaşan sınavlar için hatırlatma bildirimleri',
        importance: Importance.high,
        priority: Priority.high,
      );

  static const AndroidNotificationDetails _focusChannel =
      AndroidNotificationDetails(
        'focus_timer',
        'Odak zamanlayıcısı',
        channelDescription: 'Odak süresi bittiğinde bildirim gönderir',
        importance: Importance.high,
        priority: Priority.high,
      );

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<bool>? _initialization;

  Future<bool> _ensureInitialized() {
    return _initialization ??= _initialize();
  }

  Future<bool> _initialize() async {
    try {
      tz_data.initializeTimeZones();
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));

      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );

      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final granted = await android?.requestNotificationsPermission();
      return granted ?? true;
    } on Exception {
      return false;
    }
  }

  Future<bool> scheduleExamReminder({
    required int id,
    required String title,
    required String body,
    required DateTime when,
  }) {
    return _schedule(
      id: id,
      title: title,
      body: body,
      when: when,
      details: _examChannel,
    );
  }

  Future<bool> scheduleFocusEnd({
    required String title,
    required String body,
    required DateTime when,
  }) {
    return _schedule(
      id: focusEndId,
      title: title,
      body: body,
      when: when,
      details: _focusChannel,
    );
  }

  Future<void> cancel(int id) async {
    if (!await _ensureInitialized()) return;
    try {
      await _plugin.cancel(id: id);
    } on Exception {
      return;
    }
  }

  Future<void> cancelAll() async {
    if (!await _ensureInitialized()) return;
    try {
      await _plugin.cancelAll();
    } on Exception {
      return;
    }
  }

  Future<bool> _schedule({
    required int id,
    required String title,
    required String body,
    required DateTime when,
    required AndroidNotificationDetails details,
  }) async {
    if (!when.isAfter(DateTime.now())) return false;
    if (!await _ensureInitialized()) return false;

    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime.from(when, tz.local),
        notificationDetails: NotificationDetails(android: details),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      return true;
    } on Exception {
      return false;
    }
  }
}
