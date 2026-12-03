import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/review_deadline_policy.dart';
import '../../domain/repositories/verification_case_repository.dart';

part 'review_deadline_event.dart';
part 'review_deadline_state.dart';

// US39 · Plazo de actividad: el Verificador senior define en cuánto se resuelven los casos de cada plan.
class ReviewDeadlineBloc extends Bloc<ReviewDeadlineEvent, ReviewDeadlineState> {
  final VerificationCaseRepository caseRepository;

  ReviewDeadlineBloc({required this.caseRepository}) : super(const ReviewDeadlineLoading()) {
    on<ReviewDeadlinesRequested>(_onRequested);
    on<ReviewDeadlinesSaved>(_onSaved);
  }

  Future<void> _onRequested(ReviewDeadlinesRequested event, Emitter<ReviewDeadlineState> emit) async {
    emit(const ReviewDeadlineLoading());
    try {
      emit(ReviewDeadlineLoaded(await caseRepository.getReviewDeadlines()));
    } catch (e) {
      emit(ReviewDeadlineError(ApiException.from(e, L10n.current.deadlineLoadError).message));
    }
  }

  Future<void> _onSaved(ReviewDeadlinesSaved event, Emitter<ReviewDeadlineState> emit) async {
    final current = state;
    if (current is! ReviewDeadlineLoaded || current.saving) return;
    final hours = int.tryParse(event.premiumHours.trim());
    if (hours == null || hours < 1 || hours > ReviewDeadlinePolicy.premiumMaxHours) {
      emit(current.copyWith(error: L10n.current.premiumHoursRange(ReviewDeadlinePolicy.premiumMaxHours)));
      return;
    }
    final days = int.tryParse(event.freeBusinessDays.trim());
    if (days == null || days < 1 || days > ReviewDeadlinePolicy.freeMaxBusinessDays) {
      emit(current.copyWith(error: L10n.current.freeDaysRange(ReviewDeadlinePolicy.freeMaxBusinessDays)));
      return;
    }
    emit(current.copyWith(saving: true));
    try {
      final policies = await caseRepository.defineReviewDeadlines(
        premiumPlanHours: hours,
        freePlanBusinessDays: days,
      );
      emit(current.copyWith(policies: policies, notice: L10n.current.deadlineSaved));
    } catch (e) {
      emit(current.copyWith(error: ApiException.from(e, L10n.current.deadlineSaveError).message));
    }
  }
}
