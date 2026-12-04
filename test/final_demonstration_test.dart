import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/application/bloc/cases_bloc.dart';
import 'package:skillswap_verifier/assessment/application/bloc/demonstration_review_bloc.dart';
import 'package:skillswap_verifier/assessment/application/bloc/final_demonstrations_bloc.dart';
import 'package:skillswap_verifier/assessment/domain/models/final_demonstration.dart';
import 'package:skillswap_verifier/assessment/domain/models/verifier_profile.dart';
import 'package:skillswap_verifier/assessment/domain/repositories/final_demonstration_repository.dart';
import 'package:skillswap_verifier/assessment/infrastructure/repositories/final_demonstration_repository_impl.dart';
import 'package:skillswap_verifier/assessment/presentation/views/cases_view.dart';
import 'package:skillswap_verifier/iam/application/bloc/session_bloc.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/service_locator.dart';
import 'package:skillswap_verifier/shared/infrastructure/network/api_exception.dart';

import 'bloc_test.dart'
    show FakeAuthRepository, FakeCaseRepository, FakeRecognitionRepository, FakeReputationRepository;

Map<String, dynamic> demonstrationJson({String status = 'VideoSubmitted', int? score, String? feedback}) => {
  'id': 1,
  'studentId': 3,
  'learningPathId': 5,
  'skillTag': 'git-version-control',
  'verifierUserId': 7,
  'modality': 'AdvancedProject',
  'scheduledAt': '2026-12-07T03:00:00Z',
  'status': status,
  'hasVideo': status != 'Scheduled',
  'videoContentType': 'video/mp4',
  'videoSubmittedAt': '2026-12-04T15:01:54Z',
  'score': score,
  'feedback': feedback,
  'reviewedAt': null,
};

class FakeDemonstrationRepository implements FinalDemonstrationRepository {
  List<FinalDemonstration> assigned = [FinalDemonstration.fromJson(demonstrationJson())];
  int? sentScore;
  String? sentFeedback;
  int reviews = 0;

  @override
  Future<List<FinalDemonstration>> getAssigned() async => assigned;

  @override
  Future<DemonstrationVideo> getVideo(int demonstrationId) async =>
      const DemonstrationVideo(url: 'https://videos.test/demo.mp4');

  @override
  Future<FinalDemonstration> review(int demonstrationId, {required int score, String? feedback}) async {
    reviews++;
    sentScore = score;
    sentFeedback = feedback;
    return FinalDemonstration.fromJson(
      demonstrationJson(status: score >= 70 ? 'Approved' : 'Rejected', score: score, feedback: feedback),
    );
  }
}

// Captures the outgoing request and answers with [status] and [body].
class RecordingAdapter implements HttpClientAdapter {
  final int status;
  final Object body;
  RequestOptions? request;

  RecordingAdapter({this.status = 200, required this.body});

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  tearDown(() => L10n.use(L10n.english));

  group('FinalDemonstrationRepositoryImpl', () {
    FinalDemonstrationRepositoryImpl repositoryWith(RecordingAdapter adapter) => FinalDemonstrationRepositoryImpl(
      dio: Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = adapter,
    );

    test('lists the demonstrations assigned to the verifier', () async {
      final adapter = RecordingAdapter(body: [demonstrationJson()]);
      final list = await repositoryWith(adapter).getAssigned();
      expect(adapter.request!.path, '/api/v1/final-demonstrations/assigned');
      expect(list.single.awaitsReview, isTrue);
      expect(list.single.skillTag, 'git-version-control');
    });

    test('asks for a fresh link of the video', () async {
      final adapter = RecordingAdapter(body: {'url': 'https://videos.test/1.mp4', 'contentType': 'video/mp4'});
      final video = await repositoryWith(adapter).getVideo(1);
      expect(adapter.request!.path, '/api/v1/final-demonstrations/1/video');
      expect(video.url, 'https://videos.test/1.mp4');
    });

    test('sends the score and the trimmed feedback, and leaves out an empty feedback', () async {
      final adapter = RecordingAdapter(body: demonstrationJson(status: 'Approved', score: 85));
      final repository = repositoryWith(adapter);
      final reviewed = await repository.review(1, score: 85, feedback: '  Good work  ');
      expect(adapter.request!.method, 'PATCH');
      expect(adapter.request!.path, '/api/v1/final-demonstrations/1/review');
      expect(adapter.request!.data, {'score': 85, 'feedback': 'Good work'});
      expect(reviewed.isApproved, isTrue);

      await repository.review(1, score: 85, feedback: '   ');
      expect(adapter.request!.data, {'score': 85});
    });

    test('a demonstration that was already scored answers 409 with its own message', () async {
      final adapter = RecordingAdapter(status: 409, body: {'detail': 'conflict'});
      expect(
        () => repositoryWith(adapter).review(1, score: 80),
        throwsA(
          isA<ApiException>()
              .having((e) => e.status, 'status', 409)
              .having((e) => e.message, 'message', 'This demonstration was already scored'),
        ),
      );
    });
  });

