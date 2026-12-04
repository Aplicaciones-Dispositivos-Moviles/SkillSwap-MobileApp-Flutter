import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../services/push_token_sync.dart';

part 'session_event.dart';
part 'session_state.dart';

// Sesión del Verificador: login, sesión guardada y cierre (manual o por token vencido).
class SessionBloc extends Bloc<SessionEvent, SessionState> {
  final AuthRepository authRepository;
  // Push notifications of this device; null keeps the session without push (tests and older wiring).
  final PushTokenSync? pushTokenSync;

  SessionBloc({required this.authRepository, this.pushTokenSync}) : super(const SessionUnknown()) {
    on<SessionRestoreRequested>(_onRestore);
    on<SignInRequested>(_onSignIn);
    on<SignOutRequested>(_onSignOut);
    on<SessionExpired>(_onExpired);
  }

  Future<void> _onRestore(SessionRestoreRequested event, Emitter<SessionState> emit) async {
    final user = await authRepository.restoreSession();
    emit(user == null ? const Unauthenticated() : Authenticated(user));
    if (user != null) _startPush();
  }

  Future<void> _onSignIn(SignInRequested event, Emitter<SessionState> emit) async {
    if (event.username.trim().isEmpty || event.password.isEmpty) {
      emit(Unauthenticated(message: L10n.current.enterCredentials));
      return;
    }
    emit(const Authenticating());
    try {
      final user = await authRepository.signIn(event.username.trim(), event.password);
      emit(Authenticated(user));
      _startPush();
    } catch (e) {
      emit(Unauthenticated(message: ApiException.from(e, L10n.current.signInError).message));
    }
  }

  Future<void> _onSignOut(SignOutRequested event, Emitter<SessionState> emit) async {
    pushTokenSync?.stop(); // before the JWT is cleared; it does not wait for the backend
    await authRepository.signOut();
    emit(const Unauthenticated());
  }

  Future<void> _onExpired(SessionExpired event, Emitter<SessionState> emit) async {
    if (state is! Authenticated) return;
    pushTokenSync?.stop(unregister: false); // the backend already rejected this JWT
    await authRepository.signOut();
    emit(Unauthenticated(message: L10n.current.sessionExpired));
  }

  // Registers the device token in the background: login never waits for it nor fails because of it.
  void _startPush() {
    final sync = pushTokenSync;
    if (sync != null) unawaited(sync.start());
  }
}
