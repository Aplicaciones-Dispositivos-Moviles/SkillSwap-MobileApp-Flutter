import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skillswap_verifier/assessment/application/bloc/cases_bloc.dart';
import 'package:skillswap_verifier/assessment/application/bloc/final_demonstrations_bloc.dart';
import 'package:skillswap_verifier/assessment/presentation/views/cases_view.dart';
import 'package:skillswap_verifier/iam/application/bloc/session_bloc.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/recognition/application/bloc/wallet_bloc.dart';

import 'bloc_test.dart' show FakeAuthRepository, FakeCaseRepository, FakeRecognitionRepository, FakeReputationRepository;
import 'final_demonstration_test.dart' show FakeDemonstrationRepository;

// Pantallas en español latinoamericano para las pruebas de las reglas de negocio (R1-R9).

// Abre [screen] desde un botón, como lo hacen la lista y las notificaciones, para que pueda cerrarse sola.
Widget launchFrom(Widget screen) => MaterialApp(
      locale: L10n.latinAmericanSpanish,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<bool>(builder: (_) => screen)),
            child: const Text('Abrir'),
          ),
        ),
      ),
    );

Widget verifierHome(FakeCaseRepository cases) => MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SessionBloc(authRepository: FakeAuthRepository())),
        BlocProvider(
          create: (_) => CasesBloc(
            userId: 7,
            caseRepository: cases,
            reputationRepository: FakeReputationRepository(senior: false),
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
      child: const MaterialApp(
        locale: L10n.latinAmericanSpanish,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        home: CasesView(),
      ),
    );
