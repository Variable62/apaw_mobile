import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel =
      AndroidNotificationChannel(
    'apaw_alerts',
    'APAW Alerts',
    description: 'APAW wheelchair warning notifications',
    importance: Importance.max,
    playSound: true,
  );

  // ============================================================
  // Initialize
  // ============================================================

  static Future<void> initialize() async {
    // ----------------------------------------------------------
    // Local Notification Initialization
    // ----------------------------------------------------------

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidSettings,
    );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        print(
          'Notification tapped: ${response.payload}',
        );
      },
    );

    // ----------------------------------------------------------
    // Create Android Notification Channel
    // ----------------------------------------------------------

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // ----------------------------------------------------------
    // Firebase Messaging Permission
    // ----------------------------------------------------------

    final NotificationSettings settings =
        await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    print(
      'Notification permission: '
      '${settings.authorizationStatus}',
    );

    // ----------------------------------------------------------
    // Get FCM Token
    // ----------------------------------------------------------

    final token = await _messaging.getToken();

    print('====================================');
    print('FCM TOKEN');
    print(token);
    print('====================================');

    // ----------------------------------------------------------
    // Subscribe to APAW Alert Topic
    // ----------------------------------------------------------

    await subscribeToAlerts();

    // ----------------------------------------------------------
    // Foreground Message
    // ----------------------------------------------------------

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) {
        print('====================================');
        print('Foreground Notification');
        print('Title: ${message.notification?.title}');
        print('Body: ${message.notification?.body}');
        print('Data: ${message.data}');
        print('====================================');

        _showLocalNotification(message);
      },
    );

    // ----------------------------------------------------------
    // App Opened From Notification
    // ----------------------------------------------------------

    FirebaseMessaging.onMessageOpenedApp.listen(
      (RemoteMessage message) {
        print('Notification opened');
        print(message.data);
      },
    );

    // ----------------------------------------------------------
    // App Launched From Notification
    // ----------------------------------------------------------

    final RemoteMessage? initialMessage =
        await _messaging.getInitialMessage();

    if (initialMessage != null) {
      print('App launched from notification');
      print(initialMessage.data);
    }
  }

  // ============================================================
  // Show Local Notification From FCM
  // ============================================================

  static Future<void> _showLocalNotification(
    RemoteMessage message,
  ) async {
    final notification = message.notification;

    if (notification == null) {
      return;
    }

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'apaw_alerts',
      'APAW Alerts',
      channelDescription:
          'APAW wheelchair warning notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title ?? 'APAW Wheelchair',
      body: notification.body ?? '',
      notificationDetails: notificationDetails,
      payload: message.data.toString(),
    );
  }

  // ============================================================
  // WARNING Notification
  // ============================================================

  static Future<void> showWarning() async {
    await _showCustomNotification(
      id: 1001,
      title: '⚠️ APAW Warning',
      body:
          'Please change your sitting position. '
          'The wheelchair has detected prolonged sitting.',
    );
  }

  // ============================================================
  // DANGER Notification
  // ============================================================

  static Future<void> showDanger() async {
    await _showCustomNotification(
      id: 1002,
      title: '🚨 APAW Danger',
      body:
          'Danger! Please change your sitting position '
          'immediately.',
    );
  }

  // ============================================================
  // Custom Local Notification
  // ============================================================

  static Future<void> _showCustomNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'apaw_alerts',
      'APAW Alerts',
      channelDescription:
          'APAW wheelchair warning notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    const NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
    );
  }

  // ============================================================
  // Subscribe To Wheelchair Alerts
  // ============================================================

  static Future<void> subscribeToAlerts() async {
    await _messaging.subscribeToTopic(
      'apaw_alerts',
    );

    print(
      'Subscribed to topic: apaw_alerts',
    );
  }

  // ============================================================
  // Get Current FCM Token
  // ============================================================

  static Future<String?> getToken() async {
    return await _messaging.getToken();
  }
}