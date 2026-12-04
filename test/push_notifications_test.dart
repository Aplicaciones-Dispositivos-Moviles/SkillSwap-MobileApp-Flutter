import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/iam/application/bloc/session_bloc.dart';
import 'package:skillswap_verifier/iam/application/services/push_token_sync.dart';
import 'package:skillswap_verifier/iam/domain/models/auth_user.dart';
import 'package:skillswap_verifier/iam/domain/repositories/auth_repository.dart';
import 'package:skillswap_verifier/iam/domain/repositories/device_token_repository.dart';
import 'package:skillswap_verifier/iam/infrastructure/repositories/device_token_repository_impl.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/main.dart';
import 'package:skillswap_verifier/shared/domain/models/push_target.dart';
import 'package:skillswap_verifier/shared/domain/services/push_notification_service.dart';
import 'package:skillswap_verifier/shared/infrastructure/network/auth_interceptor.dart';
import 'package:skillswap_verifier/shared/infrastructure/network/session_token.dart';
import 'package:skillswap_verifier/shared/infrastructure/services/firebase_push_notification_service.dart';
import 'package:skillswap_verifier/shared/presentation/push/push_notification_handler.dart';

import 'bloc_test.dart' show FakeAuthRepository;

class FakePushNotificationService implements PushNotificationService {
  FakePushNotificationService({this.token = 'fcm-token', this.granted = true});

  final String? token;
  final bool granted;
  final refresh = StreamController<String>.broadcast();
  final opened = StreamController<PushMessage>.broadcast();
  final foreground = StreamController<PushMessage>.broadcast();
  PushMessage? initial;
  int permissionRequests = 0;

  @override
  bool get isAvailable => true;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return granted;
  }

  @override
  Future<String?> getToken() async => token;

  @override
  Stream<String> get onTokenRefresh => refresh.stream;

  @override
  Future<PushMessage?> getInitialMessage() async => initial;

  @override
  Stream<PushMessage> get onMessageOpenedApp => opened.stream;

  @override
  Stream<PushMessage> get onForegroundMessage => foreground.stream;
}

class FakeDeviceTokenRepository implements DeviceTokenRepository {
  final registered = <String>[];
  int removals = 0;
  bool failRemove = false;
  bool failRegister = false;

  @override
  Future<void> register(String token) async {
    if (failRegister) throw Exception('network down');
    registered.add(token);
  }

  @override
  Future<void> remove() async {
    removals++;
    if (failRemove) throw Exception('network down');
  }
}

class SavedSessionAuthRepository extends FakeAuthRepository {
  @override
  Future<AuthUser?> restoreSession() async =>
      const AuthUser(id: 7, username: 'senior', email: '', role: 'Student', isVerified: true, token: 'jwt');
}

class FailingSignOutAuthRepository implements AuthRepository {
  int signOuts = 0;

  @override
  Future<AuthUser?> restoreSession() async => null;

  @override
  Future<AuthUser> signIn(String username, String password) async =>
      AuthUser(id: 1, username: username, email: '', role: 'Student', isVerified: true, token: 'jwt');

  @override
  Future<void> signOut() async => signOuts++;
}

// Records the method, path, body and Authorization header of each request.
class RecordingAdapter implements HttpClientAdapter {
  final requests = <({String method, String path, Object? body, Object? authorization})>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add((
      method: options.method,
      path: options.path,
      body: options.data,
      authorization: options.headers['Authorization'],
    ));
    return ResponseBody.fromString('', 204);
  }

  @override
  void close({bool force = false}) {}
}

PushMessage message(Map<String, dynamic> data) => PushMessage(title: 'Nuevo caso', body: 'Tienes un caso', data: data);

