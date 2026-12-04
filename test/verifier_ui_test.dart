import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/application/bloc/cases_bloc.dart';
import 'package:skillswap_verifier/assessment/application/bloc/final_demonstrations_bloc.dart';
import 'package:skillswap_verifier/assessment/domain/models/verifier_profile.dart';
import 'package:skillswap_verifier/assessment/presentation/views/cases_view.dart';
import 'package:skillswap_verifier/iam/application/bloc/session_bloc.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/recognition/application/bloc/store_bloc.dart';
import 'package:skillswap_verifier/recognition/application/bloc/wallet_bloc.dart';
import 'package:skillswap_verifier/recognition/presentation/views/skillcredits_view.dart';
import 'package:skillswap_verifier/recognition/presentation/views/store_view.dart';
import 'package:skillswap_verifier/reputation/domain/models/verifier_reliability.dart';
import 'package:skillswap_verifier/service_locator.dart';
import 'package:skillswap_verifier/shared/domain/services/device_authenticator.dart';
import 'package:skillswap_verifier/shared/domain/utils/formatters.dart';
import 'package:skillswap_verifier/shared/presentation/design/app_colors.dart';
import 'package:skillswap_verifier/shared/presentation/design/app_theme.dart';

import 'bloc_test.dart'
    show FakeAuthRepository, FakeCaseRepository, FakeDeviceAuthenticator, FakeRecognitionRepository, FakeReputationRepository;
import 'final_demonstration_test.dart' show FakeDemonstrationRepository;

const _manySkills = [
  'oop', 'git-version-control', 'html-css', 'javascript', 'typescript', 'react', 'vue', 'angular', 'docker-containers',
];

class _ReliableReputation extends FakeReputationRepository {
  _ReliableReputation() : super(senior: false);

  @override
  Future<VerifierReliability?> getReliability(int verifierUserId) async => VerifierReliability.fromJson({
        'id': 1, 'verifierUserId': verifierUserId, 'resolvedCasesCount': 100, 'overturnedDecisionsCount': 0,
        'sanctionsCount': 0, 'score': 100, 'rank': 'Gold', 'seniorVerifier': false, 'missedDeadlinesCount': 0,
      });
}

Widget _app(Widget home, {required FakeCaseRepository cases}) => MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SessionBloc(authRepository: FakeAuthRepository())),
        BlocProvider(
          create: (_) => CasesBloc(
            userId: 7,
            caseRepository: cases,
            reputationRepository: _ReliableReputation(),
            recognitionRepository: FakeRecognitionRepository(),
          )..add(const CasesRequested()),
        ),
        BlocProvider(
          create: (_) => FinalDemonstrationsBloc(repository: FakeDemonstrationRepository()..assigned = [])
            ..add(const FinalDemonstrationsRequested()),
        ),
        BlocProvider(
          create: (_) => WalletBloc(userId: 7, recognitionRepository: FakeRecognitionRepository())
            ..add(const WalletRequested()),
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        home: home,
      ),
    );

FakeCaseRepository _casesWith(List<String> skills, {bool available = true}) => FakeCaseRepository()
  ..profile = VerifierProfile.fromJson({
    'id': 1, 'verifierUserId': 7, 'skillTags': skills, 'available': available, 'verified': true,
    'rating': 0.0, 'reviewCount': 0, 'suspended': false,
  });

