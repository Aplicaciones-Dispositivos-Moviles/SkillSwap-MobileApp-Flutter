import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/domain/models/review_deadline_policy.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/assessment/domain/models/rubric.dart';
import 'package:skillswap_verifier/assessment/domain/models/verification_case.dart';
import 'package:skillswap_verifier/moderation/domain/models/dispute.dart';
import 'package:skillswap_verifier/moderation/domain/models/dispute_evidence.dart';
import 'package:skillswap_verifier/recognition/domain/models/redeemable_benefit.dart';
import 'package:skillswap_verifier/recognition/domain/models/shareable_credential.dart';
import 'package:skillswap_verifier/recognition/domain/models/wallet.dart';
import 'package:skillswap_verifier/reputation/domain/models/platform_metrics.dart';
import 'package:skillswap_verifier/shared/domain/utils/formatters.dart';
import 'package:skillswap_verifier/shared/infrastructure/network/api_exception.dart';

void main() {
  // Estas pruebas revisan los textos en español latinoamericano (es_419); las de inglés están en l10n_test.dart
  setUpAll(() => L10n.use(L10n.latinAmericanSpanish));

  group('VerificationCase y CaseDetail', () {
    final caseJson = {
      'id': 2041,
      'attemptId': null,
      'submissionId': 9,
      'studentId': 3,
      'verifierUserId': 7,
      'pathNodeId': 15,
      'skillTag': 'python-data-science',
      'caseType': 'MiniProject',
      'status': 'Assigned',
      'decision': null,
      'rubricNotes': null,
      'evidenceUrl': 'https://github.com/est-4821/dashboard-ventas',
      'appealCount': 0,
      'openedAt': '2026-10-06T18:40:00Z',
      'reviewDueAt': '2026-10-08T18:40:00Z',
      'assignedAt': '2026-10-06T18:45:00Z',
      'resolvedAt': null,
    };

    test('lee el caso asignado de un miniproyecto', () {
      final c = VerificationCase.fromJson(caseJson);
      expect(c.code, 'SK-2041');
      expect(c.isMiniProject, isTrue);
      expect(c.isResolved, isFalse);
      expect(c.typeLabel, 'Miniproyecto');
      expect(c.reviewDueAt, DateTime.utc(2026, 10, 8, 18, 40));
    });

    test('el detalle sin intento (miniproyecto) no tiene preguntas falladas', () {
      final d = CaseDetail.fromJson({'verificationCase': caseJson, 'attempt': null, 'failedQuestions': null});
      expect(d.attempt, isNull);
      expect(d.failedQuestions, isEmpty);
    });

    test('el detalle de un quiz trae el intento y la respuesta elegida', () {
      final d = CaseDetail.fromJson({
        'verificationCase': {...caseJson, 'caseType': 'Quiz', 'attemptId': 4, 'submissionId': null},
        'attempt': {'score': 2, 'totalQuestions': 5, 'passed': false, 'weakSubTopic': 'Agregaciones con groupby'},
        'failedQuestions': [
          {'position': 3, 'question': '¿Qué devuelve groupby?', 'answers': ['A', 'B', 'C', 'D'], 'selectedAnswer': 2},
        ],
      });
      expect(d.attempt!.weakSubTopic, 'Agregaciones con groupby');
      expect(d.failedQuestions.single.selectedText, 'C');
      expect(d.verificationCase.typeLabel, 'Quiz no aprobado');
    });
  });

  group('Rúbrica', () {
    // Los criterios se arman en el idioma vigente, así que se leen después de fijar es_419
    late List<RubricCriterion> criteria;
    setUp(() => criteria = rubricFor(miniProject: true));

    test('arma las notas con una línea por criterio y el comentario', () {
      final levels = {for (final c in criteria) c.name: RubricLevel.good};
      final notes = buildRubricNotes(criteria, levels, '  Buen README  ');
      expect(notes.split('\n'), hasLength(criteria.length + 1));
      expect(notes, contains('Funcionamiento: Bueno'));
      expect(notes, endsWith('Comentario: Buen README'));
    });

    test('nunca supera el máximo de 2000 caracteres del backend', () {
      final levels = {for (final c in criteria) c.name: RubricLevel.excellent};
      expect(buildRubricNotes(criteria, levels, 'x' * 3000).length, rubricNotesMaxLength);
    });

    test('sugiere rechazar si algún criterio es Insuficiente', () {
      expect(suggestsApproval({'a': RubricLevel.excellent, 'b': RubricLevel.insufficient}), isFalse);
      expect(suggestsApproval({'a': RubricLevel.good, 'b': RubricLevel.basic}), isTrue);
      expect(suggestsApproval({'a': RubricLevel.basic, 'b': RubricLevel.basic, 'c': RubricLevel.good}), isFalse);
    });
  });

  group('Métricas', () {
    test('la tasa de aprobación es lo contrario de la de fallos', () {
      final d = DifficultyMetrics.fromJson({
        'skills': [
          {'skillTag': 'sql', 'skillName': 'Análisis de datos con SQL', 'attempts': 50, 'failed': 13, 'failureRate': 0.26},
        ],
        'subTopics': [],
      });
      expect(d.skills.single.approvalRate, closeTo(0.74, 1e-9));
    });

    test('porcentaje dentro del plazo y nombre por defecto', () {
      final v = verifierMetricsFromJson({
        'verifiers': [
          {'verifierUserId': 9, 'fullName': null, 'score': 92, 'rank': 'Gold', 'resolvedCasesCount': 20,
           'overturnedDecisionsCount': 0, 'missedDeadlinesCount': 1, 'seniorVerifier': true, 'suspended': false,
           'averageResolutionHours': 5.5},
          {'verifierUserId': 10, 'fullName': 'Camila Rojas', 'score': 80, 'rank': 'Silver', 'resolvedCasesCount': 0,
           'overturnedDecisionsCount': 0, 'missedDeadlinesCount': 0, 'seniorVerifier': false, 'suspended': false,
           'averageResolutionHours': null},
        ],
      });
      expect(v.first.displayName, 'Verificador #9');
      expect(v.first.onTimePercent, 95);
      expect(v.last.onTimePercent, isNull);
    });
  });

  test('la publicación agrega el enlace solo si el texto no lo trae', () {
    final base = {'skillTag': 'sql', 'skillName': 'SQL', 'token': 't', 'url': 'https://skillswap.pe/c/t', 'createdAt': null};
    expect(ShareableCredential.fromJson({...base, 'shareText': 'Verifiqué SQL https://skillswap.pe/c/t'}).publication,
        'Verifiqué SQL https://skillswap.pe/c/t');
    expect(ShareableCredential.fromJson({...base, 'shareText': 'Verifiqué SQL'}).publication,
        'Verifiqué SQL\nhttps://skillswap.pe/c/t');
  });

  group('Plazo de actividad', () {
    test('lee la política y nombra el plan y el plazo', () {
      final premium = ReviewDeadlinePolicy.fromJson({
        'plan': 'Premium', 'amount': 24, 'unit': 'Hours', 'definedBySenior': true,
        'updatedByUserId': 7, 'updatedAt': '2026-11-25T15:00:00Z',
      });
      expect(premium.planLabel, 'Plan mensual');
      expect(premium.amountLabel, '24 horas');
      expect(premium.definedBySenior, isTrue);
      expect(premium.updatedAt, isNotNull);
    });

    test('plazo por defecto del plan gratuito, sin definir por un senior', () {
      final free = ReviewDeadlinePolicy.fromJson({
        'plan': 'Free', 'amount': 1, 'unit': 'BusinessDays', 'definedBySenior': false,
        'updatedByUserId': null, 'updatedAt': null,
      });
      expect(free.planLabel, 'Plan gratuito');
      expect(free.amountLabel, '1 día hábil');
      expect(free.definedBySenior, isFalse);
      expect(free.updatedAt, isNull);
      expect(ReviewDeadlinePolicy.fromJson({'plan': 'Free', 'amount': 3, 'unit': 'BusinessDays'}).amountLabel,
          '3 días hábiles');
    });
  });

  group('Disputa', () {
    final json = {
      'id': 12,
      'sourceType': 'CertificateReview',
      'sourceReferenceId': 77,
      'reason': 'DuplicateFile, HolderNameMismatch',
      'status': 'Pending',
      'outcome': null,
      'resolutionNotes': null,
      'assignedVerifierUserId': 7,
      'assignedToSenior': true,
      'assignedAt': '2026-11-20T10:05:00Z',
      'raisedAt': '2026-11-20T10:00:00Z',
      'resolvedAt': null,
    };

    test('lee la disputa pendiente y traduce los motivos', () {
      final dispute = Dispute.fromJson(json);
      expect(dispute.id, 12);
      expect(dispute.sourceLabel, 'Certificado sospechoso');
      expect(dispute.isPending, isTrue);
      expect(dispute.outcomeLabel, isNull);
      expect(dispute.reasons, [
        'Este archivo es idéntico a uno ya registrado por otro Estudiante',
        'El titular del certificado no coincide con el nombre real de la cuenta',
      ]);
    });

    test('una disputa resuelta dice cómo quedó el certificado', () {
      final upheld = Dispute.fromJson({...json, 'status': 'Resolved', 'outcome': 'Upheld'});
      final overturned = Dispute.fromJson({...json, 'status': 'Resolved', 'outcome': 'Overturned'});
      expect(upheld.isPending, isFalse);
      expect(upheld.outcomeLabel, 'Certificado verificado');
      expect(overturned.outcomeLabel, 'Certificado rechazado');
    });

    test('un motivo desconocido se muestra tal cual y uno vacío se ignora', () {
      expect(Dispute.fromJson({...json, 'reason': 'NuevaRegla,'}).reasons, ['NuevaRegla']);
    });
  });

  group('Evidencia de la disputa', () {
    final certificate = {
      'id': 77,
      'holderName': 'Ana Pérez',
      'institutionName': 'Coursera',
      'courseName': 'SQL básico',
      'issueDate': '2026-03-05',
      'certificateNumber': 'C-123',
      'verificationCode': 'V-9',
      'verificationUrl': 'https://coursera.org/verify/V-9',
      'status': 'Suspicious',
      'riskLevel': 'HighRisk',
      'holderNameMismatch': true,
      'createdAt': '2026-11-20T09:00:00Z',
      'fileUrl': 'https://files.test/c.pdf',
    };
    final dispute = {
      'id': 12, 'sourceType': 'CertificateReview', 'sourceReferenceId': 77, 'reason': 'DuplicateFile',
      'status': 'Pending',
    };

    test('lee el certificado en revisión con su fecha y su riesgo', () {
      final evidence = DisputeEvidence.fromJson({'dispute': dispute, 'certificate': certificate});
      final cert = evidence.certificate!;
      expect(evidence.dispute.id, 12);
      expect(cert.issueDateLabel, '05/03/2026');
      expect(cert.riskLabel, 'Riesgo alto');
      expect(cert.holderNameMismatch, isTrue);
      expect(cert.fileUrl, 'https://files.test/c.pdf');
    });

    test('el certificado puede venir null y los riesgos se nombran en español', () {
      expect(DisputeEvidence.fromJson({'dispute': dispute, 'certificate': null}).certificate, isNull);
      expect(CertificateEvidence.fromJson({...certificate, 'riskLevel': 'LowRisk'}).riskLabel, 'Riesgo bajo');
      expect(CertificateEvidence.fromJson({...certificate, 'riskLevel': 'Review'}).riskLabel, 'Requiere revisión');
    });

    test('dice si el titular coincidió, no coincidió o no se pudo comparar', () {
      expect(CertificateEvidence.fromJson({...certificate, 'holderNameComparison': 'Match'}).holderNameComparison, 'Match');
      expect(CertificateEvidence.fromJson({...certificate, 'holderNameComparison': 'NotComparable'}).holderNameComparison,
          'NotComparable');
    });

    test('sin el campo nuevo se deduce de holderNameMismatch', () {
      expect(CertificateEvidence.fromJson(certificate).holderNameComparison, 'Mismatch');
      expect(CertificateEvidence.fromJson({...certificate, 'holderNameMismatch': false}).holderNameComparison,
          'NotComparable');
    });

    test('lista los datos que el OCR no pudo leer', () {
      expect(CertificateEvidence.fromJson(certificate).unreadFields, isEmpty);
      final unread = CertificateEvidence.fromJson({
        ...certificate,
        'holderName': null,
        'certificateNumber': '',
        'verificationCode': null,
        'issueDate': null,
      });
      expect(unread.holderUnread, isTrue);
      expect(unread.unreadFields, ['titular', 'fecha de emisión', 'número de certificado', 'código de verificación']);
    });

    test('lee los certificados ya registrados que coinciden, sin datos de su dueño', () {
      final evidence = DisputeEvidence.fromJson({
        'dispute': dispute,
        'certificate': certificate,
        'matches': [
          {
            'certificateId': 31,
            'matchedBy': ['DuplicateFile', 'DuplicateVerificationCode'],
            'holderName': 'Víctor Alberca',
            'institutionName': 'Instituto de Tecnología Andina',
            'courseName': 'UX/UI Design',
            'issueDate': '2026-10-20',
            'certificateNumber': null,
            'verificationCode': 'ITA-UXD-2026-0421',
            'status': 'Unverified',
            'createdAt': '2026-11-26T07:32:00Z',
            'fileUrl': 'https://files.test/original.pdf',
          },
          {'certificateId': 32, 'matchedBy': ['DuplicateCertificateNumber'], 'status': 'Verified', 'fileUrl': null},
        ],
      });
      final first = evidence.matches.first;
      expect(evidence.matches.length, 2);
      expect(first.matchedByLabels, ['Mismo archivo', 'Mismo código de verificación']);
      expect(first.statusLabel, 'Sin verificar');
      expect(first.hasFile, isTrue);
      expect(evidence.matches.last.statusLabel, 'Verificado');
      expect(evidence.matches.last.hasFile, isFalse);
    });

    test('un backend sin matches se lee como lista vacía', () {
      expect(DisputeEvidence.fromJson({'dispute': dispute, 'certificate': certificate}).matches, isEmpty);
    });
  });

  group('Formatos', () {
    test('nombre de la habilidad a partir del tag', () {
      expect(skillLabel('python-data-science'), 'Python data science');
    });

    test('plazo de revisión', () {
      final now = DateTime(2026, 10, 27, 10);
      expect(dueLabel(DateTime(2026, 10, 27, 16), now: now), 'Vence en 6 h');
      expect(dueLabel(DateTime(2026, 10, 29, 10, 30), now: now), 'Vence en 2 días');
      expect(dueLabel(DateTime(2026, 10, 27, 9), now: now), 'Vencido');
      expect(dueLabel(null), isNull);
    });

    test('día ISO para las métricas', () => expect(isoDay(DateTime(2026, 3, 5)), '2026-03-05'));

    test('día sin hora para las fechas de emisión', () {
      expect(shortDay(DateTime(2026, 3, 5)), '05/03/2026');
      expect(shortDay(null), '—');
    });
  });

  test('ApiException toma el detail del ProblemDetail', () {
    expect(ApiException.fromResponse(409, {'title': 'AlreadyResolved', 'detail': 'El caso ya fue resuelto'}, 'x').message,
        'El caso ya fue resuelto');
    expect(ApiException.fromResponse(500, 'error', 'No se pudo').message, 'No se pudo');
  });

  group('Tienda de beneficios', () {
    test('el catálogo fijo coincide con los valores y costos del backend', () {
      expect(
        [for (final b in RedeemableBenefit.values) (b.apiValue, b.cost)],
        [('Badge', 200), ('ContributionCertificate', 300), ('AdvancedPathUnlock', 500), ('SponsoredCertification', 1500)],
      );
    });

    test('solo la insignia se canjea una vez', () {
      expect([for (final b in RedeemableBenefit.values) if (b.oncePerUser) b], [RedeemableBenefit.badge]);
    });

    test('reconoce un canje previo por el redemptionItem del movimiento', () {
      final canje = CreditTransaction.fromJson({
        'id': 1, 'amount': -200, 'type': 'Redeemed', 'description': null, 'relatedCaseId': null,
        'createdAt': '2026-10-20T15:00:00Z', 'redemptionItem': 'Badge',
      });
      final ganado = CreditTransaction.fromJson({
        'id': 2, 'amount': 40, 'type': 'Earned', 'relatedCaseId': 2041, 'createdAt': '2026-10-20T15:00:00Z',
      });
      expect(ganado.redemptionItem, isNull);
      expect([ganado, canje].hasRedeemed(RedeemableBenefit.badge), isTrue);
      expect([ganado].hasRedeemed(RedeemableBenefit.badge), isFalse);
    });

    test('el título del movimiento se arma en español y no usa el texto en inglés del backend', () {
      CreditTransaction movement(Map<String, dynamic> extra) =>
          CreditTransaction.fromJson({'id': 1, 'amount': 25, 'createdAt': '2026-11-13T19:30:00Z', ...extra});

      expect(movement({'type': 'Earned', 'description': 'Verification case resolved', 'relatedCaseId': 1}).title,
          'Caso SK-1 resuelto');
      expect(movement({'type': 'Earned', 'description': 'Final demonstration reviewed', 'relatedDemonstrationId': 4})
          .title, 'Demostración final revisada');
      expect(movement({'type': 'Earned', 'description': 'Anything'}).title, 'SkillCredits ganados');
      expect(movement({'type': 'Redeemed', 'description': 'Redeemed: Badge', 'redemptionItem': 'Badge'}).title,
          'Canje: Insignia');
      expect(movement({'type': 'Redeemed', 'redemptionItem': 'NewItem'}).title, 'Canje de SkillCredits');
    });

    test('el signo sale del tipo: el backend manda el monto siempre positivo', () {
      CreditTransaction movement(String type, int amount) =>
          CreditTransaction.fromJson({'id': 1, 'amount': amount, 'type': type, 'createdAt': '2026-11-13T19:30:00Z'});

      expect(movement('Redeemed', 200).isEarned, isFalse);
      expect(movement('Redeemed', 200).signedAmount, '−200');
      expect(movement('Redeemed', -500).signedAmount, '−500');
      expect(movement('Earned', 25).isEarned, isTrue);
      expect(movement('Earned', 25).signedAmount, '+25');
    });
  });
}
