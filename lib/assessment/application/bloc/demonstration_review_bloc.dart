import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/final_demonstration.dart';
import '../../domain/repositories/final_demonstration_repository.dart';

// Revisión de una demostración final: abrir su video y registrar la nota con el comentario.
sealed class DemonstrationReviewEvent {
  const DemonstrationReviewEvent();
}

// Pide un enlace nuevo del video (el anterior pudo vencer).
class DemonstrationVideoRequested extends DemonstrationReviewEvent {
  const DemonstrationVideoRequested();
}

class DemonstrationReviewSubmitted extends DemonstrationReviewEvent {
  final int? score;
  final String feedback;

  const DemonstrationReviewSubmitted({required this.score, required this.feedback});
}

class DemonstrationReviewState {
  final FinalDemonstration demonstration;
  final bool openingVideo;
  final bool submitting;
  // Enlace listo para abrir; la vista lo abre una vez y lo consume
  final DemonstrationVideo? video;
  final String? error;
  // true cuando la nota se registró
  final bool reviewed;

  const DemonstrationReviewState(
    this.demonstration, {
    this.openingVideo = false,
    this.submitting = false,
    this.video,
    this.error,
    this.reviewed = false,
  });
}

class DemonstrationReviewBloc extends Bloc<DemonstrationReviewEvent, DemonstrationReviewState> {
  final FinalDemonstrationRepository repository;

  DemonstrationReviewBloc({required this.repository, required FinalDemonstration demonstration})
    : super(DemonstrationReviewState(demonstration)) {
    on<DemonstrationVideoRequested>(_onVideoRequested);
    on<DemonstrationReviewSubmitted>(_onSubmitted);
  }

  Future<void> _onVideoRequested(DemonstrationVideoRequested event, Emitter<DemonstrationReviewState> emit) async {
    if (state.openingVideo || state.submitting) return;
    final demonstration = state.demonstration;
    emit(DemonstrationReviewState(demonstration, openingVideo: true));
    try {
      final video = await repository.getVideo(demonstration.id);
      emit(DemonstrationReviewState(demonstration, video: video));
    } catch (e) {
      emit(
        DemonstrationReviewState(
          demonstration,
          error: ApiException.from(e, L10n.current.demonstrationVideoError).message,
        ),
      );
    }
  }

  Future<void> _onSubmitted(DemonstrationReviewSubmitted event, Emitter<DemonstrationReviewState> emit) async {
    final demonstration = state.demonstration;
    if (state.submitting || state.reviewed || !demonstration.awaitsReview) return;
    final invalid = validateDemonstrationReview(event.score, event.feedback);
    if (invalid != null) {
      emit(DemonstrationReviewState(demonstration, error: invalid));
      return;
    }
    emit(DemonstrationReviewState(demonstration, submitting: true));
    try {
      final reviewed = await repository.review(demonstration.id, score: event.score!, feedback: event.feedback);
      emit(DemonstrationReviewState(reviewed, reviewed: true));
    } catch (e) {
      emit(
        DemonstrationReviewState(
          demonstration,
          error: ApiException.from(e, L10n.current.demonstrationReviewError).message,
        ),
      );
    }
  }
}