void main() {
  group('skill names', () {
    test('come from the skill catalog, written as the backend names them', () {
      expect(skillLabel('oop'), 'Object-oriented programming');
      expect(skillLabel('git-version-control'), 'Git and version control');
      expect(skillLabel('ddd-clean-architecture'), 'Domain-Driven Design and clean architecture');
    });

    test('a tag outside the catalog is still made readable', () {
      expect(skillLabel('python-data-science'), 'Python data science');
    });

    test('the summary shows the first skill and how many more there are', () {
      expect(skillsSummary(const ['oop']), 'Object-oriented programming');
      expect(skillsSummary(const ['oop', 'git-version-control', 'html-css']), 'Object-oriented programming · +2 more');
      expect(skillsSummary(const []), '');
    });
  });

  test('initials of the avatar', () {
    expect(initialsOf('Rodrigo Castillo'), 'RC');
    expect(initialsOf('victest'), 'VI');
    expect(initialsOf(''), '?');
  });

  test('the selected tab uses the light indigo pill and the primary color, as in the mock-ups', () {
    final theme = AppTheme.light().navigationBarTheme;
    expect(theme.indicatorColor, AppColors.primaryContainer);
    final selected = theme.iconTheme!.resolve({WidgetState.selected});
    final idle = theme.iconTheme!.resolve(<WidgetState>{});
    expect(selected!.color, AppColors.primary);
    expect(idle!.color, AppColors.textSecondary);
    final selectedLabel = theme.labelTextStyle!.resolve({WidgetState.selected});
    expect(selectedLabel!.color, AppColors.primary);
  });

  test('selected segments and chips use the light indigo container with readable text, not the dark navy', () {
    final scheme = AppTheme.light().colorScheme;
    expect(scheme.secondaryContainer, AppColors.primaryContainer);
    expect(scheme.onSecondaryContainer, AppColors.primaryDark);
  });

  testWidgets('the selected segment of a SegmentedButton is light indigo', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: SegmentedButton<bool>(
          segments: const [ButtonSegment(value: true, label: Text('Pending')), ButtonSegment(value: false, label: Text('Resolved'))],
          selected: const {true},
          onSelectionChanged: (_) {},
        ),
      ),
    ));
    final material = tester.widget<Material>(
      find.ancestor(of: find.text('Pending'), matching: find.byType(Material)).first,
    );
    expect(material.color, AppColors.primaryContainer);
  });

  group('home', () {
    testWidgets('the availability card is one line with a switch, not the whole list of skills', (tester) async {
      final cases = _casesWith(_manySkills);
      await tester.pumpWidget(_app(const CasesView(), cases: cases));
      await tester.pumpAndSettle();

      expect(find.text('Object-oriented programming'), findsOneWidget);
      expect(find.text(' · +8 more'), findsOneWidget);
      expect(find.textContaining('Git and version control'), findsNothing);
      final toggle = find.byType(Switch);
      expect(toggle, findsOneWidget);
      expect(tester.widget<Switch>(toggle).value, isTrue);

      await tester.tap(toggle);
      await tester.pumpAndSettle();
      expect(cases.sentAvailability, isFalse);
    });

    testWidgets('resolved cases come from the reliability, the same number Metrics shows', (tester) async {
      await tester.pumpWidget(_app(const CasesView(), cases: _casesWith(const ['oop'])));
      await tester.pumpAndSettle();
      final resolved = find.ancestor(of: find.text('Resolved'), matching: find.byType(Column)).first;
      expect(find.descendant(of: resolved, matching: find.text('100')), findsOneWidget);
    });

    testWidgets('sign out lives in the avatar menu', (tester) async {
      await tester.pumpWidget(_app(const CasesView(), cases: _casesWith(const ['oop'])));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.logout), findsNothing);
      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      expect(find.text('Sign out'), findsOneWidget);
    });
  });

  group('SkillCredits', () {
    testWidgets('the balance card only shows the balance; the store is a section with its benefits', (tester) async {
      getIt.registerFactory<StoreBloc>(
        () => StoreBloc(recognitionRepository: FakeRecognitionRepository(), deviceAuthenticator: FakeDeviceAuthenticator(DeviceAuthResult.confirmed)),
      );
      addTearDown(getIt.reset);
      await tester.pumpWidget(_app(const SkillCreditsView(), cases: _casesWith(const ['oop'])));
      await tester.pumpAndSettle();

      expect(find.text("SkillCredits can't be bought or transferred: you earn them by resolving cases."), findsOneWidget);
      expect(find.widgetWithText(OutlinedButton, 'Benefits store'), findsNothing);
      expect(find.byTooltip('Share achievement'), findsOneWidget);
      expect(find.text('Badge'), findsOneWidget);

      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();
      expect(find.byType(StoreView), findsOneWidget);
    });
  });
}
