import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/moderation/application/bloc/dispute_detail_bloc.dart';
import 'package:skillswap_verifier/moderation/application/bloc/disputes_bloc.dart';
import 'package:skillswap_verifier/moderation/domain/models/dispute.dart';
import 'package:skillswap_verifier/moderation/presentation/views/dispute_detail_view.dart';
import 'package:skillswap_verifier/moderation/presentation/views/disputes_view.dart';

import 'bloc_test.dart' show FakeModerationRepository, reportDisputeJson;
import 'rules_test_helpers.dart';

void main() {
  setUpAll(() => L10n.use(L10n.latinAmericanSpanish));

  group('S3 · reporte de una decisión', () {
    test('la disputa de un reporte trae el caso, la decisión reportada, sus notas y el motivo', () {
      final dispute = Dispute.fromJson(reportDisputeJson(3));
      expect(dispute.isUserReport, isTrue);
      expect(dispute.caseCode, 'SK-2057');
      expect(dispute.reportedVerifierUserId, 12);
      expect(dispute.reportedDecision, 'Rejected');
      expect(dispute.reportedNotes, 'Funcionalidad: Insuficiente');
      expect(dispute.sourceLabel, 'Reporte de un Estudiante');
      // El motivo es texto libre del Estudiante: no se parte por las comas como los motivos del certificado
      expect(Dispute.fromJson({...reportDisputeJson(3), 'reason': 'No miró el video, y fue grosero'}).reasons,
          ['No miró el video, y fue grosero']);
    });

    test('un reporte resuelto dice si se desestimó o si se sancionó al Verificador', () {
      expect(Dispute.fromJson(reportDisputeJson(3, resolved: true, outcome: 'Dismissed')).outcomeLabel,
          'Reporte desestimado');
      expect(Dispute.fromJson(reportDisputeJson(3, resolved: true, outcome: 'Sanctioned')).outcomeLabel,
          'Verificador sancionado');
    });

    test('sin verificationCaseId el caso reportado sale de sourceReferenceId', () {
      final json = reportDisputeJson(3)..remove('verificationCaseId');
      expect(Dispute.fromJson(json).caseCode, 'SK-2057');
    });

    test('un certificado sospechoso sigue siendo un certificado, con el nombre viejo o el nuevo del origen', () {
      for (final source in ['CertificateReview', 'SuspiciousCertificate']) {
        final dispute = Dispute.fromJson({
          'id': 1, 'sourceType': source, 'sourceReferenceId': 9, 'reason': 'DuplicateFile', 'status': 'Pending',
        });
        expect(dispute.isUserReport, isFalse);
        expect(dispute.sourceLabel, 'Certificado sospechoso');
      }
    });

    group('DisputeDetailBloc', () {
      Future<(DisputeDetailBloc, FakeModerationRepository)> loaded({bool userReport = true}) async {
        final repo = FakeModerationRepository()..userReport = userReport;
        final bloc = DisputeDetailBloc(moderationRepository: repo)..add(const DisputeEvidenceRequested(3));
        await expectLater(bloc.stream, emitsInOrder([isA<DisputeDetailLoading>(), isA<DisputeDetailLoaded>()]));
        return (bloc, repo);
      }

      test('sanciona al Verificador con Sanctioned y las observaciones sin espacios sobrantes', () async {
        final (bloc, repo) = await loaded();
        bloc.add(const ReportResolutionSubmitted(sanction: true, notes: '  Ignoró la evidencia  '));
        await expectLater(
          bloc.stream,
          emitsInOrder([
            isA<DisputeDetailLoaded>().having((s) => s.submitting, 'submitting', true),
            isA<DisputeResolved>().having((s) => s.resolved.outcomeLabel, 'outcome', 'Verificador sancionado'),
          ]),
        );
        expect(repo.resolvedId, 3);
        expect(repo.sentOutcome, 'Sanctioned');
        expect(repo.sentNotes, 'Ignoró la evidencia');
        await bloc.close();
      });

      test('desestima el reporte con Dismissed', () async {
        final (bloc, repo) = await loaded();
        bloc.add(const ReportResolutionSubmitted(sanction: false, notes: 'La decisión fue correcta'));
        await expectLater(bloc.stream, emitsInOrder([isA<DisputeDetailLoaded>(), isA<DisputeResolved>()]));
        expect(repo.sentOutcome, 'Dismissed');
        await bloc.close();
      });

      test('exige observaciones para resolver un reporte, sin llamar al backend', () async {
        final (bloc, repo) = await loaded();
        bloc.add(const ReportResolutionSubmitted(sanction: true, notes: '  '));
        await expectLater(
          bloc.stream,
          emits(isA<DisputeDetailLoaded>().having((s) => s.error, 'error', 'Escribe tus observaciones antes de decidir')),
        );
        expect(repo.resolvedId, isNull);
        await bloc.close();
      });

      test('la decisión de un certificado no aplica a un reporte, ni la de un reporte a un certificado', () async {
        final (reportBloc, reportRepo) = await loaded();
        reportBloc.add(const DisputeResolutionSubmitted(verify: true, notes: 'Está bien'));
        final (certificateBloc, certificateRepo) = await loaded(userReport: false);
        certificateBloc.add(const ReportResolutionSubmitted(sanction: true, notes: 'Está mal'));
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(reportRepo.resolvedId, isNull);
        expect(certificateRepo.resolvedId, isNull);
        await reportBloc.close();
        await certificateBloc.close();
      });
    });

    testWidgets('el senior ve el caso reportado y sanciona con observaciones', (tester) async {
      final repo = FakeModerationRepository()..userReport = true;
      await tester.pumpWidget(launchFrom(BlocProvider(
        create: (_) => DisputeDetailBloc(moderationRepository: repo)..add(const DisputeEvidenceRequested(3)),
        child: const DisputeDetailView(),
      )));
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.text('SK-2057'), findsOneWidget);
      expect(find.text('Rechazado'), findsOneWidget);
      expect(find.text('Funcionalidad: Insuficiente'), findsOneWidget);
      expect(find.text('No revisó la evidencia, solo rechazó'), findsOneWidget);
      expect(find.text('Sancionar le resta 25 puntos de confiabilidad al Verificador.'), findsOneWidget);
      expect(find.text('Verificar certificado'), findsNothing);

      final sanction = find.widgetWithText(FilledButton, 'Sancionar');
      // La lista construye los botones del final solo al desplazarse hasta ellos
      await tester.scrollUntilVisible(sanction, 300);
      await tester.tap(sanction);
      await tester.pumpAndSettle();
      expect(find.text('¿Sancionar al Verificador?'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'No abrió la evidencia');
      await tester.tap(find.widgetWithText(FilledButton, 'Sancionar').last);
      // Mientras el aviso está abierto, detrás gira el indicador de envío: se avanzan cuadros en vez de esperar a que pare
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(repo.sentOutcome, 'Sanctioned');
      expect(repo.sentNotes, 'No abrió la evidencia');
      expect(find.text('Verificador sancionado'), findsOneWidget);
    });

    testWidgets('un certificado sospechoso se sigue verificando o rechazando como antes', (tester) async {
      final repo = FakeModerationRepository();
      await tester.pumpWidget(launchFrom(BlocProvider(
        create: (_) => DisputeDetailBloc(moderationRepository: repo)..add(const DisputeEvidenceRequested(7)),
        child: const DisputeDetailView(),
      )));
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.text('Sancionar'), findsNothing);
      final verify = find.widgetWithText(FilledButton, 'Verificar certificado');
      // La lista construye los botones del final solo al desplazarse hasta ellos
      await tester.scrollUntilVisible(verify, 300);
      await tester.tap(verify);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'El archivo es original');
      await tester.tap(find.widgetWithText(FilledButton, 'Verificar').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(repo.sentOutcome, 'Upheld');
    });

    testWidgets('la lista nombra el reporte por su caso y muestra el motivo del Estudiante', (tester) async {
      final repo = FakeModerationRepository()..userReport = true;
      await tester.pumpWidget(launchFrom(BlocProvider(
        create: (_) => DisputesBloc(moderationRepository: repo)..add(const DisputesRequested()),
        child: const DisputesView(),
      )));
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.text('Reporte del caso SK-2057'), findsOneWidget);
      expect(find.text('Motivo del Estudiante'), findsOneWidget);
      expect(find.text('No revisó la evidencia, solo rechazó'), findsOneWidget);
      expect(find.text('Por qué es sospechoso'), findsNothing);
    });
  });
}
