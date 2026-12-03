import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/domain/models/review_deadline_policy.dart';
import 'package:skillswap_verifier/assessment/domain/models/rubric.dart';
import 'package:skillswap_verifier/iam/application/bloc/session_bloc.dart';
import 'package:skillswap_verifier/iam/presentation/views/login_view.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/main.dart';
import 'package:skillswap_verifier/moderation/domain/models/dispute.dart';
import 'package:skillswap_verifier/reputation/domain/models/verifier_reliability.dart';
import 'package:skillswap_verifier/shared/domain/utils/formatters.dart';
import 'package:skillswap_verifier/shared/infrastructure/network/language_interceptor.dart';

import 'bloc_test.dart' show FakeAuthRepository;

Map<String, dynamic> _arb(String name) =>
    jsonDecode(File('lib/l10n/$name').readAsStringSync()) as Map<String, dynamic>;

Set<String> _keys(Map<String, dynamic> arb) => {for (final k in arb.keys) if (!k.startsWith('@')) k};

void main() {
  tearDown(() => L10n.use(L10n.english));

  group('Idiomas de la app', () {
    test('el inglés es el idioma por defecto y el de respaldo', () {
      expect(L10n.supportedLocales.first, const Locale('en', 'US'));
      expect(L10n.current.localeName, 'en');
      expect(L10n.languageTag, 'en-US');

      L10n.use(const Locale('fr', 'FR'));
      expect(L10n.current.appTitle, 'SkillSwap Verifier');
    });

    test('cualquier español usa es_419 y pide al backend sus mensajes en es-419', () {
      L10n.use(const Locale('es', 'PE'));
      expect(L10n.current.localeName, 'es_419');
      expect(L10n.current.appTitle, 'SkillSwap Verificador');
      expect(L10n.languageTag, 'es-419');
    });

    test('es_419 traduce todas las claves de la plantilla en inglés', () {
      final english = _keys(_arb('app_en.arb'));
      expect(_keys(_arb('app_es_419.arb')), english);
      expect(_keys(_arb('app_es.arb')), english);
    });
  });

  group('Etiquetas del dominio en inglés', () {
    test('plazo de revisión y fechas en formato en_US', () {
      final now = DateTime(2026, 10, 27, 10);
      expect(dueLabel(DateTime(2026, 10, 27, 16), now: now), 'Due in 6 h');
      expect(dueLabel(DateTime(2026, 10, 28, 11), now: now), 'Due in 1 day');
      expect(dueLabel(DateTime(2026, 10, 29, 10, 30), now: now), 'Due in 2 days');
      expect(dueLabel(DateTime(2026, 10, 26), now: now), 'Overdue');
      expect(isOverdue(DateTime(2026, 10, 26), now: now), isTrue);
      expect(shortDay(DateTime(2026, 3, 5)), '03/05/2026');
    });

    test('rúbrica, plazo de actividad, disputas y rango', () {
      expect(RubricLevel.values.map((l) => l.label), ['Insufficient', 'Basic', 'Good', 'Excellent']);
      expect(rubricFor(miniProject: true).first.name, 'Functionality');

      final free = ReviewDeadlinePolicy.fromJson({'plan': 'Free', 'amount': 1, 'unit': 'BusinessDays'});
      expect(free.planLabel, 'Free plan');
      expect(free.amountLabel, '1 business day');
      expect(ReviewDeadlinePolicy.fromJson({'plan': 'Premium', 'amount': 24, 'unit': 'Hours'}).amountLabel, '24 hours');

      final dispute = Dispute.fromJson({
        'id': 1, 'sourceType': 'CertificateReview', 'sourceReferenceId': 9, 'reason': 'DuplicateFile',
        'status': 'Resolved', 'outcome': 'Upheld',
      });
      expect(dispute.sourceLabel, 'Suspicious certificate');
      expect(dispute.outcomeLabel, 'Certificate verified');
      expect(dispute.reasons, ['This file is identical to one already registered by another Student']);
      expect(rankName('Gold'), 'Gold');
    });
  });

  test('el interceptor manda el idioma de la app en Accept-Language', () {
    final options = RequestOptions(path: '/api/v1/verification-cases');
    LanguageInterceptor(() => 'es-419').onRequest(options, RequestInterceptorHandler());
    expect(options.headers['Accept-Language'], 'es-419');
  });

  group('Pantallas traducidas y accesibles', () {
    Widget login(Locale locale) => BlocProvider(
          create: (_) => SessionBloc(authRepository: FakeAuthRepository()),
          child: MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: L10n.supportedLocales,
            home: const LoginView(),
          ),
        );

    testWidgets('el login sale en inglés y anuncia el logo y el botón de la contraseña', (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(login(const Locale('en', 'US')));

      expect(find.text('Sign in'), findsWidgets);
      expect(find.text('Username'), findsOneWidget);
      expect(find.bySemanticsLabel('SkillSwap logo'), findsOneWidget);
      expect(find.bySemanticsLabel('Show password'), findsOneWidget);
      // El botón para ver la contraseña cumple el área táctil mínima de 48 dp
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      semantics.dispose();
    });

    testWidgets('el login sale en español latinoamericano', (tester) async {
      await tester.pumpWidget(login(const Locale('es', '419')));

      expect(find.text('Inicia sesión'), findsOneWidget);
      expect(find.text('Contraseña'), findsOneWidget);
      expect(find.bySemanticsLabel('Mostrar contraseña'), findsOneWidget);
    });

    testWidgets('la app sigue el idioma del teléfono y lo comparte con los BLoCs', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('es', 'PE')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(BlocProvider(
        create: (_) => SessionBloc(authRepository: FakeAuthRepository()),
        child: const SkillSwapVerifierApp(),
      ));

      expect(find.text('Verificador'), findsOneWidget);
      expect(L10n.current.localeName, 'es_419');
      expect(L10n.current.sessionExpired, 'Tu sesión venció. Inicia sesión de nuevo');
    });
  });
}
