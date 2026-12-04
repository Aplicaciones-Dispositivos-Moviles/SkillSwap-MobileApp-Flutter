import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';

// US28/US29 · Demostración final del Estudiante que el Verificador asignado califica viendo su video.
class FinalDemonstration {
  // Desde esta nota (0 a 100) la demostración se aprueba; con menos se rechaza y necesita un comentario.
  static const passingScore = 70;
  static const maxFeedbackLength = 1000;

  final int id;
  final String skillTag;
  final String modality; // AdvancedProject | SupervisedExam
  final DateTime? scheduledAt;
  final String status; // Scheduled | VideoSubmitted | Approved | Rejected | Cancelled
  final bool hasVideo;
  final DateTime? videoSubmittedAt;
  final int? score;
  final String? feedback;
  final DateTime? reviewedAt;

  const FinalDemonstration({
    required this.id,
    required this.skillTag,
    required this.modality,
    required this.status,
    this.scheduledAt,
    this.hasVideo = false,
    this.videoSubmittedAt,
    this.score,
    this.feedback,
    this.reviewedAt,
  });

  factory FinalDemonstration.fromJson(Map<String, dynamic> json) => FinalDemonstration(
    id: json['id'] as int,
    skillTag: json['skillTag'] as String? ?? '',
    modality: json['modality'] as String? ?? '',
    status: json['status'] as String? ?? '',
    scheduledAt: parseDate(json['scheduledAt']),
    hasVideo: json['hasVideo'] as bool? ?? false,
    videoSubmittedAt: parseDate(json['videoSubmittedAt']),
    score: json['score'] as int?,
    feedback: json['feedback'] as String?,
    reviewedAt: parseDate(json['reviewedAt']),
  );

  // Solo se califica cuando el Estudiante ya subió el video
  bool get awaitsReview => status == 'VideoSubmitted';
  bool get isScheduled => status == 'Scheduled';
  bool get isReviewed => status == 'Approved' || status == 'Rejected';
  bool get isApproved => status == 'Approved';

  String get modalityLabel =>
      modality == 'SupervisedExam' ? L10n.current.modalitySupervisedExam : L10n.current.modalityAdvancedProject;
}

// Enlace temporal (firmado) para ver el video; vence a los pocos minutos, por eso se pide cada vez.
class DemonstrationVideo {
  final String url;
  final String? contentType;
  final DateTime? expiresAt;

  const DemonstrationVideo({required this.url, this.contentType, this.expiresAt});

  factory DemonstrationVideo.fromJson(Map<String, dynamic> json) => DemonstrationVideo(
    url: json['url'] as String,
    contentType: json['contentType'] as String?,
    expiresAt: parseDate(json['expiresAt']),
  );
}

// Valida la calificación como el backend: nota de 0 a 100 y comentario obligatorio al rechazar.
// Devuelve el mensaje del error o null si se puede enviar.
String? validateDemonstrationReview(int? score, String feedback) {
  if (score == null || score < 0 || score > 100) return L10n.current.demonstrationScoreInvalid;
  if (score < FinalDemonstration.passingScore && feedback.trim().isEmpty) {
    return L10n.current.demonstrationFeedbackRequired;
  }
  if (feedback.trim().length > FinalDemonstration.maxFeedbackLength) {
    return L10n.current.demonstrationFeedbackTooLong;
  }
  return null;
}
