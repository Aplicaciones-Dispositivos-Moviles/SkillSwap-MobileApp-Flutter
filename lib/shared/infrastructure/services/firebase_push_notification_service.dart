import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../../domain/services/push_notification_service.dart';

// Initializes Firebase and returns the push service. Without a Firebase configuration
// (android/app/google-services.json) or Google Play services, the app starts with push disabled.
Future<PushNotificationService> createPushNotificationService({
  Future<void> Function()? initializeFirebase,
}) async {
  try {
    await (initializeFirebase ?? Firebase.initializeApp)().timeout(const Duration(seconds: 10));
    return FirebasePushNotificationService(FirebaseMessaging.instance);
  } catch (error) {
    debugPrint('Push notifications disabled: $error');
    return const DisabledPushNotificationService();
  }
}

// Firebase Cloud Messaging behind the app's own interface.
class FirebasePushNotificationService implements PushNotificationService {
  final FirebaseMessaging messaging;

  FirebasePushNotificationService(this.messaging);

  @override
  bool get isAvailable => true;

  @override
  Future<bool> requestPermission() async {
    final settings = await messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  // The FCM registration token, like the Student app: the backend sends to it with the Firebase Admin SDK.
  // register()/onRegistered give a Firebase Installation ID for direct send instead, which the backend does not use.
  @override
  // ignore: deprecated_member_use
  Future<String?> getToken() => messaging.getToken();

  @override
  // ignore: deprecated_member_use
  Stream<String> get onTokenRefresh => messaging.onTokenRefresh;

  @override
  Future<PushMessage?> getInitialMessage() async {
    final message = await messaging.getInitialMessage();
    return message == null ? null : _toPushMessage(message);
  }

  @override
  Stream<PushMessage> get onMessageOpenedApp => FirebaseMessaging.onMessageOpenedApp.map(_toPushMessage);

  @override
  Stream<PushMessage> get onForegroundMessage => FirebaseMessaging.onMessage.map(_toPushMessage);

  static PushMessage _toPushMessage(RemoteMessage message) => PushMessage(
        title: message.notification?.title,
        body: message.notification?.body,
        data: message.data,
      );
}
