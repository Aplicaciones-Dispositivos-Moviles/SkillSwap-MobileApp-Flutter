import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('es', '419'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'SkillSwap Verifier'**
  String get appTitle;

  /// No description provided for @verifierRole.
  ///
  /// In en, this message translates to:
  /// **'Verifier'**
  String get verifierRole;

  /// No description provided for @verifierWithRank.
  ///
  /// In en, this message translates to:
  /// **'Verifier · {rank} rank'**
  String verifierWithRank(String rank);

  /// No description provided for @logoSemantics.
  ///
  /// In en, this message translates to:
  /// **'SkillSwap logo'**
  String get logoSemantics;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @justificationLabel.
  ///
  /// In en, this message translates to:
  /// **'Justification'**
  String get justificationLabel;

  /// No description provided for @justificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Write the justification'**
  String get justificationRequired;

  /// No description provided for @justificationTooLong.
  ///
  /// In en, this message translates to:
  /// **'The justification cannot exceed {max} characters'**
  String justificationTooLong(int max);

  /// No description provided for @seniorOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Senior Verifiers only'**
  String get seniorOnlyTitle;

  /// No description provided for @serverTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond'**
  String get serverTimeout;

  /// No description provided for @serverUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server'**
  String get serverUnreachable;

  /// No description provided for @navCases.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get navCases;

  /// No description provided for @navMetrics.
  ///
  /// In en, this message translates to:
  /// **'Metrics'**
  String get navMetrics;

  /// No description provided for @pendingCasesTooltip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pending case} other{{count} pending cases}}'**
  String pendingCasesTooltip(int count);

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Review cases and look after the platform\'s quality'**
  String get loginTagline;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hidePassword;

  /// No description provided for @showPasswordSemantics.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPasswordSemantics;

  /// No description provided for @hidePasswordSemantics.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePasswordSemantics;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @serverWakingUp.
  ///
  /// In en, this message translates to:
  /// **'It may take a while if the server was asleep'**
  String get serverWakingUp;

  /// No description provided for @enterCredentials.
  ///
  /// In en, this message translates to:
  /// **'Enter your username and password'**
  String get enterCredentials;

  /// No description provided for @signInError.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in'**
  String get signInError;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again'**
  String get sessionExpired;

  /// No description provided for @wrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong username or password'**
  String get wrongCredentials;

  /// No description provided for @verifyEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Verify your institutional email before signing in'**
  String get verifyEmailFirst;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String greeting(String name);

  /// No description provided for @checkAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkAgain;

  /// No description provided for @casesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your cases'**
  String get casesLoadError;

  /// No description provided for @assignedCases.
  ///
  /// In en, this message translates to:
  /// **'Assigned cases'**
  String get assignedCases;

  /// No description provided for @pendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pending'**
  String pendingCount(int count);

  /// No description provided for @noAssignedCases.
  ///
  /// In en, this message translates to:
  /// **'You have no assigned cases for now. We will let you know when one arrives.'**
  String get noAssignedCases;

  /// No description provided for @availabilitySuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get availabilitySuspended;

  /// No description provided for @availabilityAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available for cases'**
  String get availabilityAvailable;

  /// No description provided for @availabilityPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get availabilityPaused;

  /// No description provided for @openAvailabilityHint.
  ///
  /// In en, this message translates to:
  /// **'open your availability'**
  String get openAvailabilityHint;

  /// No description provided for @reliability.
  ///
  /// In en, this message translates to:
  /// **'Reliability'**
  String get reliability;

  /// No description provided for @resolvedCases.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolvedCases;

  /// No description provided for @anonymousStudentCase.
  ///
  /// In en, this message translates to:
  /// **'{code} · Anonymous Student'**
  String anonymousStudentCase(String code);

  /// No description provided for @openCaseHint.
  ///
  /// In en, this message translates to:
  /// **'open the case'**
  String get openCaseHint;

  /// No description provided for @caseTypeMiniProject.
  ///
  /// In en, this message translates to:
  /// **'Mini project'**
  String get caseTypeMiniProject;

  /// No description provided for @caseTypeAppeal.
  ///
  /// In en, this message translates to:
  /// **'Appeal'**
  String get caseTypeAppeal;

  /// No description provided for @caseTypeFailedQuiz.
  ///
  /// In en, this message translates to:
  /// **'Failed quiz'**
  String get caseTypeFailedQuiz;

  /// No description provided for @dueOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dueOverdue;

  /// No description provided for @dueInMinutes.
  ///
  /// In en, this message translates to:
  /// **'Due in {minutes} min'**
  String dueInMinutes(int minutes);

  /// No description provided for @dueInHours.
  ///
  /// In en, this message translates to:
  /// **'Due in {hours} h'**
  String dueInHours(int hours);

  /// No description provided for @dueInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Due in 1 day} other{Due in {days} days}}'**
  String dueInDays(int days);

  /// No description provided for @verifierProfileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your Verifier profile'**
  String get verifierProfileLoadError;

  /// No description provided for @availabilityUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update your availability'**
  String get availabilityUpdateError;

  /// No description provided for @availabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availabilityTitle;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile'**
  String get profileLoadError;

  /// No description provided for @availabilitySuspendedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Suspended: you are not assigned new cases'**
  String get availabilitySuspendedSubtitle;

  /// No description provided for @availabilityActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You are in the case assignment process'**
  String get availabilityActiveSubtitle;

  /// No description provided for @availabilityPausedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paused: you are not assigned new cases'**
  String get availabilityPausedSubtitle;

  /// No description provided for @availabilitySuspendedNotice.
  ///
  /// In en, this message translates to:
  /// **'Your Verifier account is suspended, so you cannot change your availability.'**
  String get availabilitySuspendedNotice;

  /// No description provided for @receiveNewCases.
  ///
  /// In en, this message translates to:
  /// **'Receive new cases'**
  String get receiveNewCases;

  /// No description provided for @availabilityOnHelp.
  ///
  /// In en, this message translates to:
  /// **'When you turn it on, you join the assignment process and receive cases for the skills you are enabled for.'**
  String get availabilityOnHelp;

  /// No description provided for @availabilityOffHelp.
  ///
  /// In en, this message translates to:
  /// **'When you pause it, you stop receiving new cases. The ones already assigned to you are kept.'**
  String get availabilityOffHelp;

  /// No description provided for @reviewedSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills you review'**
  String get reviewedSkills;

  /// No description provided for @noEnabledSkills.
  ///
  /// In en, this message translates to:
  /// **'You have no enabled skills yet.'**
  String get noEnabledSkills;

  /// No description provided for @approveCaseQuestion.
  ///
  /// In en, this message translates to:
  /// **'Approve this case?'**
  String get approveCaseQuestion;

  /// No description provided for @rejectCaseQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject this case?'**
  String get rejectCaseQuestion;

  /// No description provided for @approveCaseWarning.
  ///
  /// In en, this message translates to:
  /// **'The Student\'s node will be completed.'**
  String get approveCaseWarning;

  /// No description provided for @rejectCaseWarning.
  ///
  /// In en, this message translates to:
  /// **'The Student will see your rubric notes and can appeal once.'**
  String get rejectCaseWarning;

  /// No description provided for @caseApproved.
  ///
  /// In en, this message translates to:
  /// **'Case approved'**
  String get caseApproved;

  /// No description provided for @caseRejected.
  ///
  /// In en, this message translates to:
  /// **'Case rejected'**
  String get caseRejected;

  /// No description provided for @caseDecisionRecorded.
  ///
  /// In en, this message translates to:
  /// **'We recorded your decision. The case\'s SkillCredits are credited to your wallet.'**
  String get caseDecisionRecorded;

  /// No description provided for @caseOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the case'**
  String get caseOpenError;

  /// No description provided for @caseTitle.
  ///
  /// In en, this message translates to:
  /// **'Case {code}'**
  String caseTitle(String code);

  /// No description provided for @appealedByStudent.
  ///
  /// In en, this message translates to:
  /// **'Appealed by the Student'**
  String get appealedByStudent;

  /// No description provided for @failedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions they failed'**
  String get failedQuestions;

  /// No description provided for @evaluationRubric.
  ///
  /// In en, this message translates to:
  /// **'Evaluation rubric'**
  String get evaluationRubric;

  /// No description provided for @ratedCount.
  ///
  /// In en, this message translates to:
  /// **'{rated} of {total} rated'**
  String ratedCount(int rated, int total);

  /// No description provided for @commentForStudent.
  ///
  /// In en, this message translates to:
  /// **'Comment for the Student'**
  String get commentForStudent;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'What they did well and what they should reinforce'**
  String get commentHint;

  /// No description provided for @rubricSuggestsApproval.
  ///
  /// In en, this message translates to:
  /// **'According to the rubric, the case meets the bar to be approved.'**
  String get rubricSuggestsApproval;

  /// No description provided for @rubricSuggestsRejection.
  ///
  /// In en, this message translates to:
  /// **'According to the rubric, some criteria are below expectations.'**
  String get rubricSuggestsRejection;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @approveCase.
  ///
  /// In en, this message translates to:
  /// **'Approve case'**
  String get approveCase;

  /// No description provided for @studentEvidence.
  ///
  /// In en, this message translates to:
  /// **'STUDENT EVIDENCE'**
  String get studentEvidence;

  /// No description provided for @noEvidenceLink.
  ///
  /// In en, this message translates to:
  /// **'The Student did not attach a link.'**
  String get noEvidenceLink;

  /// No description provided for @openEvidenceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open the Student\'s evidence: {url}'**
  String openEvidenceSemantics(String url);

  /// No description provided for @attemptSummary.
  ///
  /// In en, this message translates to:
  /// **'Scored {score}/{total} on the quiz. That is why the case needs your review.'**
  String attemptSummary(int score, int total);

  /// No description provided for @attemptSummaryWeak.
  ///
  /// In en, this message translates to:
  /// **'Scored {score}/{total} on the quiz; their weakest sub-topic is \"{subTopic}\". That is why the case needs your review.'**
  String attemptSummaryWeak(int score, int total, String subTopic);

  /// No description provided for @answeredWith.
  ///
  /// In en, this message translates to:
  /// **'Answered: {answer}'**
  String answeredWith(String answer);

  /// No description provided for @rubricInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Insufficient'**
  String get rubricInsufficient;

  /// No description provided for @rubricBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get rubricBasic;

  /// No description provided for @rubricGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get rubricGood;

  /// No description provided for @rubricExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get rubricExcellent;

  /// No description provided for @criterionFunctionality.
  ///
  /// In en, this message translates to:
  /// **'Functionality'**
  String get criterionFunctionality;

  /// No description provided for @criterionFunctionalityHint.
  ///
  /// In en, this message translates to:
  /// **'The repository runs and solves the assignment'**
  String get criterionFunctionalityHint;

  /// No description provided for @criterionSkillUse.
  ///
  /// In en, this message translates to:
  /// **'Use of the skill'**
  String get criterionSkillUse;

  /// No description provided for @criterionSkillUseHint.
  ///
  /// In en, this message translates to:
  /// **'Correctly applies the node\'s techniques'**
  String get criterionSkillUseHint;

  /// No description provided for @criterionCodeQuality.
  ///
  /// In en, this message translates to:
  /// **'Code quality'**
  String get criterionCodeQuality;

  /// No description provided for @criterionCodeQualityHint.
  ///
  /// In en, this message translates to:
  /// **'Tidy, readable code without duplication'**
  String get criterionCodeQualityHint;

  /// No description provided for @criterionCommunication.
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get criterionCommunication;

  /// No description provided for @criterionCommunicationHint.
  ///
  /// In en, this message translates to:
  /// **'Clear README with the steps and the findings'**
  String get criterionCommunicationHint;

  /// No description provided for @criterionWeakSubTopic.
  ///
  /// In en, this message translates to:
  /// **'Mastery of the weak sub-topic'**
  String get criterionWeakSubTopic;

  /// No description provided for @criterionWeakSubTopicHint.
  ///
  /// In en, this message translates to:
  /// **'Understands the topic where they failed the most'**
  String get criterionWeakSubTopicHint;

  /// No description provided for @criterionConceptual.
  ///
  /// In en, this message translates to:
  /// **'Conceptual understanding'**
  String get criterionConceptual;

  /// No description provided for @criterionConceptualHint.
  ///
  /// In en, this message translates to:
  /// **'Explains why their answer is or is not correct'**
  String get criterionConceptualHint;

  /// No description provided for @criterionPractical.
  ///
  /// In en, this message translates to:
  /// **'Practical application'**
  String get criterionPractical;

  /// No description provided for @criterionPracticalHint.
  ///
  /// In en, this message translates to:
  /// **'Can apply the skill in a real case'**
  String get criterionPracticalHint;

  /// No description provided for @rubricNotesComment.
  ///
  /// In en, this message translates to:
  /// **'Comment: {comment}'**
  String rubricNotesComment(String comment);

  /// No description provided for @rateRubricFirst.
  ///
  /// In en, this message translates to:
  /// **'Rate the rubric before deciding'**
  String get rateRubricFirst;

  /// No description provided for @decisionSubmitError.
  ///
  /// In en, this message translates to:
  /// **'Could not record your decision'**
  String get decisionSubmitError;

  /// No description provided for @caseAlreadyResolved.
  ///
  /// In en, this message translates to:
  /// **'This case was already resolved'**
  String get caseAlreadyResolved;

  /// No description provided for @reevaluateSkill.
  ///
  /// In en, this message translates to:
  /// **'Reevaluate {skill}'**
  String reevaluateSkill(String skill);

  /// No description provided for @reevaluateDescription.
  ///
  /// In en, this message translates to:
  /// **'The Student will have to demonstrate the skill again. Tell us why you doubt the result.'**
  String get reevaluateDescription;

  /// No description provided for @orderAction.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get orderAction;

  /// No description provided for @reevaluateResults.
  ///
  /// In en, this message translates to:
  /// **'Reevaluate results'**
  String get reevaluateResults;

  /// No description provided for @reevaluationForbiddenMessage.
  ///
  /// In en, this message translates to:
  /// **'Results are reevaluated by a senior Verifier.'**
  String get reevaluationForbiddenMessage;

  /// No description provided for @resultsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the results'**
  String get resultsLoadError;

  /// No description provided for @reevaluationIntro.
  ///
  /// In en, this message translates to:
  /// **'Approved results from other Students, from newest to oldest. If you doubt one, the Student will have to demonstrate the skill again.'**
  String get reevaluationIntro;

  /// No description provided for @noResultsToReevaluate.
  ///
  /// In en, this message translates to:
  /// **'There are no results to reevaluate for now.'**
  String get noResultsToReevaluate;

  /// No description provided for @approvedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved by {name}'**
  String approvedBy(String name);

  /// No description provided for @orderReevaluation.
  ///
  /// In en, this message translates to:
  /// **'Order reevaluation'**
  String get orderReevaluation;

  /// No description provided for @kindMiniProjectApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved mini project'**
  String get kindMiniProjectApproved;

  /// No description provided for @kindQuizApprovedWithReview.
  ///
  /// In en, this message translates to:
  /// **'Quiz approved after review'**
  String get kindQuizApprovedWithReview;

  /// No description provided for @kindQuizApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved quiz'**
  String get kindQuizApproved;

  /// No description provided for @reevaluationJustificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Write the justification for the reevaluation'**
  String get reevaluationJustificationRequired;

  /// No description provided for @reevaluationOrdered.
  ///
  /// In en, this message translates to:
  /// **'Reevaluation ordered'**
  String get reevaluationOrdered;

  /// No description provided for @reevaluationOrderError.
  ///
  /// In en, this message translates to:
  /// **'Could not order the reevaluation'**
  String get reevaluationOrderError;

  /// No description provided for @reviewDeadlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity deadline'**
  String get reviewDeadlineTitle;

  /// No description provided for @deadlineShortLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the deadline'**
  String get deadlineShortLoadError;

  /// No description provided for @deadlineIntro.
  ///
  /// In en, this message translates to:
  /// **'Set how long the cases of each plan take to be resolved. It applies to cases opened from now on; if a case expires, it goes to another Verifier.'**
  String get deadlineIntro;

  /// No description provided for @premiumHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan · hours'**
  String get premiumHoursLabel;

  /// No description provided for @premiumHoursHelper.
  ///
  /// In en, this message translates to:
  /// **'From 1 to {max} hours'**
  String premiumHoursHelper(int max);

  /// No description provided for @freeDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Free plan · business days'**
  String get freeDaysLabel;

  /// No description provided for @freeDaysHelper.
  ///
  /// In en, this message translates to:
  /// **'From 1 to {max} business days (Monday to Friday)'**
  String freeDaysHelper(int max);

  /// No description provided for @saveDeadline.
  ///
  /// In en, this message translates to:
  /// **'Save deadline'**
  String get saveDeadline;

  /// No description provided for @currentDeadlineBySenior.
  ///
  /// In en, this message translates to:
  /// **'Current deadline: {amount} · set by a senior Verifier on {date}'**
  String currentDeadlineBySenior(String amount, String date);

  /// No description provided for @currentDeadlineDefault.
  ///
  /// In en, this message translates to:
  /// **'Current deadline: {amount} · the plan\'s default'**
  String currentDeadlineDefault(String amount);

  /// No description provided for @deadlineLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the activity deadline'**
  String get deadlineLoadError;

  /// No description provided for @deadlineSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the activity deadline'**
  String get deadlineSaveError;

  /// No description provided for @deadlineSaved.
  ///
  /// In en, this message translates to:
  /// **'Activity deadline saved'**
  String get deadlineSaved;

  /// No description provided for @premiumHoursRange.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan hours go from 1 to {max}'**
  String premiumHoursRange(int max);

  /// No description provided for @freeDaysRange.
  ///
  /// In en, this message translates to:
  /// **'Free plan business days go from 1 to {max}'**
  String freeDaysRange(int max);

  /// No description provided for @planMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan'**
  String get planMonthly;

  /// No description provided for @planFree.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get planFree;

  /// No description provided for @hoursAmount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String hoursAmount(int count);

  /// No description provided for @businessDaysAmount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 business day} other{{count} business days}}'**
  String businessDaysAmount(int count);

  /// No description provided for @pendingDisputes.
  ///
  /// In en, this message translates to:
  /// **'Pending disputes'**
  String get pendingDisputes;

  /// No description provided for @enabledVerifiersOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Enabled Verifiers only'**
  String get enabledVerifiersOnlyTitle;

  /// No description provided for @disputesForbiddenMessage.
  ///
  /// In en, this message translates to:
  /// **'Disputes are reviewed by an enabled Verifier.'**
  String get disputesForbiddenMessage;

  /// No description provided for @disputesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the disputes'**
  String get disputesLoadError;

  /// No description provided for @disputesIntro.
  ///
  /// In en, this message translates to:
  /// **'Suspicious certificates and reported decisions you have to decide on. The review is blind: you do not see who the Student is.'**
  String get disputesIntro;

  /// No description provided for @filterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get filterPending;

  /// No description provided for @filterResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get filterResolved;

  /// No description provided for @noResolvedDisputes.
  ///
  /// In en, this message translates to:
  /// **'You have not resolved any dispute yet.'**
  String get noResolvedDisputes;

  /// No description provided for @noPendingDisputes.
  ///
  /// In en, this message translates to:
  /// **'You have no pending disputes.'**
  String get noPendingDisputes;

  /// No description provided for @disputePending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get disputePending;

  /// No description provided for @openedOn.
  ///
  /// In en, this message translates to:
  /// **'Opened on {date}'**
  String openedOn(String date);

  /// No description provided for @resolvedOn.
  ///
  /// In en, this message translates to:
  /// **'Resolved on {date}'**
  String resolvedOn(String date);

  /// No description provided for @whySuspicious.
  ///
  /// In en, this message translates to:
  /// **'Why it is suspicious'**
  String get whySuspicious;

  /// No description provided for @yourObservations.
  ///
  /// In en, this message translates to:
  /// **'Your observations'**
  String get yourObservations;

  /// No description provided for @openDisputeHint.
  ///
  /// In en, this message translates to:
  /// **'open the dispute'**
  String get openDisputeHint;

  /// No description provided for @sourceSuspiciousCertificate.
  ///
  /// In en, this message translates to:
  /// **'Suspicious certificate'**
  String get sourceSuspiciousCertificate;

  /// No description provided for @sourceDispute.
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get sourceDispute;

  /// No description provided for @outcomeVerified.
  ///
  /// In en, this message translates to:
  /// **'Certificate verified'**
  String get outcomeVerified;

  /// No description provided for @outcomeRejected.
  ///
  /// In en, this message translates to:
  /// **'Certificate rejected'**
  String get outcomeRejected;

  /// No description provided for @reasonDuplicateFile.
  ///
  /// In en, this message translates to:
  /// **'This file is identical to one already registered by another Student'**
  String get reasonDuplicateFile;

  /// No description provided for @reasonDuplicateCertificateNumber.
  ///
  /// In en, this message translates to:
  /// **'The certificate number was already registered by another Student'**
  String get reasonDuplicateCertificateNumber;

  /// No description provided for @reasonDuplicateVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'The verification code was already registered by another Student'**
  String get reasonDuplicateVerificationCode;

  /// No description provided for @reasonHolderNameMismatch.
  ///
  /// In en, this message translates to:
  /// **'The certificate holder does not match the account\'s real name'**
  String get reasonHolderNameMismatch;

  /// No description provided for @reasonOcrInconsistencies.
  ///
  /// In en, this message translates to:
  /// **'The OCR could not read all the certificate data'**
  String get reasonOcrInconsistencies;

  /// No description provided for @verifyCertificateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Verify this certificate?'**
  String get verifyCertificateQuestion;

  /// No description provided for @rejectCertificateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject this certificate?'**
  String get rejectCertificateQuestion;

  /// No description provided for @verifyCertificateWarning.
  ///
  /// In en, this message translates to:
  /// **'The certificate will be verified and will count as a demonstrated skill. This cannot be undone. Write your observations.'**
  String get verifyCertificateWarning;

  /// No description provided for @rejectCertificateWarning.
  ///
  /// In en, this message translates to:
  /// **'The certificate will be rejected. This cannot be undone. Write your observations.'**
  String get rejectCertificateWarning;

  /// No description provided for @verifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyAction;

  /// No description provided for @disputeDecisionRecorded.
  ///
  /// In en, this message translates to:
  /// **'We recorded your decision and saved your observations.'**
  String get disputeDecisionRecorded;

  /// No description provided for @disputeOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dispute'**
  String get disputeOpenError;

  /// No description provided for @blindReview.
  ///
  /// In en, this message translates to:
  /// **'The review is blind: you do not see who owns the certificate.'**
  String get blindReview;

  /// No description provided for @certificateSection.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get certificateSection;

  /// No description provided for @certificateGone.
  ///
  /// In en, this message translates to:
  /// **'The certificate no longer exists, so there is no evidence to review.'**
  String get certificateGone;

  /// No description provided for @verifyCertificate.
  ///
  /// In en, this message translates to:
  /// **'Verify certificate'**
  String get verifyCertificate;

  /// No description provided for @rejectCertificate.
  ///
  /// In en, this message translates to:
  /// **'Reject certificate'**
  String get rejectCertificate;

  /// No description provided for @certificateUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Certificate under review'**
  String get certificateUnderReview;

  /// No description provided for @fieldInstitution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get fieldInstitution;

  /// No description provided for @fieldHolderOcr.
  ///
  /// In en, this message translates to:
  /// **'Holder read by the OCR'**
  String get fieldHolderOcr;

  /// No description provided for @fieldIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Issue date'**
  String get fieldIssueDate;

  /// No description provided for @fieldCertificateNumber.
  ///
  /// In en, this message translates to:
  /// **'Certificate No.'**
  String get fieldCertificateNumber;

  /// No description provided for @fieldVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get fieldVerificationCode;

  /// No description provided for @fieldRegisteredOn.
  ///
  /// In en, this message translates to:
  /// **'Registered on'**
  String get fieldRegisteredOn;

  /// No description provided for @openOfficialVerification.
  ///
  /// In en, this message translates to:
  /// **'Open the official verification'**
  String get openOfficialVerification;

  /// No description provided for @viewCertificateFile.
  ///
  /// In en, this message translates to:
  /// **'View certificate file'**
  String get viewCertificateFile;

  /// No description provided for @couldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not be read'**
  String get couldNotRead;

  /// No description provided for @yourDecision.
  ///
  /// In en, this message translates to:
  /// **'Your decision'**
  String get yourDecision;

  /// No description provided for @disputeResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get disputeResolved;

  /// No description provided for @ocrUnread.
  ///
  /// In en, this message translates to:
  /// **'The OCR could not read: {fields}.'**
  String ocrUnread(String fields);

  /// No description provided for @holderUnreadHint.
  ///
  /// In en, this message translates to:
  /// **'Check in the file that the holder\'s name is consistent.'**
  String get holderUnreadHint;

  /// No description provided for @holderMatch.
  ///
  /// In en, this message translates to:
  /// **'The holder matches the registered name'**
  String get holderMatch;

  /// No description provided for @holderMismatch.
  ///
  /// In en, this message translates to:
  /// **'The holder does not match the registered name'**
  String get holderMismatch;

  /// No description provided for @holderNotComparable.
  ///
  /// In en, this message translates to:
  /// **'The holder could not be compared with the account'**
  String get holderNotComparable;

  /// No description provided for @alreadyRegisteredCertificates.
  ///
  /// In en, this message translates to:
  /// **'Already registered certificates'**
  String get alreadyRegisteredCertificates;

  /// No description provided for @matchesIntro.
  ///
  /// In en, this message translates to:
  /// **'Other accounts already registered these certificates. Open them and compare them with the one you are reviewing.'**
  String get matchesIntro;

  /// No description provided for @certificateWithId.
  ///
  /// In en, this message translates to:
  /// **'Certificate #{id}'**
  String certificateWithId(int id);

  /// No description provided for @fileNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'File not available'**
  String get fileNotAvailable;

  /// No description provided for @riskLow.
  ///
  /// In en, this message translates to:
  /// **'Low risk'**
  String get riskLow;

  /// No description provided for @riskHigh.
  ///
  /// In en, this message translates to:
  /// **'High risk'**
  String get riskHigh;

  /// No description provided for @riskNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get riskNeedsReview;

  /// No description provided for @unreadHolder.
  ///
  /// In en, this message translates to:
  /// **'holder'**
  String get unreadHolder;

  /// No description provided for @unreadInstitution.
  ///
  /// In en, this message translates to:
  /// **'institution'**
  String get unreadInstitution;

  /// No description provided for @unreadCourse.
  ///
  /// In en, this message translates to:
  /// **'course'**
  String get unreadCourse;

  /// No description provided for @unreadIssueDate.
  ///
  /// In en, this message translates to:
  /// **'issue date'**
  String get unreadIssueDate;

  /// No description provided for @unreadCertificateNumber.
  ///
  /// In en, this message translates to:
  /// **'certificate number'**
  String get unreadCertificateNumber;

  /// No description provided for @unreadVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'verification code'**
  String get unreadVerificationCode;

  /// No description provided for @matchSameFile.
  ///
  /// In en, this message translates to:
  /// **'Same file'**
  String get matchSameFile;

  /// No description provided for @matchSameCertificateNumber.
  ///
  /// In en, this message translates to:
  /// **'Same certificate number'**
  String get matchSameCertificateNumber;

  /// No description provided for @matchSameVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Same verification code'**
  String get matchSameVerificationCode;

  /// No description provided for @certStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get certStatusVerified;

  /// No description provided for @certStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get certStatusRejected;

  /// No description provided for @certStatusSuspicious.
  ///
  /// In en, this message translates to:
  /// **'Suspicious'**
  String get certStatusSuspicious;

  /// No description provided for @certStatusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get certStatusUnverified;

  /// No description provided for @observationsRequired.
  ///
  /// In en, this message translates to:
  /// **'Write your observations before deciding'**
  String get observationsRequired;

  /// No description provided for @observationsTooLong.
  ///
  /// In en, this message translates to:
  /// **'The observations cannot exceed {max} characters'**
  String observationsTooLong(int max);

  /// No description provided for @shareAchievement.
  ///
  /// In en, this message translates to:
  /// **'Share achievement'**
  String get shareAchievement;

  /// No description provided for @noCredentialTitle.
  ///
  /// In en, this message translates to:
  /// **'You do not have a credential yet'**
  String get noCredentialTitle;

  /// No description provided for @noCredentialMessage.
  ///
  /// In en, this message translates to:
  /// **'Complete a skill path and become a Verifier to share your achievement.'**
  String get noCredentialMessage;

  /// No description provided for @credentialPrepareError.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare your credential'**
  String get credentialPrepareError;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @shareSubject.
  ///
  /// In en, this message translates to:
  /// **'My verified credential: {skill}'**
  String shareSubject(String skill);

  /// No description provided for @shareHeadline.
  ///
  /// In en, this message translates to:
  /// **'Share your verifiable credential'**
  String get shareHeadline;

  /// No description provided for @shareSubheadline.
  ///
  /// In en, this message translates to:
  /// **'It includes a public link so anyone can check your experience.'**
  String get shareSubheadline;

  /// No description provided for @postPreview.
  ///
  /// In en, this message translates to:
  /// **'POST PREVIEW'**
  String get postPreview;

  /// No description provided for @verifiedCredential.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED CREDENTIAL'**
  String get verifiedCredential;

  /// No description provided for @credentialStats.
  ///
  /// In en, this message translates to:
  /// **'{cases} · {rating} / 5 · {balance} SkillCredits'**
  String credentialStats(String cases, String rating, int balance);

  /// No description provided for @skillsToHighlight.
  ///
  /// In en, this message translates to:
  /// **'Skills to highlight'**
  String get skillsToHighlight;

  /// No description provided for @copyPublicLink.
  ///
  /// In en, this message translates to:
  /// **'Copy public link'**
  String get copyPublicLink;

  /// No description provided for @shareOnLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'Share on LinkedIn'**
  String get shareOnLinkedIn;

  /// No description provided for @linkGenerateError.
  ///
  /// In en, this message translates to:
  /// **'Could not generate the link'**
  String get linkGenerateError;

  /// No description provided for @publicLinkError.
  ///
  /// In en, this message translates to:
  /// **'Could not generate the public link'**
  String get publicLinkError;

  /// No description provided for @skillNotVerified.
  ///
  /// In en, this message translates to:
  /// **'That skill is not verified yet'**
  String get skillNotVerified;

  /// No description provided for @credentialsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your credentials'**
  String get credentialsLoadError;

  /// No description provided for @walletLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your wallet'**
  String get walletLoadError;

  /// No description provided for @transactionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your transactions'**
  String get transactionsLoadError;

  /// No description provided for @transactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionsTitle;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'You have no transactions yet. You earn SkillCredits by resolving cases.'**
  String get noTransactions;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCE'**
  String get availableBalance;

  /// No description provided for @benefitsStore.
  ///
  /// In en, this message translates to:
  /// **'Benefits store'**
  String get benefitsStore;

  /// No description provided for @txRedeemGeneric.
  ///
  /// In en, this message translates to:
  /// **'SkillCredits redemption'**
  String get txRedeemGeneric;

  /// No description provided for @txRedeem.
  ///
  /// In en, this message translates to:
  /// **'Redemption: {benefit}'**
  String txRedeem(String benefit);

  /// No description provided for @txCaseResolved.
  ///
  /// In en, this message translates to:
  /// **'Case {code} resolved'**
  String txCaseResolved(String code);

  /// No description provided for @txDemonstrationReviewed.
  ///
  /// In en, this message translates to:
  /// **'Final demonstration reviewed'**
  String get txDemonstrationReviewed;

  /// No description provided for @txEarned.
  ///
  /// In en, this message translates to:
  /// **'SkillCredits earned'**
  String get txEarned;

  /// No description provided for @txCreditSemantics.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get txCreditSemantics;

  /// No description provided for @txDebitSemantics.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get txDebitSemantics;

  /// No description provided for @redeemBenefit.
  ///
  /// In en, this message translates to:
  /// **'Redeem {benefit}'**
  String redeemBenefit(String benefit);

  /// No description provided for @redeemCostNotice.
  ///
  /// In en, this message translates to:
  /// **'{cost} SkillCredits will be deducted from your balance; you will have {remaining} left.'**
  String redeemCostNotice(int cost, int remaining);

  /// No description provided for @deviceConfirmNotice.
  ///
  /// In en, this message translates to:
  /// **'To continue, we will confirm your identity with the device.'**
  String get deviceConfirmNotice;

  /// No description provided for @redeemAction.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeemAction;

  /// No description provided for @balanceLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your balance'**
  String get balanceLoadError;

  /// No description provided for @yourBalance.
  ///
  /// In en, this message translates to:
  /// **'Your balance'**
  String get yourBalance;

  /// No description provided for @alreadyRedeemed.
  ///
  /// In en, this message translates to:
  /// **'Already redeemed'**
  String get alreadyRedeemed;

  /// No description provided for @missingCredits.
  ///
  /// In en, this message translates to:
  /// **'You need {count} more SkillCredits'**
  String missingCredits(int count);

  /// No description provided for @benefitBadgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get benefitBadgeTitle;

  /// No description provided for @benefitBadgeDescription.
  ///
  /// In en, this message translates to:
  /// **'Badge on your Verifier profile. It can be redeemed only once.'**
  String get benefitBadgeDescription;

  /// No description provided for @benefitBadgeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Badge redeemed. It is yours now.'**
  String get benefitBadgeSuccess;

  /// No description provided for @benefitCertificateTitle.
  ///
  /// In en, this message translates to:
  /// **'Contribution certificate'**
  String get benefitCertificateTitle;

  /// No description provided for @benefitCertificateDescription.
  ///
  /// In en, this message translates to:
  /// **'Exportable certificate that accredits your work as a Verifier.'**
  String get benefitCertificateDescription;

  /// No description provided for @benefitCertificateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Redemption registered. Certificate delivery is not available in this version yet.'**
  String get benefitCertificateSuccess;

  /// No description provided for @benefitCertificateConfirmNote.
  ///
  /// In en, this message translates to:
  /// **'Certificate delivery is not available in this version yet.'**
  String get benefitCertificateConfirmNote;

  /// No description provided for @benefitAdvancedPathTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced path'**
  String get benefitAdvancedPathTitle;

  /// No description provided for @benefitAdvancedPathDescription.
  ///
  /// In en, this message translates to:
  /// **'Unlocks an advanced path that does not count toward your plan\'s limits.'**
  String get benefitAdvancedPathDescription;

  /// No description provided for @benefitAdvancedPathSuccess.
  ///
  /// In en, this message translates to:
  /// **'Advanced path unlocked. It is now available in your account.'**
  String get benefitAdvancedPathSuccess;

  /// No description provided for @benefitSponsoredTitle.
  ///
  /// In en, this message translates to:
  /// **'Sponsored certification'**
  String get benefitSponsoredTitle;

  /// No description provided for @benefitSponsoredDescription.
  ///
  /// In en, this message translates to:
  /// **'Covers the cost or the right to take the exam of an external certification. It does not guarantee passing it; Innovify delivers it to you manually.'**
  String get benefitSponsoredDescription;

  /// No description provided for @benefitSponsoredSuccess.
  ///
  /// In en, this message translates to:
  /// **'Redemption registered. Innovify will deliver the certification to you manually.'**
  String get benefitSponsoredSuccess;

  /// No description provided for @confirmIdentityReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity to redeem {benefit}'**
  String confirmIdentityReason(String benefit);

  /// No description provided for @identityCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm your identity. Try again.'**
  String get identityCheckFailed;

  /// No description provided for @screenLockRequired.
  ///
  /// In en, this message translates to:
  /// **'Set up a screen lock (fingerprint, PIN or pattern) on your device to redeem.'**
  String get screenLockRequired;

  /// No description provided for @identityNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your identity was not confirmed, so the redemption was not made.'**
  String get identityNotConfirmed;

  /// No description provided for @redeemError.
  ///
  /// In en, this message translates to:
  /// **'Could not redeem the benefit'**
  String get redeemError;

  /// No description provided for @metricsForbiddenMessage.
  ///
  /// In en, this message translates to:
  /// **'Platform metrics are consulted by a senior Verifier.'**
  String get metricsForbiddenMessage;

  /// No description provided for @metricsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the metrics'**
  String get metricsLoadError;

  /// No description provided for @mostDemandedSkills.
  ///
  /// In en, this message translates to:
  /// **'Most demanded skills'**
  String get mostDemandedSkills;

  /// No description provided for @pathsPerSkill.
  ///
  /// In en, this message translates to:
  /// **'Paths per skill'**
  String get pathsPerSkill;

  /// No description provided for @noPathsInPeriod.
  ///
  /// In en, this message translates to:
  /// **'There are no paths in this period yet.'**
  String get noPathsInPeriod;

  /// No description provided for @approvalRateBySkill.
  ///
  /// In en, this message translates to:
  /// **'Approval rate by skill'**
  String get approvalRateBySkill;

  /// No description provided for @approvalRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Passed quiz attempts · the dashed line marks the {goal}% goal'**
  String approvalRateSubtitle(int goal);

  /// No description provided for @notEnoughAttempts.
  ///
  /// In en, this message translates to:
  /// **'There are not enough attempts in this period yet.'**
  String get notEnoughAttempts;

  /// No description provided for @topVerifiers.
  ///
  /// In en, this message translates to:
  /// **'Best performing Verifiers'**
  String get topVerifiers;

  /// No description provided for @noVerifiersWithCases.
  ///
  /// In en, this message translates to:
  /// **'There are no Verifiers with resolved cases yet.'**
  String get noVerifiersWithCases;

  /// No description provided for @superviseVerifiers.
  ///
  /// In en, this message translates to:
  /// **'Supervise Verifiers'**
  String get superviseVerifiers;

  /// No description provided for @lastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String lastDays(int days);

  /// No description provided for @periodSemantics.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get periodSemantics;

  /// No description provided for @reliabilityScore.
  ///
  /// In en, this message translates to:
  /// **'Reliability {score}/100'**
  String reliabilityScore(int score);

  /// No description provided for @casesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 case} other{{count} cases}}'**
  String casesCount(int count);

  /// No description provided for @onTimePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% on time'**
  String onTimePercent(int percent);

  /// No description provided for @verifierFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Verifier #{id}'**
  String verifierFallbackName(int id);

  /// No description provided for @rankPosition.
  ///
  /// In en, this message translates to:
  /// **'Position {position}'**
  String rankPosition(int position);

  /// No description provided for @reliabilityLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your reliability'**
  String get reliabilityLoadError;

  /// No description provided for @demandLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the skill demand'**
  String get demandLoadError;

  /// No description provided for @approvalRateLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the approval rate'**
  String get approvalRateLoadError;

  /// No description provided for @verifiersPerformanceLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the Verifiers\' performance'**
  String get verifiersPerformanceLoadError;

  /// No description provided for @rankGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get rankGold;

  /// No description provided for @rankSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get rankSilver;

  /// No description provided for @rankBronze.
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get rankBronze;

  /// No description provided for @rankLabel.
  ///
  /// In en, this message translates to:
  /// **'{rank} rank'**
  String rankLabel(String rank);

  /// No description provided for @suspendVerifier.
  ///
  /// In en, this message translates to:
  /// **'Suspend {name}'**
  String suspendVerifier(String name);

  /// No description provided for @suspendDescription.
  ///
  /// In en, this message translates to:
  /// **'They will stop receiving new cases until you reinstate them.'**
  String get suspendDescription;

  /// No description provided for @suspendAction.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspendAction;

  /// No description provided for @reinstateVerifier.
  ///
  /// In en, this message translates to:
  /// **'Reinstate {name}'**
  String reinstateVerifier(String name);

  /// No description provided for @reinstateDescription.
  ///
  /// In en, this message translates to:
  /// **'They will receive new cases again.'**
  String get reinstateDescription;

  /// No description provided for @reinstateAction.
  ///
  /// In en, this message translates to:
  /// **'Reinstate'**
  String get reinstateAction;

  /// No description provided for @supervisionForbiddenMessage.
  ///
  /// In en, this message translates to:
  /// **'Verifiers are supervised by a senior Verifier.'**
  String get supervisionForbiddenMessage;

  /// No description provided for @verifiersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the Verifiers'**
  String get verifiersLoadError;

  /// No description provided for @supervisionIntro.
  ///
  /// In en, this message translates to:
  /// **'Sorted from lowest to highest reliability. Only Verifiers below {threshold}/100 can be suspended.'**
  String supervisionIntro(int threshold);

  /// No description provided for @noOtherVerifiers.
  ///
  /// In en, this message translates to:
  /// **'There are no other Verifiers yet.'**
  String get noOtherVerifiers;

  /// No description provided for @cannotSuspend.
  ///
  /// In en, this message translates to:
  /// **'Cannot be suspended: their reliability is {threshold} or higher.'**
  String cannotSuspend(int threshold);

  /// No description provided for @suspensionJustificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Write the justification for the suspension'**
  String get suspensionJustificationRequired;

  /// No description provided for @verifierSuspended.
  ///
  /// In en, this message translates to:
  /// **'Verifier suspended'**
  String get verifierSuspended;

  /// No description provided for @verifierSuspendError.
  ///
  /// In en, this message translates to:
  /// **'Could not suspend the Verifier'**
  String get verifierSuspendError;

  /// No description provided for @verifierReinstated.
  ///
  /// In en, this message translates to:
  /// **'Verifier reinstated'**
  String get verifierReinstated;

  /// No description provided for @verifierReinstateError.
  ///
  /// In en, this message translates to:
  /// **'Could not reinstate the Verifier'**
  String get verifierReinstateError;

  /// No description provided for @openNotification.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openNotification;

  /// No description provided for @finalDemonstrations.
  ///
  /// In en, this message translates to:
  /// **'Final demonstrations'**
  String get finalDemonstrations;

  /// No description provided for @toReviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count} to review'**
  String toReviewCount(int count);

  /// No description provided for @videoToReview.
  ///
  /// In en, this message translates to:
  /// **'Video to review'**
  String get videoToReview;

  /// No description provided for @waitingVideo.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the video'**
  String get waitingVideo;

  /// No description provided for @openDemonstrationHint.
  ///
  /// In en, this message translates to:
  /// **'open the final demonstration'**
  String get openDemonstrationHint;

  /// No description provided for @finalDemonstrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Final demonstration'**
  String get finalDemonstrationTitle;

  /// No description provided for @modalityAdvancedProject.
  ///
  /// In en, this message translates to:
  /// **'Advanced project'**
  String get modalityAdvancedProject;

  /// No description provided for @modalitySupervisedExam.
  ///
  /// In en, this message translates to:
  /// **'Supervised exam'**
  String get modalitySupervisedExam;

  /// No description provided for @scheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for {date}'**
  String scheduledFor(String date);

  /// No description provided for @demonstrationVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Student\'s video'**
  String get demonstrationVideoTitle;

  /// No description provided for @videoSubmittedOn.
  ///
  /// In en, this message translates to:
  /// **'Submitted on {date}'**
  String videoSubmittedOn(String date);

  /// No description provided for @demonstrationNoVideoYet.
  ///
  /// In en, this message translates to:
  /// **'The Student has not submitted the video yet.'**
  String get demonstrationNoVideoYet;

  /// No description provided for @watchVideo.
  ///
  /// In en, this message translates to:
  /// **'Watch video'**
  String get watchVideo;

  /// No description provided for @demonstrationWaitingVideo.
  ///
  /// In en, this message translates to:
  /// **'You can score it once the Student submits the video.'**
  String get demonstrationWaitingVideo;

  /// No description provided for @demonstrationScoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get demonstrationScoreTitle;

  /// No description provided for @demonstrationScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Score (0 to 100)'**
  String get demonstrationScoreLabel;

  /// No description provided for @demonstrationPassingHint.
  ///
  /// In en, this message translates to:
  /// **'{score} or more approves the demonstration'**
  String demonstrationPassingHint(int score);

  /// No description provided for @demonstrationWillApprove.
  ///
  /// In en, this message translates to:
  /// **'With this score the demonstration is approved'**
  String get demonstrationWillApprove;

  /// No description provided for @demonstrationWillReject.
  ///
  /// In en, this message translates to:
  /// **'With this score the demonstration is rejected: explain why in the comment'**
  String get demonstrationWillReject;

  /// No description provided for @demonstrationFeedbackHint.
  ///
  /// In en, this message translates to:
  /// **'What they did well and what they should improve'**
  String get demonstrationFeedbackHint;

  /// No description provided for @demonstrationSubmitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit score'**
  String get demonstrationSubmitReview;

  /// No description provided for @demonstrationReviewQuestion.
  ///
  /// In en, this message translates to:
  /// **'Submit a score of {score}?'**
  String demonstrationReviewQuestion(int score);

  /// No description provided for @demonstrationApproveWarning.
  ///
  /// In en, this message translates to:
  /// **'The demonstration will be approved. You cannot change the score afterwards.'**
  String get demonstrationApproveWarning;

  /// No description provided for @demonstrationRejectWarning.
  ///
  /// In en, this message translates to:
  /// **'The demonstration will be rejected. You cannot change the score afterwards.'**
  String get demonstrationRejectWarning;

  /// No description provided for @demonstrationApproved.
  ///
  /// In en, this message translates to:
  /// **'Demonstration approved'**
  String get demonstrationApproved;

  /// No description provided for @demonstrationRejected.
  ///
  /// In en, this message translates to:
  /// **'Demonstration rejected'**
  String get demonstrationRejected;

  /// No description provided for @demonstrationReviewRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your score was recorded and the Student will see it.'**
  String get demonstrationReviewRecorded;

  /// No description provided for @demonstrationScoreValue.
  ///
  /// In en, this message translates to:
  /// **'Score: {score}/100'**
  String demonstrationScoreValue(int score);

  /// No description provided for @demonstrationScoreInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a score from 0 to 100.'**
  String get demonstrationScoreInvalid;

  /// No description provided for @demonstrationFeedbackRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a comment to explain why you reject the demonstration.'**
  String get demonstrationFeedbackRequired;

  /// No description provided for @demonstrationFeedbackTooLong.
  ///
  /// In en, this message translates to:
  /// **'The comment can have up to 1000 characters.'**
  String get demonstrationFeedbackTooLong;

  /// No description provided for @demonstrationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your final demonstrations'**
  String get demonstrationsLoadError;

  /// No description provided for @demonstrationVideoError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the video'**
  String get demonstrationVideoError;

  /// No description provided for @demonstrationReviewError.
  ///
  /// In en, this message translates to:
  /// **'Could not submit the score'**
  String get demonstrationReviewError;

  /// No description provided for @demonstrationAlreadyReviewed.
  ///
  /// In en, this message translates to:
  /// **'This demonstration was already scored'**
  String get demonstrationAlreadyReviewed;

  /// No description provided for @linkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get linkOpenError;

  /// No description provided for @certificateFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Certificate file'**
  String get certificateFileTitle;

  /// No description provided for @fileOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file'**
  String get fileOpenError;

  /// No description provided for @fileLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'The link may have expired. Go back and open it again.'**
  String get fileLinkExpired;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOf(int page, int total);

  /// No description provided for @playVideo.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playVideo;

  /// No description provided for @pauseVideo.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseVideo;

  /// No description provided for @skillsSummary.
  ///
  /// In en, this message translates to:
  /// **'{first} · +{count} more'**
  String skillsSummary(String first, int count);

  /// No description provided for @accountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountMenu;

  /// No description provided for @creditsNote.
  ///
  /// In en, this message translates to:
  /// **'SkillCredits can\'t be bought or transferred: you earn them by resolving cases.'**
  String get creditsNote;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @rankTitle.
  ///
  /// In en, this message translates to:
  /// **'{rank} rank'**
  String rankTitle(String rank);

  /// No description provided for @moreSkills.
  ///
  /// In en, this message translates to:
  /// **' · +{count} more'**
  String moreSkills(int count);

  /// No description provided for @sourceUserReport.
  ///
  /// In en, this message translates to:
  /// **'Student report'**
  String get sourceUserReport;

  /// No description provided for @reportOnCase.
  ///
  /// In en, this message translates to:
  /// **'Report on case {code}'**
  String reportOnCase(String code);

  /// No description provided for @reportIntro.
  ///
  /// In en, this message translates to:
  /// **'A Student reported a Verifier\'s decision. Check the case and decide whether it deserves a sanction.'**
  String get reportIntro;

  /// No description provided for @reportedCase.
  ///
  /// In en, this message translates to:
  /// **'Reported case'**
  String get reportedCase;

  /// No description provided for @reportedDecisionLabel.
  ///
  /// In en, this message translates to:
  /// **'Reported decision'**
  String get reportedDecisionLabel;

  /// No description provided for @reportedNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Verifier\'s notes'**
  String get reportedNotesLabel;

  /// No description provided for @noReportedNotes.
  ///
  /// In en, this message translates to:
  /// **'The Verifier left no notes.'**
  String get noReportedNotes;

  /// No description provided for @studentReason.
  ///
  /// In en, this message translates to:
  /// **'Student\'s reason'**
  String get studentReason;

  /// No description provided for @dismissReport.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismissReport;

  /// No description provided for @sanctionVerifier.
  ///
  /// In en, this message translates to:
  /// **'Sanction'**
  String get sanctionVerifier;

  /// No description provided for @dismissReportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Dismiss the report?'**
  String get dismissReportQuestion;

  /// No description provided for @dismissReportWarning.
  ///
  /// In en, this message translates to:
  /// **'The report is closed and the Verifier keeps their reliability. Write your observations.'**
  String get dismissReportWarning;

  /// No description provided for @sanctionVerifierQuestion.
  ///
  /// In en, this message translates to:
  /// **'Sanction the Verifier?'**
  String get sanctionVerifierQuestion;

  /// No description provided for @sanctionVerifierWarning.
  ///
  /// In en, this message translates to:
  /// **'The Verifier who decided the case loses 25 reliability points. This cannot be undone. Write your observations.'**
  String get sanctionVerifierWarning;

  /// No description provided for @sanctionHint.
  ///
  /// In en, this message translates to:
  /// **'Sanctioning subtracts 25 reliability points from the Verifier.'**
  String get sanctionHint;

  /// No description provided for @outcomeDismissed.
  ///
  /// In en, this message translates to:
  /// **'Report dismissed'**
  String get outcomeDismissed;

  /// No description provided for @outcomeSanctioned.
  ///
  /// In en, this message translates to:
  /// **'Verifier sanctioned'**
  String get outcomeSanctioned;

  /// No description provided for @caseTypeCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate to review'**
  String get caseTypeCertificate;

  /// No description provided for @certificateCaseHint.
  ///
  /// In en, this message translates to:
  /// **'The Student linked this certificate to a node. Approve it if it is authentic and covers the skill.'**
  String get certificateCaseHint;

  /// No description provided for @criterionAuthenticity.
  ///
  /// In en, this message translates to:
  /// **'Authenticity'**
  String get criterionAuthenticity;

  /// No description provided for @criterionAuthenticityHint.
  ///
  /// In en, this message translates to:
  /// **'The file is readable, unaltered and matches the official verification, if there is one.'**
  String get criterionAuthenticityHint;

  /// No description provided for @criterionSkillMatch.
  ///
  /// In en, this message translates to:
  /// **'Covers the skill'**
  String get criterionSkillMatch;

  /// No description provided for @criterionSkillMatchHint.
  ///
  /// In en, this message translates to:
  /// **'The course of the certificate covers the skill of this node.'**
  String get criterionSkillMatchHint;

  /// No description provided for @approveCertificateCaseWarning.
  ///
  /// In en, this message translates to:
  /// **'The certificate will be verified and the Student\'s node will be completed.'**
  String get approveCertificateCaseWarning;

  /// No description provided for @rejectCertificateCaseWarning.
  ///
  /// In en, this message translates to:
  /// **'The certificate will be rejected. The Student will see your rubric notes.'**
  String get rejectCertificateCaseWarning;

  /// No description provided for @becomeVerifierTitle.
  ///
  /// In en, this message translates to:
  /// **'How to become a Verifier'**
  String get becomeVerifierTitle;

  /// No description provided for @becomeVerifierIntro.
  ///
  /// In en, this message translates to:
  /// **'You are not a Verifier yet. This is how you become one:'**
  String get becomeVerifierIntro;

  /// No description provided for @becomeVerifierStepPath.
  ///
  /// In en, this message translates to:
  /// **'Complete your learning path in the Student app.'**
  String get becomeVerifierStepPath;

  /// No description provided for @becomeVerifierStepDemonstration.
  ///
  /// In en, this message translates to:
  /// **'Pass the final demonstration with a score of 70 or more.'**
  String get becomeVerifierStepDemonstration;

  /// No description provided for @becomeVerifierStepEnabled.
  ///
  /// In en, this message translates to:
  /// **'You are then enabled as a Verifier in every skill of that path.'**
  String get becomeVerifierStepEnabled;

  /// No description provided for @becomeVerifierNoExam.
  ///
  /// In en, this message translates to:
  /// **'There is no entry exam.'**
  String get becomeVerifierNoExam;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
