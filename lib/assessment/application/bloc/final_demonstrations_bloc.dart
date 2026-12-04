import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/final_demonstration.dart';
import '../../domain/repositories/final_demonstration_repository.dart';

// Demostraciones finales asignadas al Verificador, para la sección del inicio.
sealed class FinalDemonstrationsEvent {
  const FinalDemonstrationsEvent();
}

class FinalDemonstrationsRequested extends FinalDemonstrationsEvent {
  const FinalDemonstrationsRequested();
}

sealed class FinalDemonstrationsState {
  const FinalDemonstrationsState();
}

class FinalDemonstrationsLoading extends FinalDemonstrationsState {
  const FinalDemonstrationsLoading();
}

class FinalDemonstrationsLoaded extends FinalDemonstrationsState {
  final List<FinalDemonstration> demonstrations;

  const FinalDemonstrationsLoaded(this.demonstrations);

  // Primero las que esperan calificación, luego las programadas sin video y al final las calificadas.
  // Las canceladas no se muestran.
  List<FinalDemonstration> get visible => [
    ...demonstrations.where((d) => d.awaitsReview),
    ...demonstrations.where((d) => d.isScheduled),
    ...demonstrations.where((d) => d.isReviewed),
  ];

  int get pending => demonstrations.where((d) => d.awaitsReview).length;
}

class FinalDemonstrationsError extends FinalDemonstrationsState {
  final String message;

  const FinalDemonstrationsError(this.message);
}

class FinalDemonstrationsBloc extends Bloc<FinalDemonstrationsEvent, FinalDemonstrationsState> {
  final FinalDemonstrationRepository repository;

  FinalDemonstrationsBloc({required this.repository}) : super(const FinalDemonstrationsLoading()) {
    on<FinalDemonstrationsRequested>(_onRequested);
  }

  Future<void> _onRequested(FinalDemonstrationsRequested event, Emitter<FinalDemonstrationsState> emit) async {
    try {
      emit(FinalDemonstrationsLoaded(await repository.getAssigned()));
    } catch (e) {
      emit(FinalDemonstrationsError(ApiException.from(e, L10n.current.demonstrationsLoadError).message));
    }
  }
}
