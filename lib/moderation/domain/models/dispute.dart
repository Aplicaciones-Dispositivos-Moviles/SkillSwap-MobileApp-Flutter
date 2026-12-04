import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';

// DisputeResource: lo que se le asignó al Verificador senior para decidirlo. Puede ser un certificado sospechoso
// o el reporte de un Estudiante sobre la decisión de un Verificador (S3). La revisión es ciega: no trae al Estudiante.
class Dispute {
  final int id;
  final String sourceType; // CertificateReview o SuspiciousCertificate | UserReport
  final int sourceReferenceId; // el certificado en revisión, o el caso reportado
  final String reason; // certificado: reglas que lo hicieron sospechoso, separadas por coma; reporte: el motivo del Estudiante
  final String status; // Pending | Resolved
  final String? outcome; // Upheld (legítimo) | Overturned (fraudulento); null hasta resolverla
  final String? resolutionNotes;
  final bool assignedToSenior;
  final DateTime? assignedAt;
  final DateTime? raisedAt;
  final DateTime? resolvedAt;
  // Solo en los reportes (S3): el caso, quién lo decidió, la decisión y sus notas
  final int? verificationCaseId;
  final int? reportedVerifierUserId;
  final String? reportedDecision; // Approved | Rejected
  final String? reportedNotes;

  const Dispute({
    required this.id,
    required this.sourceType,
    required this.sourceReferenceId,
    required this.reason,
    required this.status,
    required this.outcome,
    required this.resolutionNotes,
    required this.assignedToSenior,
    required this.assignedAt,
    required this.raisedAt,
    required this.resolvedAt,
    this.verificationCaseId,
    this.reportedVerifierUserId,
    this.reportedDecision,
    this.reportedNotes,
  });

  factory Dispute.fromJson(Map<String, dynamic> json) {
    final sourceType = (json['sourceType'] ?? 'CertificateReview') as String;
    final sourceReferenceId = (json['sourceReferenceId'] as num? ?? 0).toInt();
    final report = sourceType == userReport;
    return Dispute(
      id: (json['id'] as num).toInt(),
      sourceType: sourceType,
      sourceReferenceId: sourceReferenceId,
      reason: (json['reason'] ?? '') as String,
      status: (json['status'] ?? 'Pending') as String,
      outcome: json['outcome'] as String?,
      resolutionNotes: json['resolutionNotes'] as String?,
      assignedToSenior: (json['assignedToSenior'] ?? false) as bool,
      assignedAt: parseDate(json['assignedAt']),
      raisedAt: parseDate(json['raisedAt']),
      resolvedAt: parseDate(json['resolvedAt']),
      // En un reporte, el caso reportado es también la referencia de la disputa
      verificationCaseId: (json['verificationCaseId'] as num?)?.toInt() ?? (report ? sourceReferenceId : null),
      reportedVerifierUserId: (json['reportedVerifierUserId'] as num?)?.toInt(),
      reportedDecision: json['reportedDecision'] as String?,
      reportedNotes: (json['reportedNotes'] ?? json['reportedDecisionNotes']) as String?,
    );
  }

  // Las observaciones de la resolución son obligatorias y el backend acepta hasta 2000 caracteres.
  static const notesMaxLength = 2000;

  // Resultados que acepta el backend: Upheld verifica el certificado y Overturned lo rechaza.
  static const upheld = 'Upheld';
  static const overturned = 'Overturned';

  // Resultados de un reporte (S3): Dismissed lo desestima y Sanctioned le resta 25 de confiabilidad al Verificador.
  static const dismissed = 'Dismissed';
  static const sanctioned = 'Sanctioned';

  // Orígenes: el certificado se llamaba CertificateReview y ahora SuspiciousCertificate; los dos se tratan igual.
  static const userReport = 'UserReport';
  static const certificateSources = {'CertificateReview', 'SuspiciousCertificate'};

  bool get isPending => status == 'Pending';
  bool get isUserReport => sourceType == userReport;
  String get caseCode => 'SK-${verificationCaseId ?? sourceReferenceId}';

  // Motivos que el backend detectó, con su texto en el idioma de la app; uno desconocido se muestra tal cual.
  static String? reasonLabel(String reason) => switch (reason) {
        'DuplicateFile' => L10n.current.reasonDuplicateFile,
        'DuplicateCertificateNumber' => L10n.current.reasonDuplicateCertificateNumber,
        'DuplicateVerificationCode' => L10n.current.reasonDuplicateVerificationCode,
        'HolderNameMismatch' => L10n.current.reasonHolderNameMismatch,
        'OcrInconsistencies' => L10n.current.reasonOcrInconsistencies,
        _ => null,
      };

  // El motivo de un reporte es texto libre del Estudiante y se muestra entero
  List<String> get reasons => isUserReport
      ? [if (reason.trim().isNotEmpty) reason.trim()]
      : [
          for (final r in reason.split(','))
            if (r.trim().isNotEmpty) reasonLabel(r.trim()) ?? r.trim(),
        ];

  String get sourceLabel => isUserReport
      ? L10n.current.sourceUserReport
      : (certificateSources.contains(sourceType) ? L10n.current.sourceSuspiciousCertificate : L10n.current.sourceDispute);

  // Cómo quedó, una vez resuelta
  String? get outcomeLabel => switch (outcome) {
        'Upheld' => L10n.current.outcomeVerified,
        'Overturned' => L10n.current.outcomeRejected,
        'Dismissed' => L10n.current.outcomeDismissed,
        'Sanctioned' => L10n.current.outcomeSanctioned,
        _ => null,
      };
}
