import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/application/bloc/case_review_bloc.dart';
import 'package:skillswap_verifier/assessment/domain/models/rubric.dart';
import 'package:skillswap_verifier/assessment/domain/models/verification_case.dart';
import 'package:skillswap_verifier/assessment/domain/models/verifier_profile.dart';
import 'package:skillswap_verifier/assessment/presentation/views/case_review_view.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';

import 'bloc_test.dart' show FakeCaseRepository;
import 'rules_test_helpers.dart';

// S4 · Un certificado de riesgo medio que el Estudiante vinculó a un nodo: se revisa como un caso.
Map<String, dynamic> _certificateCaseJson({String status = 'Assigned', String? decision}) => {
      'id': 3101, 'pathNodeId': 15, 'skillTag': 'sql', 'caseType': 'Certificate', 'status': status,
      'decision': decision, 'evidenceUrl': 'https://files.test/certificado.pdf', 'appealCount': 0,
      'openedAt': '2026-12-01T10:00:00Z', 'reviewDueAt': '2026-12-03T10:00:00Z',
    };

class _CertificateCaseRepository extends FakeCaseRepository {
  _CertificateCaseRepository() {
    profile = VerifierProfile.fromJson({
      'id': 1, 'verifierUserId': 7, 'skillTags': ['sql'], 'available': true, 'verified': true,
      'rating': 4.5, 'reviewCount': 3, 'suspended': false,
    });
  }

  @override
  Future<CaseDetail> getCaseDetail(int caseId) async =>
      CaseDetail(VerificationCase.fromJson(_certificateCaseJson()), null, const []);

  @override
  Future<List<VerificationCase>> getAssignedCases() async => [VerificationCase.fromJson(_certificateCaseJson())];
}

void main() {
  setUpAll(() => L10n.use(L10n.latinAmericanSpanish));

  group('S4 · certificado de riesgo medio como caso', () {
    test('se nombra como certificado por revisar y se califica con su propia rúbrica', () {
      final item = VerificationCase.fromJson(_certificateCaseJson());
      expect(item.isCertificate, isTrue);
      expect(item.typeLabel, 'Certificado por revisar');
      expect(rubricFor(miniProject: false, certificate: true).map((c) => c.name), ['Autenticidad', 'Cubre la habilidad']);
      // Un quiz sigue con su rúbrica de siempre
      expect(rubricFor(miniProject: false).first.name, isNot('Autenticidad'));
    });

    testWidgets('aparece en la lista de casos con su etiqueta', (tester) async {
      await tester.pumpWidget(verifierHome(_CertificateCaseRepository()));
      await tester.pumpAndSettle();
      expect(find.text('Certificado por revisar'), findsOneWidget);
      expect(find.textContaining('SK-3101'), findsOneWidget);
    });

    testWidgets('la revisión muestra el archivo del certificado y se aprueba con la rúbrica', (tester) async {
      final repo = _CertificateCaseRepository();
      await tester.pumpWidget(launchFrom(BlocProvider(
        create: (_) => CaseReviewBloc(caseRepository: repo)..add(const CaseReviewRequested(3101)),
        child: const CaseReviewView(),
      )));
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(OutlinedButton, 'Ver archivo del certificado'), findsOneWidget);
      expect(find.textContaining('Apruébalo si es auténtico'), findsOneWidget);
      final excellent = find.widgetWithText(ChoiceChip, RubricLevel.excellent.label);
      expect(excellent, findsNWidgets(2));
      for (var i = 0; i < 2; i++) {
        await tester.ensureVisible(excellent.at(i));
        await tester.tap(excellent.at(i));
        await tester.pump();
      }
      final approve = find.widgetWithText(FilledButton, 'Aprobar caso');
      await tester.ensureVisible(approve);
      await tester.tap(approve);
      await tester.pumpAndSettle();
      expect(find.text('El certificado quedará verificado y el nodo del Estudiante quedará completado.'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Aprobar'));
      await tester.pumpAndSettle();

      expect(repo.sentDecision, 'Approved');
      expect(repo.sentNotes, contains('Autenticidad: Excelente'));
    });
  });
}