void main() {
  group('PushTarget.fromData', () {
    test('maps each notification type to its detail screen by id', () {
      expect(PushTarget.fromData({'type': 'VERIFICATION_CASE_ASSIGNED', 'id': '2057'}),
          isA<VerificationCaseTarget>().having((t) => t.caseId, 'caseId', 2057));
      expect(PushTarget.fromData({'type': 'DISPUTE_ASSIGNED', 'id': '31'}),
          isA<DisputeTarget>().having((t) => t.disputeId, 'disputeId', 31));
      expect(PushTarget.fromData({'type': 'CERTIFICATE_REVIEW_ASSIGNED', 'id': '12'}),
          isA<CertificateReviewTarget>().having((t) => t.disputeId, 'disputeId', 12));
    });

    test('ignores unknown types, missing ids and ids that are not numbers', () {
      expect(PushTarget.fromData({'type': 'MINI_PROJECT_APPROVED', 'id': '5'}), isNull);
      expect(PushTarget.fromData({'type': 'DISPUTE_ASSIGNED'}), isNull);
      expect(PushTarget.fromData({'type': 'DISPUTE_ASSIGNED', 'id': 'abc'}), isNull);
      expect(PushTarget.fromData(const {}), isNull);
    });
  });

  group('device token with the session', () {
    test('registers the FCM token after a successful login and again when it is refreshed', () async {
      final push = FakePushNotificationService();
      final tokens = FakeDeviceTokenRepository();
      final bloc = SessionBloc(
        authRepository: FakeAuthRepository(),
        pushTokenSync: PushTokenSync(push: push, repository: tokens),
      );

      bloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(bloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));
      await pumpEventQueue();

      expect(push.permissionRequests, 1);
      expect(tokens.registered, ['fcm-token']);

      push.refresh.add('fcm-token-2');
      await pumpEventQueue();
      expect(tokens.registered, ['fcm-token', 'fcm-token-2']);
      await bloc.close();
    });

    test('registers the token on app start when a session is already saved', () async {
      final tokens = FakeDeviceTokenRepository();
      final bloc = SessionBloc(
        authRepository: SavedSessionAuthRepository(),
        pushTokenSync: PushTokenSync(push: FakePushNotificationService(), repository: tokens),
      );

      bloc.add(const SessionRestoreRequested());
      await expectLater(bloc.stream, emits(isA<Authenticated>()));
      await pumpEventQueue();

      expect(tokens.registered, ['fcm-token']);
      await bloc.close();
    });

    test('does not register a token when the permission is denied, and a failed PUT keeps the session', () async {
      final denied = FakeDeviceTokenRepository();
      final deniedBloc = SessionBloc(
        authRepository: FakeAuthRepository(),
        pushTokenSync: PushTokenSync(push: FakePushNotificationService(granted: false), repository: denied),
      );
      deniedBloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(deniedBloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));
      await pumpEventQueue();
      expect(denied.registered, isEmpty);
      await deniedBloc.close();

      final failing = FakeDeviceTokenRepository()..failRegister = true;
      final failingBloc = SessionBloc(
        authRepository: FakeAuthRepository(),
        pushTokenSync: PushTokenSync(push: FakePushNotificationService(), repository: failing),
      );
      failingBloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(failingBloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));
      await pumpEventQueue();
      expect(failingBloc.state, isA<Authenticated>());
      await failingBloc.close();
    });

    test('deletes the token on logout, and logout still succeeds when the DELETE fails', () async {
      final auth = FailingSignOutAuthRepository();
      final tokens = FakeDeviceTokenRepository()..failRemove = true;
      final push = FakePushNotificationService();
      final bloc = SessionBloc(authRepository: auth, pushTokenSync: PushTokenSync(push: push, repository: tokens));

      bloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(bloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));
      await pumpEventQueue();

      bloc.add(const SignOutRequested());
      await expectLater(bloc.stream, emits(isA<Unauthenticated>()));
      await pumpEventQueue();

      expect(tokens.removals, 1);
      expect(auth.signOuts, 1);

      // After logout a refreshed token is no longer sent
      push.refresh.add('fcm-token-2');
      await pumpEventQueue();
      expect(tokens.registered, ['fcm-token']);
      await bloc.close();
    });

    test('an expired session does not call DELETE with the rejected token', () async {
      final tokens = FakeDeviceTokenRepository();
      final bloc = SessionBloc(
        authRepository: FakeAuthRepository(),
        pushTokenSync: PushTokenSync(push: FakePushNotificationService(), repository: tokens),
      );
      bloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(bloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));

      bloc.add(const SessionExpired());
      await expectLater(bloc.stream, emits(isA<Unauthenticated>()));
      await pumpEventQueue();

      expect(tokens.removals, 0);
      await bloc.close();
    });
  });

  group('DeviceTokenRepositoryImpl', () {
    test('PUTs {"token": ...} and DELETEs with the session JWT even if it is cleared right after', () async {
      final adapter = RecordingAdapter();
      final session = SessionToken()..value = 'jwt-1';
      final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
        ..httpClientAdapter = adapter
        ..interceptors.add(AuthInterceptor(session));
      final repository = DeviceTokenRepositoryImpl(dio: dio, token: session);

      await repository.register('fcm-token');
      final removal = repository.remove();
      session.value = null; // the sign-out clears the JWT without waiting for the DELETE
      await removal;

      expect(adapter.requests, hasLength(2));
      expect(adapter.requests[0].method, 'PUT');
      expect(adapter.requests[0].path, '/api/v1/users/me/device-token');
      expect(jsonEncode(adapter.requests[0].body), '{"token":"fcm-token"}');
      expect(adapter.requests[0].authorization, 'Bearer jwt-1');
      expect(adapter.requests[1].method, 'DELETE');
      expect(adapter.requests[1].path, '/api/v1/users/me/device-token');
      expect(adapter.requests[1].authorization, 'Bearer jwt-1');
    });

    test('does not call DELETE without a session', () async {
      final adapter = RecordingAdapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = adapter;

      await DeviceTokenRepositoryImpl(dio: dio, token: SessionToken()).remove();

      expect(adapter.requests, isEmpty);
    });
  });

  group('without Firebase', () {
    test('push is disabled when Firebase cannot be initialized, and login still works', () async {
      final push = await createPushNotificationService(
        initializeFirebase: () async => throw Exception('google-services.json is missing'),
      );
      expect(push.isAvailable, isFalse);
      expect(await push.getInitialMessage(), isNull);

      final tokens = FakeDeviceTokenRepository();
      final bloc = SessionBloc(authRepository: FakeAuthRepository(), pushTokenSync: PushTokenSync(push: push, repository: tokens));
      bloc.add(const SignInRequested('senior', 'clave'));
      await expectLater(bloc.stream, emitsInOrder([isA<Authenticating>(), isA<Authenticated>()]));
      await pumpEventQueue();
      bloc.add(const SignOutRequested());
      await expectLater(bloc.stream, emits(isA<Unauthenticated>()));
      await pumpEventQueue();

      expect(tokens.registered, isEmpty);
      expect(tokens.removals, 0);
      await bloc.close();
    });

    testWidgets('the app starts on the login screen with push disabled', (tester) async {
      await tester.pumpWidget(BlocProvider(
        create: (_) => SessionBloc(authRepository: FakeAuthRepository())..add(const SessionRestoreRequested()),
        child: const SkillSwapVerifierApp(push: DisabledPushNotificationService()),
      ));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsNWidgets(2));
    });
  });

  group('tapping a notification', () {
    // The handler on top of a plain app, so the test does not need the screens behind each target
    Widget appWith(AuthRepository auth, FakePushNotificationService push, List<PushTarget> opened) {
      final navigatorKey = GlobalKey<NavigatorState>();
      return BlocProvider(
        create: (_) => SessionBloc(authRepository: auth)..add(const SessionRestoreRequested()),
        child: MaterialApp(
          navigatorKey: navigatorKey,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          builder: (context, child) => PushNotificationHandler(
            push: push,
            navigatorKey: navigatorKey,
            onTarget: (_, target) => opened.add(target),
            child: child!,
          ),
          home: const Scaffold(body: Text('home')),
        ),
      );
    }

    testWidgets('is ignored when nobody is signed in', (tester) async {
      final push = FakePushNotificationService()
        ..initial = message({'type': 'VERIFICATION_CASE_ASSIGNED', 'id': '2057'});
      final opened = <PushTarget>[];

      await tester.pumpWidget(appWith(FakeAuthRepository(), push, opened));
      await tester.pumpAndSettle();
      push.opened.add(message({'type': 'DISPUTE_ASSIGNED', 'id': '31'}));
      await tester.pumpAndSettle();

      expect(opened, isEmpty);
    });

    testWidgets('opens the target of the message that launched the app, once the saved session is restored',
        (tester) async {
      final push = FakePushNotificationService()
        ..initial = message({'type': 'CERTIFICATE_REVIEW_ASSIGNED', 'id': '12'});
      final opened = <PushTarget>[];

      await tester.pumpWidget(appWith(SavedSessionAuthRepository(), push, opened));
      await tester.pumpAndSettle();

      expect(opened, [isA<CertificateReviewTarget>().having((t) => t.disputeId, 'disputeId', 12)]);

      // A tap with the app in background opens its target; an unknown type is ignored
      push.opened.add(message({'type': 'SOMETHING_ELSE', 'id': '1'}));
      push.opened.add(message({'type': 'VERIFICATION_CASE_ASSIGNED', 'id': '2057'}));
      await tester.pumpAndSettle();

      expect(opened, hasLength(2));
      expect(opened.last, isA<VerificationCaseTarget>().having((t) => t.caseId, 'caseId', 2057));
    });

    testWidgets('a message received with the app open shows a SnackBar that opens its target', (tester) async {
      final push = FakePushNotificationService();
      final opened = <PushTarget>[];

      await tester.pumpWidget(appWith(SavedSessionAuthRepository(), push, opened));
      await tester.pumpAndSettle();
      push.foreground.add(message({'type': 'DISPUTE_ASSIGNED', 'id': '31'}));
      await tester.pumpAndSettle();

      expect(find.text('Nuevo caso'), findsOneWidget);
      expect(opened, isEmpty);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(opened, [isA<DisputeTarget>().having((t) => t.disputeId, 'disputeId', 31)]);
    });
  });
}