  group('validateDemonstrationReview', () {
    test('the score must be between 0 and 100', () {
      expect(validateDemonstrationReview(null, ''), 'Enter a score from 0 to 100.');
      expect(validateDemonstrationReview(101, ''), 'Enter a score from 0 to 100.');
      expect(validateDemonstrationReview(-1, 'x'), 'Enter a score from 0 to 100.');
      expect(validateDemonstrationReview(0, 'Missing parts'), isNull);
      expect(validateDemonstrationReview(100, ''), isNull);
    });

    test('70 or more approves without a comment; less needs one', () {
      expect(validateDemonstrationReview(70, ''), isNull);
      expect(validateDemonstrationReview(69, '  '), 'Add a comment to explain why you reject the demonstration.');
      expect(validateDemonstrationReview(69, 'Missing tests'), isNull);
    });

    test('the comment has at most 1000 characters', () {
      expect(validateDemonstrationReview(80, 'a' * 1000), isNull);
      expect(validateDemonstrationReview(80, 'a' * 1001), 'The comment can have up to 1000 characters.');
    });
  });

  group('DemonstrationReviewBloc', () {
    test('a rejection without a comment is not sent', () async {
      final repository = FakeDemonstrationRepository();
      final bloc = DemonstrationReviewBloc(repository: repository, demonstration: repository.assigned.single);
      bloc.add(const DemonstrationReviewSubmitted(score: 40, feedback: ''));
      final state = await bloc.stream.first;
      expect(state.error, 'Add a comment to explain why you reject the demonstration.');
      expect(state.reviewed, isFalse);
      expect(repository.reviews, 0);
      await bloc.close();
    });

    test('a valid score is recorded and the demonstration is closed', () async {
      final repository = FakeDemonstrationRepository();
      final bloc = DemonstrationReviewBloc(repository: repository, demonstration: repository.assigned.single);
      bloc.add(const DemonstrationReviewSubmitted(score: 40, feedback: 'The repository has no tests'));
      final state = await bloc.stream.firstWhere((s) => s.reviewed);
      expect(repository.sentScore, 40);
      expect(repository.sentFeedback, 'The repository has no tests');
      expect(state.demonstration.status, 'Rejected');
      await bloc.close();
    });

    test('a demonstration still waiting for its video cannot be scored', () async {
      final repository = FakeDemonstrationRepository();
      final scheduled = FinalDemonstration.fromJson(demonstrationJson(status: 'Scheduled'));
      final bloc = DemonstrationReviewBloc(repository: repository, demonstration: scheduled);
      bloc.add(const DemonstrationReviewSubmitted(score: 90, feedback: ''));
      await Future<void>.delayed(Duration.zero);
      expect(repository.reviews, 0);
      await bloc.close();
    });
  });

  test('the home list shows the ones to review first and hides the cancelled ones', () {
    final loaded = FinalDemonstrationsLoaded([
      FinalDemonstration.fromJson(demonstrationJson(status: 'Approved', score: 90)),
      FinalDemonstration.fromJson(demonstrationJson(status: 'Cancelled')),
      FinalDemonstration.fromJson(demonstrationJson(status: 'Scheduled')),
      FinalDemonstration.fromJson(demonstrationJson()),
    ]);
    expect(loaded.visible.map((d) => d.status), ['VideoSubmitted', 'Scheduled', 'Approved']);
    expect(loaded.pending, 1);
  });

  testWidgets('the verifier opens a final demonstration from the home and scores it', (tester) async {
    final demonstrations = FakeDemonstrationRepository();
    getIt.registerLazySingleton<FinalDemonstrationRepository>(() => demonstrations);
    addTearDown(getIt.reset);
    final caseRepository = FakeCaseRepository()
      ..profile = VerifierProfile.fromJson({
        'id': 1,
        'verifierUserId': 7,
        'skillTags': ['git-version-control'],
        'available': true,
        'verified': true,
        'rating': 4.5,
        'reviewCount': 3,
        'suspended': false,
      });

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SessionBloc(authRepository: FakeAuthRepository())),
          BlocProvider(
            create: (_) => CasesBloc(
              userId: 7,
              caseRepository: caseRepository,
              reputationRepository: FakeReputationRepository(senior: false),
              recognitionRepository: FakeRecognitionRepository(),
            )..add(const CasesRequested()),
          ),
          BlocProvider(
            create: (_) =>
                FinalDemonstrationsBloc(repository: demonstrations)..add(const FinalDemonstrationsRequested()),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          home: CasesView(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final card = find.text('Video to review');
    await tester.scrollUntilVisible(card, 200);
    expect(find.text('Final demonstrations'), findsOneWidget);
    expect(find.text('1 to review'), findsOneWidget);
    await tester.tap(card);
    await tester.pumpAndSettle();

    expect(find.text('Watch video'), findsOneWidget);
    // The submit button stays disabled until there is a score
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Submit score')).onPressed, isNull);
    await tester.enterText(find.widgetWithText(TextField, 'Score (0 to 100)'), '85');
    await tester.pump();
    expect(find.text('With this score the demonstration is approved'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Submit score'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Submit score'));
    await tester.pumpAndSettle();
    expect(find.text('Demonstration approved'), findsOneWidget);
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();

    expect(demonstrations.sentScore, 85);
    expect(find.byType(CasesView), findsOneWidget);
  });
}
