import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';
import 'dispute.dart';

// CertificateEvidenceResource: el certificado en revisión, como lo ve el Verificador (sin su dueño).
class CertificateEvidence {
  final int id;
  final String holderName; // titular que leyó el OCR; vacío si no lo leyó
  final String institutionName;
  final String courseName;
  final DateTime? issueDate;
  final String certificateNumber;
  final String verificationCode;
  final String verificationUrl;
  final String status; // Suspicious mientras espera; luego Verified o Rejected
  final String riskLevel; // LowRisk | Review | HighRisk
  final bool holderNameMismatch; // el titular no es el nombre registrado del dueño
  final String holderNameComparison; // Match | Mismatch | NotComparable
  final DateTime? createdAt;
  final String? fileUrl; // enlace temporal al archivo; vence a los 15 minutos

  const CertificateEvidence({
    required this.id,
    required this.holderName,
    required this.institutionName,
    required this.courseName,
    required this.issueDate,
    required this.certificateNumber,
    required this.verificationCode,
    required this.verificationUrl,
    required this.status,
    required this.riskLevel,
    required this.holderNameMismatch,
    required this.holderNameComparison,
    required this.createdAt,
    required this.fileUrl,
  });

  static const holderMatch = 'Match';
  static const holderMismatch = 'Mismatch';
  static const holderNotComparable = 'NotComparable';

  factory CertificateEvidence.fromJson(Map<String, dynamic> json) {
    final mismatch = (json['holderNameMismatch'] ?? false) as bool;
    return CertificateEvidence(
      id: (json['id'] as num).toInt(),
      holderName: (json['holderName'] ?? '') as String,
      institutionName: (json['institutionName'] ?? '') as String,
      courseName: (json['courseName'] ?? '') as String,
      issueDate: parseDate(json['issueDate']),
      certificateNumber: (json['certificateNumber'] ?? '') as String,
      verificationCode: (json['verificationCode'] ?? '') as String,
      verificationUrl: (json['verificationUrl'] ?? '') as String,
      status: (json['status'] ?? 'Suspicious') as String,
      riskLevel: (json['riskLevel'] ?? 'Review') as String,
      holderNameMismatch: mismatch,
      // Un backend sin el campo nuevo no dice si se pudo comparar: sin alerta se trata como no comparable
      holderNameComparison: (json['holderNameComparison'] as String?) ?? (mismatch ? holderMismatch : holderNotComparable),
      createdAt: parseDate(json['createdAt']),
      fileUrl: json['fileUrl'] as String?,
    );
  }

  String get riskLabel => switch (riskLevel) {
        'LowRisk' => L10n.current.riskLow,
        'HighRisk' => L10n.current.riskHigh,
        _ => L10n.current.riskNeedsReview,
      };

  // dd/MM/yyyy; la fecha de emisión no trae hora
  String get issueDateLabel => shortDay(issueDate);

  // Datos que el OCR no pudo leer, para decírselo al revisor en lugar de mostrar un guion
  List<String> get unreadFields {
    final l10n = L10n.current;
    return [
      if (holderName.trim().isEmpty) l10n.unreadHolder,
      if (institutionName.trim().isEmpty) l10n.unreadInstitution,
      if (courseName.trim().isEmpty) l10n.unreadCourse,
      if (issueDate == null) l10n.unreadIssueDate,
      if (certificateNumber.trim().isEmpty) l10n.unreadCertificateNumber,
      if (verificationCode.trim().isEmpty) l10n.unreadVerificationCode,
    ];
  }

  bool get holderUnread => holderName.trim().isEmpty;
}

// CertificateMatchResource: un certificado que otra cuenta ya registró y que coincide con el que se revisa.
// Revisión ciega: no trae nada de la cuenta que lo registró.
class CertificateMatch {
  final int certificateId;
  final List<String> matchedBy; // DuplicateFile | DuplicateCertificateNumber | DuplicateVerificationCode
  final String? holderName;
  final String? institutionName;
  final String? courseName;
  final DateTime? issueDate;
  final String? certificateNumber;
  final String? verificationCode;
  final String status; // Unverified | Suspicious | Verified | Rejected
  final DateTime? createdAt;
  final String? fileUrl; // enlace temporal (15 minutos); null si no se pudo firmar

  const CertificateMatch({
    required this.certificateId,
    required this.matchedBy,
    required this.holderName,
    required this.institutionName,
    required this.courseName,
    required this.issueDate,
    required this.certificateNumber,
    required this.verificationCode,
    required this.status,
    required this.createdAt,
    required this.fileUrl,
  });

  factory CertificateMatch.fromJson(Map<String, dynamic> json) => CertificateMatch(
        certificateId: (json['certificateId'] as num).toInt(),
        matchedBy: [for (final m in (json['matchedBy'] as List? ?? const [])) m as String],
        holderName: json['holderName'] as String?,
        institutionName: json['institutionName'] as String?,
        courseName: json['courseName'] as String?,
        issueDate: parseDate(json['issueDate']),
        certificateNumber: json['certificateNumber'] as String?,
        verificationCode: json['verificationCode'] as String?,
        status: (json['status'] ?? 'Unverified') as String,
        createdAt: parseDate(json['createdAt']),
        fileUrl: json['fileUrl'] as String?,
      );

  static String? matchLabel(String matchedBy) => switch (matchedBy) {
        'DuplicateFile' => L10n.current.matchSameFile,
        'DuplicateCertificateNumber' => L10n.current.matchSameCertificateNumber,
        'DuplicateVerificationCode' => L10n.current.matchSameVerificationCode,
        _ => null,
      };

  List<String> get matchedByLabels => [for (final m in matchedBy) matchLabel(m) ?? m];

  String get statusLabel => switch (status) {
        'Verified' => L10n.current.certStatusVerified,
        'Rejected' => L10n.current.certStatusRejected,
        'Suspicious' => L10n.current.certStatusSuspicious,
        _ => L10n.current.certStatusUnverified,
      };

  bool get hasFile => (fileUrl ?? '').isNotEmpty;
}

// DisputeEvidenceResource: la disputa con el certificado que hay que decidir y los que coinciden con él.
class DisputeEvidence {
  final Dispute dispute;
  final CertificateEvidence? certificate; // null si el certificado ya no existe
  final List<CertificateMatch> matches; // de otras cuentas, del más antiguo al más reciente (máximo 5)

  const DisputeEvidence({required this.dispute, required this.certificate, this.matches = const []});

  factory DisputeEvidence.fromJson(Map<String, dynamic> json) => DisputeEvidence(
        dispute: Dispute.fromJson(json['dispute'] as Map<String, dynamic>),
        certificate: json['certificate'] == null
            ? null
            : CertificateEvidence.fromJson(json['certificate'] as Map<String, dynamic>),
        matches: [
          for (final m in (json['matches'] as List? ?? const [])) CertificateMatch.fromJson(m as Map<String, dynamic>),
        ],
      );
}
