// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SkillSwap Verifier';

  @override
  String get verifierRole => 'Verifier';

  @override
  String verifierWithRank(String rank) {
    return 'Verifier · $rank rank';
  }

  @override
  String get logoSemantics => 'SkillSwap logo';

  @override
  String get loading => 'Loading';

  @override
  String get cancel => 'Cancel';

  @override
  String get retry => 'Retry';

  @override
  String get gotIt => 'Got it';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get approve => 'Approve';

  @override
  String get reject => 'Reject';

  @override
  String get approved => 'Approved';

  @override
  String get rejected => 'Rejected';

  @override
  String get justificationLabel => 'Justification';

  @override
  String get justificationRequired => 'Write the justification';

  @override
  String justificationTooLong(int max) {
    return 'The justification cannot exceed $max characters';
  }

  @override
  String get seniorOnlyTitle => 'Senior Verifiers only';

  @override
  String get serverTimeout => 'The server took too long to respond';

  @override
  String get serverUnreachable => 'Could not connect to the server';

  @override
  String get navCases => 'Cases';

  @override
  String get navMetrics => 'Metrics';

  @override
  String pendingCasesTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending cases',
      one: '1 pending case',
    );
    return '$_temp0';
  }

  @override
  String get loginTagline =>
      'Review cases and look after the platform\'s quality';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get usernameLabel => 'Username';

  @override
  String get passwordLabel => 'Password';

  @override
  String get showPassword => 'Show';

  @override
  String get hidePassword => 'Hide';

  @override
  String get showPasswordSemantics => 'Show password';

  @override
  String get hidePasswordSemantics => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get serverWakingUp => 'It may take a while if the server was asleep';

  @override
  String get enterCredentials => 'Enter your username and password';

  @override
  String get signInError => 'Could not sign in';

  @override
  String get sessionExpired => 'Your session expired. Sign in again';

  @override
  String get wrongCredentials => 'Wrong username or password';

  @override
  String get verifyEmailFirst =>
      'Verify your institutional email before signing in';

  @override
  String get signOut => 'Sign out';

  @override
  String greeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get checkAgain => 'Check again';

  @override
  String get casesLoadError => 'Could not load your cases';

  @override
  String get assignedCases => 'Assigned cases';

  @override
  String pendingCount(int count) {
    return '$count pending';
  }

  @override
  String get noAssignedCases =>
      'You have no assigned cases for now. We will let you know when one arrives.';

  @override
  String get availabilitySuspended => 'Suspended';

  @override
  String get availabilityAvailable => 'Available for cases';

  @override
  String get availabilityPaused => 'Paused';

  @override
  String get openAvailabilityHint => 'open your availability';

  @override
  String get reliability => 'Reliability';

  @override
  String get resolvedCases => 'Resolved';

  @override
  String anonymousStudentCase(String code) {
    return '$code · Anonymous Student';
  }

  @override
  String get openCaseHint => 'open the case';

  @override
  String get caseTypeMiniProject => 'Mini project';

  @override
  String get caseTypeAppeal => 'Appeal';

  @override
  String get caseTypeFailedQuiz => 'Failed quiz';

  @override
  String get dueOverdue => 'Overdue';

  @override
  String dueInMinutes(int minutes) {
    return 'Due in $minutes min';
  }

  @override
  String dueInHours(int hours) {
    return 'Due in $hours h';
  }

  @override
  String dueInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Due in $days days',
      one: 'Due in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get verifierProfileLoadError => 'Could not load your Verifier profile';

  @override
  String get availabilityUpdateError => 'Could not update your availability';

  @override
  String get availabilityTitle => 'Availability';

  @override
  String get profileLoadError => 'Could not load your profile';

  @override
  String get availabilitySuspendedSubtitle =>
      'Suspended: you are not assigned new cases';

  @override
  String get availabilityActiveSubtitle =>
      'You are in the case assignment process';

  @override
  String get availabilityPausedSubtitle =>
      'Paused: you are not assigned new cases';

  @override
  String get availabilitySuspendedNotice =>
      'Your Verifier account is suspended, so you cannot change your availability.';

  @override
  String get receiveNewCases => 'Receive new cases';

  @override
  String get availabilityOnHelp =>
      'When you turn it on, you join the assignment process and receive cases for the skills you are enabled for.';

  @override
  String get availabilityOffHelp =>
      'When you pause it, you stop receiving new cases. The ones already assigned to you are kept.';

  @override
  String get reviewedSkills => 'Skills you review';

  @override
  String get noEnabledSkills => 'You have no enabled skills yet.';

  @override
  String get approveCaseQuestion => 'Approve this case?';

  @override
  String get rejectCaseQuestion => 'Reject this case?';

  @override
  String get approveCaseWarning => 'The Student\'s node will be completed.';

  @override
  String get rejectCaseWarning =>
      'The Student will see your rubric notes and can appeal once.';

  @override
  String get caseApproved => 'Case approved';

  @override
  String get caseRejected => 'Case rejected';

  @override
  String get caseDecisionRecorded =>
      'We recorded your decision. The case\'s SkillCredits are credited to your wallet.';

  @override
  String get caseOpenError => 'Could not open the case';

  @override
  String caseTitle(String code) {
    return 'Case $code';
  }

  @override
  String get appealedByStudent => 'Appealed by the Student';

  @override
  String get failedQuestions => 'Questions they failed';

  @override
  String get evaluationRubric => 'Evaluation rubric';

  @override
  String ratedCount(int rated, int total) {
    return '$rated of $total rated';
  }

  @override
  String get commentForStudent => 'Comment for the Student';

  @override
  String get commentHint => 'What they did well and what they should reinforce';

  @override
  String get rubricSuggestsApproval =>
      'According to the rubric, the case meets the bar to be approved.';

  @override
  String get rubricSuggestsRejection =>
      'According to the rubric, some criteria are below expectations.';

  @override
  String get sending => 'Sending…';

  @override
  String get approveCase => 'Approve case';

  @override
  String get studentEvidence => 'STUDENT EVIDENCE';

  @override
  String get noEvidenceLink => 'The Student did not attach a link.';

  @override
  String openEvidenceSemantics(String url) {
    return 'Open the Student\'s evidence: $url';
  }

  @override
  String attemptSummary(int score, int total) {
    return 'Scored $score/$total on the quiz. That is why the case needs your review.';
  }

  @override
  String attemptSummaryWeak(int score, int total, String subTopic) {
    return 'Scored $score/$total on the quiz; their weakest sub-topic is \"$subTopic\". That is why the case needs your review.';
  }

  @override
  String answeredWith(String answer) {
    return 'Answered: $answer';
  }

  @override
  String get rubricInsufficient => 'Insufficient';

  @override
  String get rubricBasic => 'Basic';

  @override
  String get rubricGood => 'Good';

  @override
  String get rubricExcellent => 'Excellent';

  @override
  String get criterionFunctionality => 'Functionality';

  @override
  String get criterionFunctionalityHint =>
      'The repository runs and solves the assignment';

  @override
  String get criterionSkillUse => 'Use of the skill';

  @override
  String get criterionSkillUseHint =>
      'Correctly applies the node\'s techniques';

  @override
  String get criterionCodeQuality => 'Code quality';

  @override
  String get criterionCodeQualityHint =>
      'Tidy, readable code without duplication';

  @override
  String get criterionCommunication => 'Communication';

  @override
  String get criterionCommunicationHint =>
      'Clear README with the steps and the findings';

  @override
  String get criterionWeakSubTopic => 'Mastery of the weak sub-topic';

  @override
  String get criterionWeakSubTopicHint =>
      'Understands the topic where they failed the most';

  @override
  String get criterionConceptual => 'Conceptual understanding';

  @override
  String get criterionConceptualHint =>
      'Explains why their answer is or is not correct';

  @override
  String get criterionPractical => 'Practical application';

  @override
  String get criterionPracticalHint => 'Can apply the skill in a real case';

  @override
  String rubricNotesComment(String comment) {
    return 'Comment: $comment';
  }

  @override
  String get rateRubricFirst => 'Rate the rubric before deciding';

  @override
  String get decisionSubmitError => 'Could not record your decision';

  @override
  String get caseAlreadyResolved => 'This case was already resolved';

  @override
  String reevaluateSkill(String skill) {
    return 'Reevaluate $skill';
  }

  @override
  String get reevaluateDescription =>
      'The Student will have to demonstrate the skill again. Tell us why you doubt the result.';

  @override
  String get orderAction => 'Order';

  @override
  String get reevaluateResults => 'Reevaluate results';

  @override
  String get reevaluationForbiddenMessage =>
      'Results are reevaluated by a senior Verifier.';

  @override
  String get resultsLoadError => 'Could not load the results';

  @override
  String get reevaluationIntro =>
      'Approved results from other Students, from newest to oldest. If you doubt one, the Student will have to demonstrate the skill again.';

  @override
  String get noResultsToReevaluate =>
      'There are no results to reevaluate for now.';

  @override
  String approvedBy(String name) {
    return 'Approved by $name';
  }

  @override
  String get orderReevaluation => 'Order reevaluation';

  @override
  String get kindMiniProjectApproved => 'Approved mini project';

  @override
  String get kindQuizApprovedWithReview => 'Quiz approved after review';

  @override
  String get kindQuizApproved => 'Approved quiz';

  @override
  String get reevaluationJustificationRequired =>
      'Write the justification for the reevaluation';

  @override
  String get reevaluationOrdered => 'Reevaluation ordered';

  @override
  String get reevaluationOrderError => 'Could not order the reevaluation';

  @override
  String get reviewDeadlineTitle => 'Activity deadline';

  @override
  String get deadlineShortLoadError => 'Could not load the deadline';

  @override
  String get deadlineIntro =>
      'Set how long the cases of each plan take to be resolved. It applies to cases opened from now on; if a case expires, it goes to another Verifier.';

  @override
  String get premiumHoursLabel => 'Monthly plan · hours';

  @override
  String premiumHoursHelper(int max) {
    return 'From 1 to $max hours';
  }

  @override
  String get freeDaysLabel => 'Free plan · business days';

  @override
  String freeDaysHelper(int max) {
    return 'From 1 to $max business days (Monday to Friday)';
  }

  @override
  String get saveDeadline => 'Save deadline';

  @override
  String currentDeadlineBySenior(String amount, String date) {
    return 'Current deadline: $amount · set by a senior Verifier on $date';
  }

  @override
  String currentDeadlineDefault(String amount) {
    return 'Current deadline: $amount · the plan\'s default';
  }

  @override
  String get deadlineLoadError => 'Could not load the activity deadline';

  @override
  String get deadlineSaveError => 'Could not save the activity deadline';

  @override
  String get deadlineSaved => 'Activity deadline saved';

  @override
  String premiumHoursRange(int max) {
    return 'Monthly plan hours go from 1 to $max';
  }

  @override
  String freeDaysRange(int max) {
    return 'Free plan business days go from 1 to $max';
  }

  @override
  String get planMonthly => 'Monthly plan';

  @override
  String get planFree => 'Free plan';

  @override
  String hoursAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String businessDaysAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count business days',
      one: '1 business day',
    );
    return '$_temp0';
  }

  @override
  String get pendingDisputes => 'Pending disputes';

  @override
  String get enabledVerifiersOnlyTitle => 'Enabled Verifiers only';

  @override
  String get disputesForbiddenMessage =>
      'Disputes are reviewed by an enabled Verifier.';

  @override
  String get disputesLoadError => 'Could not load the disputes';

  @override
  String get disputesIntro =>
      'Suspicious certificates and reported decisions you have to decide on. The review is blind: you do not see who the Student is.';

  @override
  String get filterPending => 'Pending';

  @override
  String get filterResolved => 'Resolved';

  @override
  String get noResolvedDisputes => 'You have not resolved any dispute yet.';

  @override
  String get noPendingDisputes => 'You have no pending disputes.';

  @override
  String get disputePending => 'Pending';

  @override
  String openedOn(String date) {
    return 'Opened on $date';
  }

  @override
  String resolvedOn(String date) {
    return 'Resolved on $date';
  }

  @override
  String get whySuspicious => 'Why it is suspicious';

  @override
  String get yourObservations => 'Your observations';

  @override
  String get openDisputeHint => 'open the dispute';

  @override
  String get sourceSuspiciousCertificate => 'Suspicious certificate';

  @override
  String get sourceDispute => 'Dispute';

  @override
  String get outcomeVerified => 'Certificate verified';

  @override
  String get outcomeRejected => 'Certificate rejected';

  @override
  String get reasonDuplicateFile =>
      'This file is identical to one already registered by another Student';

  @override
  String get reasonDuplicateCertificateNumber =>
      'The certificate number was already registered by another Student';

  @override
  String get reasonDuplicateVerificationCode =>
      'The verification code was already registered by another Student';

  @override
  String get reasonHolderNameMismatch =>
      'The certificate holder does not match the account\'s real name';

  @override
  String get reasonOcrInconsistencies =>
      'The OCR could not read all the certificate data';

  @override
  String get verifyCertificateQuestion => 'Verify this certificate?';

  @override
  String get rejectCertificateQuestion => 'Reject this certificate?';

  @override
  String get verifyCertificateWarning =>
      'The certificate will be verified and will count as a demonstrated skill. This cannot be undone. Write your observations.';

  @override
  String get rejectCertificateWarning =>
      'The certificate will be rejected. This cannot be undone. Write your observations.';

  @override
  String get verifyAction => 'Verify';

  @override
  String get disputeDecisionRecorded =>
      'We recorded your decision and saved your observations.';

  @override
  String get disputeOpenError => 'Could not open the dispute';

  @override
  String get blindReview =>
      'The review is blind: you do not see who owns the certificate.';

  @override
  String get certificateSection => 'Certificate';

  @override
  String get certificateGone =>
      'The certificate no longer exists, so there is no evidence to review.';

  @override
  String get verifyCertificate => 'Verify certificate';

  @override
  String get rejectCertificate => 'Reject certificate';

  @override
  String get certificateUnderReview => 'Certificate under review';

  @override
  String get fieldInstitution => 'Institution';

  @override
  String get fieldHolderOcr => 'Holder read by the OCR';

  @override
  String get fieldIssueDate => 'Issue date';

  @override
  String get fieldCertificateNumber => 'Certificate No.';

  @override
  String get fieldVerificationCode => 'Verification code';

  @override
  String get fieldRegisteredOn => 'Registered on';

  @override
  String get openOfficialVerification => 'Open the official verification';

  @override
  String get viewCertificateFile => 'View certificate file';

  @override
  String get couldNotRead => 'Could not be read';

  @override
  String get yourDecision => 'Your decision';

  @override
  String get disputeResolved => 'Resolved';

  @override
  String ocrUnread(String fields) {
    return 'The OCR could not read: $fields.';
  }

  @override
  String get holderUnreadHint =>
      'Check in the file that the holder\'s name is consistent.';

  @override
  String get holderMatch => 'The holder matches the registered name';

  @override
  String get holderMismatch => 'The holder does not match the registered name';

  @override
  String get holderNotComparable =>
      'The holder could not be compared with the account';

  @override
  String get alreadyRegisteredCertificates => 'Already registered certificates';

  @override
  String get matchesIntro =>
      'Other accounts already registered these certificates. Open them and compare them with the one you are reviewing.';

  @override
  String certificateWithId(int id) {
    return 'Certificate #$id';
  }

  @override
  String get fileNotAvailable => 'File not available';

  @override
  String get riskLow => 'Low risk';

  @override
  String get riskHigh => 'High risk';

  @override
  String get riskNeedsReview => 'Needs review';

  @override
  String get unreadHolder => 'holder';

  @override
  String get unreadInstitution => 'institution';

  @override
  String get unreadCourse => 'course';

  @override
  String get unreadIssueDate => 'issue date';

  @override
  String get unreadCertificateNumber => 'certificate number';

  @override
  String get unreadVerificationCode => 'verification code';

  @override
  String get matchSameFile => 'Same file';

  @override
  String get matchSameCertificateNumber => 'Same certificate number';

  @override
  String get matchSameVerificationCode => 'Same verification code';

  @override
  String get certStatusVerified => 'Verified';

  @override
  String get certStatusRejected => 'Rejected';

  @override
  String get certStatusSuspicious => 'Suspicious';

  @override
  String get certStatusUnverified => 'Unverified';

  @override
  String get observationsRequired => 'Write your observations before deciding';

  @override
  String observationsTooLong(int max) {
    return 'The observations cannot exceed $max characters';
  }

  @override
  String get shareAchievement => 'Share achievement';

  @override
  String get noCredentialTitle => 'You do not have a credential yet';

  @override
  String get noCredentialMessage =>
      'Complete a skill path and become a Verifier to share your achievement.';

  @override
  String get credentialPrepareError => 'Could not prepare your credential';

  @override
  String get linkCopied => 'Link copied';

  @override
  String shareSubject(String skill) {
    return 'My verified credential: $skill';
  }

  @override
  String get shareHeadline => 'Share your verifiable credential';

  @override
  String get shareSubheadline =>
      'It includes a public link so anyone can check your experience.';

  @override
  String get postPreview => 'POST PREVIEW';

  @override
  String get verifiedCredential => 'VERIFIED CREDENTIAL';

  @override
  String credentialStats(String cases, String rating, int balance) {
    return '$cases · $rating / 5 · $balance SkillCredits';
  }

  @override
  String get skillsToHighlight => 'Skills to highlight';

  @override
  String get copyPublicLink => 'Copy public link';

  @override
  String get shareOnLinkedIn => 'Share on LinkedIn';

  @override
  String get linkGenerateError => 'Could not generate the link';

  @override
  String get publicLinkError => 'Could not generate the public link';

  @override
  String get skillNotVerified => 'That skill is not verified yet';

  @override
  String get credentialsLoadError => 'Could not load your credentials';

  @override
  String get walletLoadError => 'Could not load your wallet';

  @override
  String get transactionsLoadError => 'Could not load your transactions';

  @override
  String get transactionsTitle => 'Transactions';

  @override
  String get noTransactions =>
      'You have no transactions yet. You earn SkillCredits by resolving cases.';

  @override
  String get availableBalance => 'AVAILABLE BALANCE';

  @override
  String get benefitsStore => 'Benefits store';

  @override
  String get txRedeemGeneric => 'SkillCredits redemption';

  @override
  String txRedeem(String benefit) {
    return 'Redemption: $benefit';
  }

  @override
  String txCaseResolved(String code) {
    return 'Case $code resolved';
  }

  @override
  String get txDemonstrationReviewed => 'Final demonstration reviewed';

  @override
  String get txEarned => 'SkillCredits earned';

  @override
  String get txCreditSemantics => 'Credit';

  @override
  String get txDebitSemantics => 'Debit';

  @override
  String redeemBenefit(String benefit) {
    return 'Redeem $benefit';
  }

  @override
  String redeemCostNotice(int cost, int remaining) {
    return '$cost SkillCredits will be deducted from your balance; you will have $remaining left.';
  }

  @override
  String get deviceConfirmNotice =>
      'To continue, we will confirm your identity with the device.';

  @override
  String get redeemAction => 'Redeem';

  @override
  String get balanceLoadError => 'Could not load your balance';

  @override
  String get yourBalance => 'Your balance';

  @override
  String get alreadyRedeemed => 'Already redeemed';

  @override
  String missingCredits(int count) {
    return 'You need $count more SkillCredits';
  }

  @override
  String get benefitBadgeTitle => 'Badge';

  @override
  String get benefitBadgeDescription =>
      'Badge on your Verifier profile. It can be redeemed only once.';

  @override
  String get benefitBadgeSuccess => 'Badge redeemed. It is yours now.';

  @override
  String get benefitCertificateTitle => 'Contribution certificate';

  @override
  String get benefitCertificateDescription =>
      'Exportable certificate that accredits your work as a Verifier.';

  @override
  String get benefitCertificateSuccess =>
      'Redemption registered. Certificate delivery is not available in this version yet.';

  @override
  String get benefitCertificateConfirmNote =>
      'Certificate delivery is not available in this version yet.';

  @override
  String get benefitAdvancedPathTitle => 'Advanced path';

  @override
  String get benefitAdvancedPathDescription =>
      'Unlocks an advanced path that does not count toward your plan\'s limits.';

  @override
  String get benefitAdvancedPathSuccess =>
      'Advanced path unlocked. It is now available in your account.';

  @override
  String get benefitSponsoredTitle => 'Sponsored certification';

  @override
  String get benefitSponsoredDescription =>
      'Covers the cost or the right to take the exam of an external certification. It does not guarantee passing it; Innovify delivers it to you manually.';

  @override
  String get benefitSponsoredSuccess =>
      'Redemption registered. Innovify will deliver the certification to you manually.';

  @override
  String confirmIdentityReason(String benefit) {
    return 'Confirm your identity to redeem $benefit';
  }

  @override
  String get identityCheckFailed =>
      'Could not confirm your identity. Try again.';

  @override
  String get screenLockRequired =>
      'Set up a screen lock (fingerprint, PIN or pattern) on your device to redeem.';

  @override
  String get identityNotConfirmed =>
      'Your identity was not confirmed, so the redemption was not made.';

  @override
  String get redeemError => 'Could not redeem the benefit';

  @override
  String get metricsForbiddenMessage =>
      'Platform metrics are consulted by a senior Verifier.';

  @override
  String get metricsLoadError => 'Could not load the metrics';

  @override
  String get mostDemandedSkills => 'Most demanded skills';

  @override
  String get pathsPerSkill => 'Paths per skill';

  @override
  String get noPathsInPeriod => 'There are no paths in this period yet.';

  @override
  String get approvalRateBySkill => 'Approval rate by skill';

  @override
  String approvalRateSubtitle(int goal) {
    return 'Passed quiz attempts · the dashed line marks the $goal% goal';
  }

  @override
  String get notEnoughAttempts =>
      'There are not enough attempts in this period yet.';

  @override
  String get topVerifiers => 'Best performing Verifiers';

  @override
  String get noVerifiersWithCases =>
      'There are no Verifiers with resolved cases yet.';

  @override
  String get superviseVerifiers => 'Supervise Verifiers';

  @override
  String lastDays(int days) {
    return 'Last $days days';
  }

  @override
  String get periodSemantics => 'Period';

  @override
  String reliabilityScore(int score) {
    return 'Reliability $score/100';
  }

  @override
  String casesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cases',
      one: '1 case',
    );
    return '$_temp0';
  }

  @override
  String onTimePercent(int percent) {
    return '$percent% on time';
  }

  @override
  String verifierFallbackName(int id) {
    return 'Verifier #$id';
  }

  @override
  String rankPosition(int position) {
    return 'Position $position';
  }

  @override
  String get reliabilityLoadError => 'Could not load your reliability';

  @override
  String get demandLoadError => 'Could not load the skill demand';

  @override
  String get approvalRateLoadError => 'Could not load the approval rate';

  @override
  String get verifiersPerformanceLoadError =>
      'Could not load the Verifiers\' performance';

  @override
  String get rankGold => 'Gold';

  @override
  String get rankSilver => 'Silver';

  @override
  String get rankBronze => 'Bronze';

  @override
  String rankLabel(String rank) {
    return '$rank rank';
  }

  @override
  String suspendVerifier(String name) {
    return 'Suspend $name';
  }

  @override
  String get suspendDescription =>
      'They will stop receiving new cases until you reinstate them.';

  @override
  String get suspendAction => 'Suspend';

  @override
  String reinstateVerifier(String name) {
    return 'Reinstate $name';
  }

  @override
  String get reinstateDescription => 'They will receive new cases again.';

  @override
  String get reinstateAction => 'Reinstate';

  @override
  String get supervisionForbiddenMessage =>
      'Verifiers are supervised by a senior Verifier.';

  @override
  String get verifiersLoadError => 'Could not load the Verifiers';

  @override
  String supervisionIntro(int threshold) {
    return 'Sorted from lowest to highest reliability. Only Verifiers below $threshold/100 can be suspended.';
  }

  @override
  String get noOtherVerifiers => 'There are no other Verifiers yet.';

  @override
  String cannotSuspend(int threshold) {
    return 'Cannot be suspended: their reliability is $threshold or higher.';
  }

  @override
  String get suspensionJustificationRequired =>
      'Write the justification for the suspension';

  @override
  String get verifierSuspended => 'Verifier suspended';

  @override
  String get verifierSuspendError => 'Could not suspend the Verifier';

  @override
  String get verifierReinstated => 'Verifier reinstated';

  @override
  String get verifierReinstateError => 'Could not reinstate the Verifier';

  @override
  String get openNotification => 'Open';

  @override
  String get finalDemonstrations => 'Final demonstrations';

  @override
  String toReviewCount(int count) {
    return '$count to review';
  }

  @override
  String get videoToReview => 'Video to review';

  @override
  String get waitingVideo => 'Waiting for the video';

  @override
  String get openDemonstrationHint => 'open the final demonstration';

  @override
  String get finalDemonstrationTitle => 'Final demonstration';

  @override
  String get modalityAdvancedProject => 'Advanced project';

  @override
  String get modalitySupervisedExam => 'Supervised exam';

  @override
  String scheduledFor(String date) {
    return 'Scheduled for $date';
  }

  @override
  String get demonstrationVideoTitle => 'Student\'s video';

  @override
  String videoSubmittedOn(String date) {
    return 'Submitted on $date';
  }

  @override
  String get demonstrationNoVideoYet =>
      'The Student has not submitted the video yet.';

  @override
  String get watchVideo => 'Watch video';

  @override
  String get demonstrationWaitingVideo =>
      'You can score it once the Student submits the video.';

  @override
  String get demonstrationScoreTitle => 'Score';

  @override
  String get demonstrationScoreLabel => 'Score (0 to 100)';

  @override
  String demonstrationPassingHint(int score) {
    return '$score or more approves the demonstration';
  }

  @override
  String get demonstrationWillApprove =>
      'With this score the demonstration is approved';

  @override
  String get demonstrationWillReject =>
      'With this score the demonstration is rejected: explain why in the comment';

  @override
  String get demonstrationFeedbackHint =>
      'What they did well and what they should improve';

  @override
  String get demonstrationSubmitReview => 'Submit score';

  @override
  String demonstrationReviewQuestion(int score) {
    return 'Submit a score of $score?';
  }

  @override
  String get demonstrationApproveWarning =>
      'The demonstration will be approved. You cannot change the score afterwards.';

  @override
  String get demonstrationRejectWarning =>
      'The demonstration will be rejected. You cannot change the score afterwards.';

  @override
  String get demonstrationApproved => 'Demonstration approved';

  @override
  String get demonstrationRejected => 'Demonstration rejected';

  @override
  String get demonstrationReviewRecorded =>
      'Your score was recorded and the Student will see it.';

  @override
  String demonstrationScoreValue(int score) {
    return 'Score: $score/100';
  }

  @override
  String get demonstrationScoreInvalid => 'Enter a score from 0 to 100.';

  @override
  String get demonstrationFeedbackRequired =>
      'Add a comment to explain why you reject the demonstration.';

  @override
  String get demonstrationFeedbackTooLong =>
      'The comment can have up to 1000 characters.';

  @override
  String get demonstrationsLoadError =>
      'Could not load your final demonstrations';

  @override
  String get demonstrationVideoError => 'Could not open the video';

  @override
  String get demonstrationReviewError => 'Could not submit the score';

  @override
  String get demonstrationAlreadyReviewed =>
      'This demonstration was already scored';

  @override
  String get linkOpenError => 'Could not open the link';

  @override
  String get certificateFileTitle => 'Certificate file';

  @override
  String get fileOpenError => 'Could not open the file';

  @override
  String get fileLinkExpired =>
      'The link may have expired. Go back and open it again.';

  @override
  String pageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get playVideo => 'Play';

  @override
  String get pauseVideo => 'Pause';

  @override
  String skillsSummary(String first, int count) {
    return '$first · +$count more';
  }

  @override
  String get accountMenu => 'Account';

  @override
  String get creditsNote =>
      'SkillCredits can\'t be bought or transferred: you earn them by resolving cases.';

  @override
  String get seeAll => 'See all';

  @override
  String rankTitle(String rank) {
    return '$rank rank';
  }

  @override
  String moreSkills(int count) {
    return ' · +$count more';
  }

  @override
  String get sourceUserReport => 'Student report';

  @override
  String reportOnCase(String code) {
    return 'Report on case $code';
  }

  @override
  String get reportIntro =>
      'A Student reported a Verifier\'s decision. Check the case and decide whether it deserves a sanction.';

  @override
  String get reportedCase => 'Reported case';

  @override
  String get reportedDecisionLabel => 'Reported decision';

  @override
  String get reportedNotesLabel => 'Verifier\'s notes';

  @override
  String get noReportedNotes => 'The Verifier left no notes.';

  @override
  String get studentReason => 'Student\'s reason';

  @override
  String get dismissReport => 'Dismiss';

  @override
  String get sanctionVerifier => 'Sanction';

  @override
  String get dismissReportQuestion => 'Dismiss the report?';

  @override
  String get dismissReportWarning =>
      'The report is closed and the Verifier keeps their reliability. Write your observations.';

  @override
  String get sanctionVerifierQuestion => 'Sanction the Verifier?';

  @override
  String get sanctionVerifierWarning =>
      'The Verifier who decided the case loses 25 reliability points. This cannot be undone. Write your observations.';

  @override
  String get sanctionHint =>
      'Sanctioning subtracts 25 reliability points from the Verifier.';

  @override
  String get outcomeDismissed => 'Report dismissed';

  @override
  String get outcomeSanctioned => 'Verifier sanctioned';

  @override
  String get caseTypeCertificate => 'Certificate to review';

  @override
  String get certificateCaseHint =>
      'The Student linked this certificate to a node. Approve it if it is authentic and covers the skill.';

  @override
  String get criterionAuthenticity => 'Authenticity';

  @override
  String get criterionAuthenticityHint =>
      'The file is readable, unaltered and matches the official verification, if there is one.';

  @override
  String get criterionSkillMatch => 'Covers the skill';

  @override
  String get criterionSkillMatchHint =>
      'The course of the certificate covers the skill of this node.';

  @override
  String get approveCertificateCaseWarning =>
      'The certificate will be verified and the Student\'s node will be completed.';

  @override
  String get rejectCertificateCaseWarning =>
      'The certificate will be rejected. The Student will see your rubric notes.';

  @override
  String get becomeVerifierTitle => 'How to become a Verifier';

  @override
  String get becomeVerifierIntro =>
      'You are not a Verifier yet. This is how you become one:';

  @override
  String get becomeVerifierStepPath =>
      'Complete your learning path in the Student app.';

  @override
  String get becomeVerifierStepDemonstration =>
      'Pass the final demonstration with a score of 70 or more.';

  @override
  String get becomeVerifierStepEnabled =>
      'You are then enabled as a Verifier in every skill of that path.';

  @override
  String get becomeVerifierNoExam => 'There is no entry exam.';
}
