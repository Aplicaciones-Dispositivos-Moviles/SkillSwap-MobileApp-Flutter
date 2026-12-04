import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'assessment/application/bloc/case_review_bloc.dart';
import 'assessment/application/bloc/cases_bloc.dart';
import 'assessment/application/bloc/final_demonstrations_bloc.dart';
import 'assessment/application/bloc/reevaluation_bloc.dart';
import 'assessment/application/bloc/review_deadline_bloc.dart';
import 'assessment/domain/repositories/final_demonstration_repository.dart';
import 'assessment/domain/repositories/verification_case_repository.dart';
import 'assessment/infrastructure/repositories/final_demonstration_repository_impl.dart';
import 'assessment/infrastructure/repositories/verification_case_repository_impl.dart';
import 'iam/application/bloc/session_bloc.dart';
import 'iam/application/services/push_token_sync.dart';
import 'iam/domain/repositories/auth_repository.dart';
import 'iam/domain/repositories/device_token_repository.dart';
import 'iam/infrastructure/repositories/auth_repository_impl.dart';
import 'iam/infrastructure/repositories/device_token_repository_impl.dart';
import 'l10n/l10n.dart';
import 'moderation/application/bloc/dispute_detail_bloc.dart';
import 'moderation/application/bloc/disputes_bloc.dart';
import 'moderation/domain/repositories/moderation_repository.dart';
import 'moderation/infrastructure/repositories/moderation_repository_impl.dart';
import 'recognition/application/bloc/share_bloc.dart';
import 'recognition/application/bloc/store_bloc.dart';
import 'recognition/application/bloc/wallet_bloc.dart';
import 'recognition/domain/repositories/recognition_repository.dart';
import 'recognition/infrastructure/repositories/recognition_repository_impl.dart';
import 'reputation/application/bloc/metrics_bloc.dart';
import 'reputation/application/bloc/supervision_bloc.dart';
import 'reputation/domain/repositories/reputation_repository.dart';
import 'reputation/infrastructure/repositories/reputation_repository_impl.dart';
import 'shared/domain/services/device_authenticator.dart';
import 'shared/domain/services/push_notification_service.dart';
import 'shared/domain/services/storage_service.dart';
import 'shared/infrastructure/network/api_config.dart';
import 'shared/infrastructure/network/auth_interceptor.dart';
import 'shared/infrastructure/network/language_interceptor.dart';
import 'shared/infrastructure/network/session_token.dart';
import 'shared/infrastructure/services/local_auth_authenticator.dart';
import 'shared/infrastructure/services/secure_storage_service.dart';

final getIt = GetIt.instance;

// Registra en un solo lugar el cliente HTTP, los repositorios de cada bounded context y los BLoCs.
// [push] is the Firebase push service, or the disabled one when Firebase is not configured.
void setupServiceLocator({PushNotificationService push = const DisabledPushNotificationService()}) {
  // ---------- shared ----------
  getIt.registerSingleton<PushNotificationService>(push);
  getIt.registerLazySingleton<SessionToken>(() => SessionToken());
  getIt.registerLazySingleton<StorageService>(() => SecureStorageService());
  getIt.registerLazySingleton<DeviceAuthenticator>(() => LocalAuthAuthenticator());
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.timeout,
      receiveTimeout: ApiConfig.timeout,
      headers: {'Accept': 'application/json'},
    ));
    dio.interceptors
      ..add(LanguageInterceptor(() => L10n.languageTag)) // mensajes del backend en el idioma de la app
      ..add(AuthInterceptor(getIt<SessionToken>()));
    return dio;
  });

  // ---------- repositorios ----------
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(dio: getIt<Dio>(), storage: getIt<StorageService>(), token: getIt<SessionToken>()),
  );
  getIt.registerLazySingleton<DeviceTokenRepository>(
    () => DeviceTokenRepositoryImpl(dio: getIt<Dio>(), token: getIt<SessionToken>()),
  );
  getIt.registerLazySingleton<VerificationCaseRepository>(() => VerificationCaseRepositoryImpl(dio: getIt<Dio>()));
  getIt.registerLazySingleton<FinalDemonstrationRepository>(() => FinalDemonstrationRepositoryImpl(dio: getIt<Dio>()));
  getIt.registerLazySingleton<ReputationRepository>(() => ReputationRepositoryImpl(dio: getIt<Dio>()));
  getIt.registerLazySingleton<RecognitionRepository>(() => RecognitionRepositoryImpl(dio: getIt<Dio>()));
  getIt.registerLazySingleton<ModerationRepository>(() => ModerationRepositoryImpl(dio: getIt<Dio>()));

  // ---------- BLoCs ----------
  getIt.registerLazySingleton<PushTokenSync>(
    () => PushTokenSync(push: getIt<PushNotificationService>(), repository: getIt<DeviceTokenRepository>()),
  );
  getIt.registerLazySingleton<SessionBloc>(
    () => SessionBloc(authRepository: getIt<AuthRepository>(), pushTokenSync: getIt<PushTokenSync>()),
  );
  // Los demás se crean por pantalla, con el usuario que inició sesión
  getIt.registerFactory<CasesBloc>(() => CasesBloc(
        userId: _currentUserId(),
        caseRepository: getIt<VerificationCaseRepository>(),
        reputationRepository: getIt<ReputationRepository>(),
        recognitionRepository: getIt<RecognitionRepository>(),
      ));
  getIt.registerFactory<CaseReviewBloc>(() => CaseReviewBloc(caseRepository: getIt<VerificationCaseRepository>()));
  getIt.registerFactory<FinalDemonstrationsBloc>(
      () => FinalDemonstrationsBloc(repository: getIt<FinalDemonstrationRepository>()));
  getIt.registerFactory<ReevaluationBloc>(() => ReevaluationBloc(caseRepository: getIt<VerificationCaseRepository>()));
  getIt.registerFactory<ReviewDeadlineBloc>(() => ReviewDeadlineBloc(caseRepository: getIt<VerificationCaseRepository>()));
  getIt.registerFactory<DisputesBloc>(() => DisputesBloc(moderationRepository: getIt<ModerationRepository>()));
  getIt.registerFactory<DisputeDetailBloc>(() => DisputeDetailBloc(moderationRepository: getIt<ModerationRepository>()));
  getIt.registerFactory<WalletBloc>(
    () => WalletBloc(userId: _currentUserId(), recognitionRepository: getIt<RecognitionRepository>()),
  );
  getIt.registerFactory<StoreBloc>(() => StoreBloc(
        recognitionRepository: getIt<RecognitionRepository>(),
        deviceAuthenticator: getIt<DeviceAuthenticator>(),
      ));
  getIt.registerFactory<ShareBloc>(() => ShareBloc(
        userId: _currentUserId(),
        recognitionRepository: getIt<RecognitionRepository>(),
        caseRepository: getIt<VerificationCaseRepository>(),
        reputationRepository: getIt<ReputationRepository>(),
      ));
  getIt.registerFactory<MetricsBloc>(() => MetricsBloc(reputationRepository: getIt<ReputationRepository>()));
  getIt.registerFactory<SupervisionBloc>(() => SupervisionBloc(
        userId: _currentUserId(),
        reputationRepository: getIt<ReputationRepository>(),
        caseRepository: getIt<VerificationCaseRepository>(),
      ));
}

int _currentUserId() {
  final state = getIt<SessionBloc>().state;
  return state is Authenticated ? state.user.id : 0;
}
