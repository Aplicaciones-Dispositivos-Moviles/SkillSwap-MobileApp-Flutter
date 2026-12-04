import 'dart:async';

import '../../../shared/domain/services/push_notification_service.dart';
import '../../domain/repositories/device_token_repository.dart';

// Keeps the backend in sync with the FCM token of this device while a session is open.
// Every failure is swallowed: push never breaks login or logout.
class PushTokenSync {
  final PushNotificationService push;
  final DeviceTokenRepository repository;
  StreamSubscription<String>? _refresh;

  PushTokenSync({required this.push, required this.repository});

  // After login or when a saved session is restored: asks for the permission and registers the token.
  Future<void> start() async {
    if (!push.isAvailable) return;
    try {
      if (!await push.requestPermission()) return;
      _refresh ??= push.onTokenRefresh.listen((token) => _register(token));
      final token = await push.getToken();
      if (token != null) await _register(token);
    } catch (_) {
      // Without permission, Google Play services or network the app keeps working without push
    }
  }

  // On logout the token is forgotten without waiting for the backend: it must be called before the
  // session JWT is cleared. With [unregister] false (expired session) only the refresh listener stops.
  void stop({bool unregister = true}) {
    _refresh?.cancel();
    _refresh = null;
    if (!push.isAvailable || !unregister) return;
    unawaited(_ignoreErrors(repository.remove));
  }

  Future<void> _register(String token) async {
    if (token.isEmpty) return;
    await _ignoreErrors(() => repository.register(token));
  }

  // The request starts synchronously, before the caller goes on (the logout clears the JWT right after).
  static Future<void> _ignoreErrors(Future<void> Function() request) async {
    try {
      await request();
    } catch (_) {
      // Best effort: the backend also drops tokens that FCM reports as invalid
    }
  }
}
