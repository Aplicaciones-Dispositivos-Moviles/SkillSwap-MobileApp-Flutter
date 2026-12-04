import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/assessment/domain/models/verifier_profile.dart';
import 'package:skillswap_verifier/reputation/domain/models/verifier_reliability.dart';

void main() {
  group('S2 · fundadores', () {
    test('el perfil y la confiabilidad leen founder y lo dan por falso si no viene', () {
      final base = {'id': 1, 'verifierUserId': 7, 'skillTags': ['sql']};
      expect(VerifierProfile.fromJson({...base, 'founder': true}).founder, isTrue);
      expect(VerifierProfile.fromJson(base).founder, isFalse);
      expect(VerifierReliability.fromJson({'verifierUserId': 7, 'founder': true}).founder, isTrue);
      expect(VerifierReliability.fromJson({'verifierUserId': 7}).founder, isFalse);
    });
  });
}
