import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/settings/data/repositories/settings_repository.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';

/// Runs in its own isolate when a data message arrives while the app is in the
/// background or closed. It must be a top-level function.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await NotificationService.saveMessage(message);
  } catch (e) {
    debugPrint('Background handler failed: $e');
  }
}

/// FCM (minimal): permission, token, foreground notification, topic,
/// and every message saved in the notifications table.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  /// Topic that the Settings "Push notifications" switch (un)subscribes.
  static const String topic = 'petnet_all';

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'petnet_default',
    'PetNet notifications',
    description: 'Requests, messages and news from PetNet',
    importance: Importance.high,
  );

  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final StreamController<void> _saved = StreamController<void>.broadcast();
  bool _started = false;

  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  /// Fires every time a message was written to the notifications table.
  Stream<void> get onSaved => _saved.stream;

  Future<void> _persistToken(String? token) async {
    if (token == null || token.trim().isEmpty) return;
    if (GetIt.I.isRegistered<AuthRepository>()) {
      await GetIt.I<AuthRepository>().syncFcmToken(token);
    }
  }

  /// Call once after Firebase.initializeApp. Never throws.
  Future<void> init() async {
    if (_started) return;
    _started = true;

    try {
      // 1. Permission (Android 13 shows the system dialog).
      await _messaging.requestPermission();

      // 2. Local notifications, used to show a message while the app is open.
      await _local.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
      await _local
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_channel);

      // 3. Token: save in private account document and refresh listener.
      final token = await _messaging.getToken();
      debugPrint('FCM token: $token');
      await _persistToken(token);
      _messaging.onTokenRefresh.listen((t) {
        debugPrint('FCM token: $t');
        unawaited(_persistToken(t));
      });

      // 4. Handlers.
      FirebaseMessaging.onMessage.listen(_onForeground);
      FirebaseMessaging.onMessageOpenedApp.listen(_store);
      final initial = await _messaging.getInitialMessage();
      if (initial != null) await _store(initial);

      // 5. Topic follows the Settings switch.
      await applyPushSetting();
    } catch (e) {
      debugPrint('NotificationService.init failed: $e');
    }
  }

  /// Subscribes or unsubscribes the topic. Never throws.
  Future<void> setTopicSubscribed(bool on) async {
    try {
      if (on) {
        await _messaging.subscribeToTopic(topic);
      } else {
        await _messaging.unsubscribeFromTopic(topic);
      }
    } catch (e) {
      debugPrint('Topic change failed: $e');
    }
  }

  /// Reads the saved "push" setting and applies it (runs at every start).
  Future<void> applyPushSetting() async {
    final settings = await SettingsRepository().loadAll();
    await setTopicSubscribed(settings['push'] != 'false');
  }

  /// Writes one message into the notifications table (no-op if it has no text).
  static Future<void> saveMessage(RemoteMessage m) async {
    final title =
        (m.notification?.title ?? m.data['title'] ?? '').toString().trim();
    final body =
        (m.notification?.body ?? m.data['body'] ?? '').toString().trim();
    if (title.isEmpty && body.isEmpty) return;

    await NotificationsRepository().saveIncoming(
      id: 'fcm_${m.messageId ?? DateTime.now().microsecondsSinceEpoch}',
      kind: (m.data['kind'] ?? 'listing').toString(),
      title: title.isEmpty ? 'PetNet' : title,
      subtitle: body,
      animalId: m.data['animal_id']?.toString(),
    );
  }

  Future<void> _store(RemoteMessage m) async {
    await saveMessage(m);
    _saved.add(null);
  }

  /// Shows a phone notification for an event from Firestore. Never throws.
  Future<void> showLocal({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      final settings = await SettingsRepository().loadAll();
      if (settings['push'] == 'false') return;
      await _local.show(
        id: id,
        title: title,
        body: settings['previews'] != 'false'
            ? body
            : 'You have a new notification',
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
      );
    } catch (e) {
      debugPrint('showLocal failed: $e');
    }
  }

  /// App open: Android does not show the message by itself, so we do.
  Future<void> _onForeground(RemoteMessage m) async {
    await _store(m);

    final settings = await SettingsRepository().loadAll();
    if (settings['push'] == 'false') return;

    final title =
        (m.notification?.title ?? m.data['title'] ?? 'PetNet').toString();
    final body = (m.notification?.body ?? m.data['body'] ?? '').toString();
    final showPreview = settings['previews'] != 'false';

    await _local.show(
      id: m.hashCode & 0x7fffffff,
      title: title,
      body: showPreview ? body : 'You have a new notification',
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      payload: m.data['animal_id']?.toString(),
    );
  }
}
