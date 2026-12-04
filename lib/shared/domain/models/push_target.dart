// Screen that a push notification opens, from its data map {type, id} sent by the backend.
sealed class PushTarget {
  const PushTarget();

  static const verificationCaseAssigned = 'VERIFICATION_CASE_ASSIGNED';
  static const disputeAssigned = 'DISPUTE_ASSIGNED';
  static const certificateReviewAssigned = 'CERTIFICATE_REVIEW_ASSIGNED';

  // Null for unknown types or an id that is not a number: those notifications open nothing.
  static PushTarget? fromData(Map<String, dynamic> data) {
    final id = int.tryParse('${data['id'] ?? ''}');
    if (id == null) return null;
    return switch (data['type']) {
      verificationCaseAssigned => VerificationCaseTarget(id),
      disputeAssigned => DisputeTarget(id),
      certificateReviewAssigned => CertificateReviewTarget(id),
      _ => null,
    };
  }
}

// A verification case assigned (or reassigned) to the Verifier.
class VerificationCaseTarget extends PushTarget {
  final int caseId;

  const VerificationCaseTarget(this.caseId);
}

// A dispute assigned to the senior Verifier.
class DisputeTarget extends PushTarget {
  final int disputeId;

  const DisputeTarget(this.disputeId);
}

// A suspicious certificate assigned to the senior Verifier. The review is a dispute with source
// CertificateReview, and the app opens it through /api/v1/disputes/{id}/evidence, so the id is the dispute id.
class CertificateReviewTarget extends PushTarget {
  final int disputeId;

  const CertificateReviewTarget(this.disputeId);
}
