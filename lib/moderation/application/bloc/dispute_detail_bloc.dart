import 'package:bloc/bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/dispute.dart';
import '../../domain/models/dispute_evidence.dart';
import '../../domain/repositories/moderation_repository.dart';

part 'dispute_detail_event.dart';
part 'dispute_detail_state.dart';

// US35 · Resolución de un certificado sospechoso: el Verificador revisa la evidencia y lo verifica o lo rechaza.
// S3 · Resolución del reporte de una decisión: el senior lo desestima o sanciona al Verificador que decidió.
class DisputeDetailBloc extends Bloc<DisputeDetailEvent, DisputeDetailState> {
  final ModerationRepository moderationRepository;

  DisputeDetailBloc({required this.moderationRepository}) : super(const DisputeDetailLoading()) {
    on<DisputeEvidenceRequested>(_onRequested);
    on<DisputeResolutionSubmitted>(_onSubmitted);
    on<ReportResolutionSubmitted>(_onReportSubmitted);
  }

  Future<void> _onRequested(DisputeEvidenceRequested event, Emitter<DisputeDetailState> emit) async {
    emit(const DisputeDetailLoading());
    try {
      emit(DisputeDetailLoaded(await moderationRepository.getEvidence(event.disputeId)));
    } catch (e) {
      emit(DisputeDetailError(ApiException.from(e, L10n.current.disputeOpenError).message));
    }
  }

  // Cada decisión aplica solo a su tipo de disputa: un reporte no se verifica ni un certificado se sanciona
  Future<void> _onSubmitted(DisputeResolutionSubmitted event, Emitter<DisputeDetailState> emit) => _submit(
        emit,
        report: false,
        outcome: event.verify ? Dispute.upheld : Dispute.overturned,
        rawNotes: event.notes,
      );

  Future<void> _onReportSubmitted(ReportResolutionSubmitted event, Emitter<DisputeDetailState> emit) => _submit(
        emit,
        report: true,
        outcome: event.sanction ? Dispute.sanctioned : Dispute.dismissed,
        rawNotes: event.notes,
      );

  Future<void> _submit(
    Emitter<DisputeDetailState> emit, {
    required bool report,
    required String outcome,
    required String rawNotes,
  }) async {
    final current = state;
    if (current is! DisputeDetailLoaded || current.submitting) return;
    final evidence = current.evidence;
    if (!evidence.dispute.isPending || evidence.dispute.isUserReport != report) return;
    final notes = rawNotes.trim();
    if (notes.isEmpty) {
      emit(DisputeDetailLoaded(evidence, error: L10n.current.observationsRequired));
      return;
    }
    if (notes.length > Dispute.notesMaxLength) {
      emit(DisputeDetailLoaded(evidence, error: L10n.current.observationsTooLong(Dispute.notesMaxLength)));
      return;
    }
    emit(DisputeDetailLoaded(evidence, submitting: true));
    try {
      final resolved = await moderationRepository.resolveDispute(
        evidence.dispute.id,
        outcome: outcome,
        resolutionNotes: notes,
      );
      emit(DisputeResolved(evidence, resolved));
    } catch (e) {
      final error = ApiException.from(e, L10n.current.decisionSubmitError);
      emit(DisputeDetailLoaded(evidence, error: error.message, outdated: error.status == 409));
    }
  }
}
