import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  
  static const _androidChannel = AndroidNotificationChannel(
    'com.bajao.channel.playback',
    'Playback',
    description: 'Media playback notifications',
    importance: Importance.high,
    enableVibration: false,
    showBadge: false,
  );

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    await _notifications.initialize(
      const InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      ),
      onDidReceiveNotificationResponse: _handleNotificationAction,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);
  }

  static Future<void> showPlaybackNotification({
    required String title,
    required String artist,
    required String album,
    required bool isPlaying,
    String? artUri,
  }) async {
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      _androidChannel.id,
      _androidChannel.name,
      channelDescription: _androidChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      showWhen: false,
      enableVibration: false,
      playSound: false,
      onlyAlertOnce: true,
      ongoing: true,
      actions: [
        const AndroidNotificationAction('previous', 'Previous'),
        AndroidNotificationAction(
          isPlaying ? 'pause' : 'play',
          isPlaying ? 'Pause' : 'Play',
        ),
        const AndroidNotificationAction('next', 'Next'),
      ],
    );

    const iosPlatformChannelSpecifics = DarwinNotificationDetails(
      presentSound: false,
      presentBadge: false,
    );

    await _notifications.show(
      0,
      title,
      '$artist • $album',
      NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: iosPlatformChannelSpecifics,
      ),
      payload: 'playback_notification',
    );
  }

  static Future<void> _handleNotificationAction(NotificationResponse response) async {
    switch (response.actionId) {
      case 'previous':
        // Handle previous action
        break;
      case 'play':
        // Handle play action
        break;
      case 'pause':
        // Handle pause action
        break;
      case 'next':
        // Handle next action
        break;
    }
  }

  static Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }
}
