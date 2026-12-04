import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';

import 'bloc_test.dart' show FakeCaseRepository;
import 'rules_test_helpers.dart';

void main() {
  setUpAll(() => L10n.use(L10n.latinAmericanSpanish));

  group('S9 · cómo ser Verificador', () {
    testWidgets('quien aún no es Verificador ve los requisitos reales, sin examen de ingreso', (tester) async {
      await tester.pumpWidget(verifierHome(FakeCaseRepository()));
      await tester.pumpAndSettle();

      expect(find.text('Cómo ser Verificador'), findsOneWidget);
      expect(find.text('Completa tu ruta de aprendizaje en la app del Estudiante.'), findsOneWidget);
      expect(find.text('Aprueba la demostración final con 70 o más.'), findsOneWidget);
      expect(find.text('Quedas habilitado como Verificador en todas las habilidades de esa ruta.'), findsOneWidget);
      expect(find.text('No hay examen de ingreso.'), findsOneWidget);
      expect(find.text('Volver a revisar'), findsOneWidget);
    });
  });
}
