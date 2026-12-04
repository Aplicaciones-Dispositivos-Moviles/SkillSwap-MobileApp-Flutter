// A push notification as the app sees it, without the Firebase types.
class PushMessage {
  final String? title;
  final String? body;
  final Map<String, dynamic> data;

  const PushMessage({this.title, this.body, this.data = const {}});
}

// Push notifications of this device (Firebase Cloud Messaging in the app; fakes in the tests).
abstract class PushNotificationService {
  // False when Firebase could not be initialized (for example, a build without google-services.json).
  bool get isAvailable;

  // Asks for the notification permission (POST_NOTIFICATIONS on Android 13+); true if granted.
  Future<bool> requestPermission();

  // Registration token of this device, or null if there is none.
  Future<String?> getToken();

  Stream<String> get onTokenRefresh;

  // The notification whose tap opened the app from terminated, if any.
  Future<PushMessage?> getInitialMessage();

  // Notifications tapped while the app was in the background.
  Stream<PushMessage> get onMessageOpenedApp;

  // Messages received while the app is in the foreground (the system does not show them).
  Stream<PushMessage> get onForegroundMessage;
}

// Used when push is not available: the app works exactly as without notifications.
class DisabledPushNotificationService implements PushNotificationService {
  const DisabledPushNotificationService();

  @override
  bool get isAvailable => false;

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Future<PushMessage?> getInitialMessage() async => null;

  @override
  Stream<PushMessage> get onMessageOpenedApp => const Stream.empty();

  @override
  Stream<PushMessage> get onForegroundMessage => const Stream.empty();
}
