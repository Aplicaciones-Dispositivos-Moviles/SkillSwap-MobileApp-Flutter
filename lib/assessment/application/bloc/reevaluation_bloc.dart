import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/reevaluation_candidate.dart';
import '../../domain/repositories/verification_case_repository.dart';

part 'reevaluation_event.dart';
part 'reevaluation_state.dart';

// T60 · Reevaluación de un resultado aprobado para el Verificador senior (US37).
class ReevaluationBloc extends Bloc<ReevaluationEvent, ReevaluationState> {
  final VerificationCaseRepository caseRepository;

  ReevaluationBloc({required this.caseRepository}) : super(const ReevaluationLoading()) {
    on<ReevaluationsRequested>(_onRequested);
    on<ReevaluationOrdered>(_onOrdered);
  }

  Future<void> _onRequested(ReevaluationsRequested event, Emitter<ReevaluationState> emit) async {
    final current = state;
    // Una recarga silenciosa deja la lista a la vista (y sus avisos) mientras se actualiza
    if (!event.silent || current is! ReevaluationLoaded) emit(const ReevaluationLoading());
    try {
      final candidates = await caseRepository.getReevaluationCandidates();
      emit(ReevaluationLoaded(candidates));
    } catch (e) {
      final error = ApiException.from(e, L10n.current.resultsLoadError);
      final latest = state;
      // Una recarga silenciosa que falla deja la lista a la vista y solo avisa el error
      if (event.silent && error.status != 403 && latest is ReevaluationLoaded) {
        emit(latest.copyWith(error: error.message));
        return;
      }
      emit(error.status == 403 ? const ReevaluationForbidden() : ReevaluationError(error.message));
    }
  }

  Future<void> _onOrdered(ReevaluationOrdered event, Emitter<ReevaluationState> emit) async {
    final current = state;
    if (current is! ReevaluationLoaded || current.busyKey != null) return;
    final justification = event.justification.trim();
    if (justification.isEmpty) {
      emit(current.copyWith(error: L10n.current.reevaluationJustificationRequired));
      return;
    }
    if (justification.length > ReevaluationCandidate.justificationMaxLength) {
      emit(current.copyWith(
        error: L10n.current.justificationTooLong(ReevaluationCandidate.justificationMaxLength),
      ));
      return;
    }
    final candidate = event.candidate;
    emit(current.copyWith(busyKey: candidate.key));
    try {
      await caseRepository.orderReevaluation(
        sourceType: candidate.sourceType,
        sourceId: candidate.sourceId,
        justification: justification,
      );
      emit(current.copyWith(
        candidates: [
          for (final c in current.candidates)
            if (c.key != candidate.key) c,
        ],
        notice: L10n.current.reevaluationOrdered,
      ));
    } catch (e) {
      final error = ApiException.from(e, L10n.current.reevaluationOrderError);
      emit(current.copyWith(error: error.message));
      // 409: el resultado cambió desde que se cargó la lista (ya reevaluado o con un caso en curso)
      if (error.status == 409) add(const ReevaluationsRequested(silent: true));
    }
  }
}
