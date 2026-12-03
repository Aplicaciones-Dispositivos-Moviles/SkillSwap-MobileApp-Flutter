import 'package:bloc/bloc.dart';

import '../../../assessment/domain/repositories/verification_case_repository.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/platform_metrics.dart';
import '../../domain/repositories/reputation_repository.dart';

part 'supervision_event.dart';
part 'supervision_state.dart';

// T62 · Supervisión de Verificadores para el Verificador senior (US38): suspender o reactivar.
class SupervisionBloc extends Bloc<SupervisionEvent, SupervisionState> {
  final int userId;
  final ReputationRepository reputationRepository;
  final VerificationCaseRepository caseRepository;

  SupervisionBloc({required this.userId, required this.reputationRepository, required this.caseRepository})
      : super(const SupervisionLoading()) {
    on<SupervisionRequested>(_onRequested);
    on<VerifierSuspended>(_onSuspended);
    on<VerifierReinstated>(_onReinstated);
  }

  Future<void> _onRequested(SupervisionRequested event, Emitter<SupervisionState> emit) async {
    if (!event.silent || state is! SupervisionLoaded) emit(const SupervisionLoading());
    try {
      // De menor a mayor confiabilidad, sin uno mismo (el backend no deja suspenderse a sí mismo)
      final all = await reputationRepository.getVerifiers(order: 'asc');
      emit(SupervisionLoaded([
        for (final v in all)
          if (v.verifierUserId != userId) v,
      ]));
    } catch (e) {
      final error = ApiException.from(e, L10n.current.verifiersLoadError);
      final latest = state;
      // Una recarga silenciosa que falla deja la lista a la vista y solo avisa el error
      if (event.silent && error.status != 403 && latest is SupervisionLoaded) {
        emit(latest.copyWith(error: error.message));
        return;
      }
      emit(error.status == 403 ? const SupervisionForbidden() : SupervisionError(error.message));
    }
  }

  Future<void> _onSuspended(VerifierSuspended event, Emitter<SupervisionState> emit) async {
    final current = state;
    if (current is! SupervisionLoaded || current.busyUserId != null) return;
    final justification = event.justification.trim();
    if (justification.isEmpty) {
      emit(current.copyWith(error: L10n.current.suspensionJustificationRequired));
      return;
    }
    if (justification.length > VerifierMetric.justificationMaxLength) {
      emit(current.copyWith(error: L10n.current.justificationTooLong(VerifierMetric.justificationMaxLength)));
      return;
    }
    emit(current.copyWith(busyUserId: event.verifierUserId));
    try {
      await caseRepository.suspendVerifier(event.verifierUserId, justification);
      emit(current.copyWith(
        verifiers: _withSuspended(current.verifiers, event.verifierUserId, true),
        notice: L10n.current.verifierSuspended,
      ));
    } catch (e) {
      final error = ApiException.from(e, L10n.current.verifierSuspendError);
      emit(current.copyWith(error: error.message));
      // 409: el Verificador cambió desde que se cargó la lista (ya suspendido o con otra confiabilidad)
      if (error.status == 409) add(const SupervisionRequested(silent: true));
    }
  }

  Future<void> _onReinstated(VerifierReinstated event, Emitter<SupervisionState> emit) async {
    final current = state;
    if (current is! SupervisionLoaded || current.busyUserId != null) return;
    emit(current.copyWith(busyUserId: event.verifierUserId));
    try {
      await caseRepository.reinstateVerifier(event.verifierUserId);
      emit(current.copyWith(
        verifiers: _withSuspended(current.verifiers, event.verifierUserId, false),
        notice: L10n.current.verifierReinstated,
      ));
    } catch (e) {
      emit(current.copyWith(error: ApiException.from(e, L10n.current.verifierReinstateError).message));
    }
  }

  List<VerifierMetric> _withSuspended(List<VerifierMetric> verifiers, int verifierUserId, bool suspended) => [
        for (final v in verifiers) v.verifierUserId == verifierUserId ? v.copyWith(suspended: suspended) : v,
      ];
}
