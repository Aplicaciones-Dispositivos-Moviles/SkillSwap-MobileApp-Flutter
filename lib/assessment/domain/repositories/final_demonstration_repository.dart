import '../models/final_demonstration.dart';

abstract class FinalDemonstrationRepository {
  // Demostraciones finales asignadas al Verificador que inició sesión.
  Future<List<FinalDemonstration>> getAssigned();

  // Enlace temporal del video que subió el Estudiante (404 si todavía no lo sube).
  Future<DemonstrationVideo> getVideo(int demonstrationId);

  // Califica la demostración: 70 o más la aprueba, menos la rechaza y necesita [feedback].
  // 409 si ya fue calificada o el video no se subió.
  Future<FinalDemonstration> review(int demonstrationId, {required int score, String? feedback});
}
