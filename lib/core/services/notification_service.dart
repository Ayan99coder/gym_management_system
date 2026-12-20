import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_service.g.dart';

/// Local notifications wrapper for alerting users when fees are marked in real time.
class NotificationService {
  NotificationService(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const AndroidNotificationChannel _feeChannel =
      AndroidNotificationChannel(
        'fee_payments_channel',
        'Fee Payments',
        description: 'Alerts when a team member marks a monthly fee as paid.',
        importance: Importance.high,
      );

  /// Initializes the local notification plugin and creates the Android channel.
  Future<void> initialize() async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings: settings);

    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImpl?.createNotificationChannel(_feeChannel);
    await androidImpl?.requestNotificationsPermission();

    _initialized = true;
  }

  /// Displays a fee-marked notification.
  Future<void> showFeeMarkedAlert({
    required int id,
    required String title,
    required String body,
  }) async {
    await initialize();
    const androidDetails = AndroidNotificationDetails(
      'fee_payments_channel',
      'Fee Payments',
      channelDescription:
          'Alerts when a team member marks a monthly fee as paid.',
      importance: Importance.high,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: details,
    );
  }
}

/// Singleton [NotificationService] provider.
@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) =>
    NotificationService(FlutterLocalNotificationsPlugin());
