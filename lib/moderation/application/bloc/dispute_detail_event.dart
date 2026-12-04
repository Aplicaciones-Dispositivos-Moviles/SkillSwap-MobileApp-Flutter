part of 'dispute_detail_bloc.dart';

sealed class DisputeDetailEvent {
  const DisputeDetailEvent();
}

class DisputeEvidenceRequested extends DisputeDetailEvent {
  final int disputeId;

  const DisputeEvidenceRequested(this.disputeId);
}

// [verify] true verifica el certificado (Upheld); false lo rechaza (Overturned).
class DisputeResolutionSubmitted extends DisputeDetailEvent {
  final bool verify;
  final String notes;

  const DisputeResolutionSubmitted({required this.verify, required this.notes});
}

// S3 · Resolución del reporte de un Estudiante: [sanction] true sanciona al Verificador (Sanctioned, −25 de
// confiabilidad); false desestima el reporte (Dismissed).
class ReportResolutionSubmitted extends DisputeDetailEvent {
  final bool sanction;
  final String notes;

  const ReportResolutionSubmitted({required this.sanction, required this.notes});
}
