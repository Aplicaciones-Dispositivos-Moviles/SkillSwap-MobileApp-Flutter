// Rúbrica con la que el Verificador califica un caso (mock-up 14 "Detalle del caso").
// El backend recibe la decisión y las notas de la rúbrica como texto (máximo 2000 caracteres),
// así que la app arma ese texto con el nivel de cada criterio y el comentario, en el idioma de la app.

import '../../../l10n/l10n.dart';

enum RubricLevel {
  insufficient,
  basic,
  good,
  excellent;

  String get label => switch (this) {
        RubricLevel.insufficient => L10n.current.rubricInsufficient,
        RubricLevel.basic => L10n.current.rubricBasic,
        RubricLevel.good => L10n.current.rubricGood,
        RubricLevel.excellent => L10n.current.rubricExcellent,
      };
}

class RubricCriterion {
  final String name;
  final String description;

  const RubricCriterion(this.name, this.description);
}

// Criterios según lo que el Estudiante entregó para revisión; un certificado (S4) se califica por su autenticidad
// y por si cubre la habilidad del nodo.
List<RubricCriterion> rubricFor({required bool miniProject, bool certificate = false}) {
  final l10n = L10n.current;
  if (certificate) {
    return [
      RubricCriterion(l10n.criterionAuthenticity, l10n.criterionAuthenticityHint),
      RubricCriterion(l10n.criterionSkillMatch, l10n.criterionSkillMatchHint),
    ];
  }
  return miniProject
      ? [
          RubricCriterion(l10n.criterionFunctionality, l10n.criterionFunctionalityHint),
          RubricCriterion(l10n.criterionSkillUse, l10n.criterionSkillUseHint),
          RubricCriterion(l10n.criterionCodeQuality, l10n.criterionCodeQualityHint),
          RubricCriterion(l10n.criterionCommunication, l10n.criterionCommunicationHint),
        ]
      : [
          RubricCriterion(l10n.criterionWeakSubTopic, l10n.criterionWeakSubTopicHint),
          RubricCriterion(l10n.criterionConceptual, l10n.criterionConceptualHint),
          RubricCriterion(l10n.criterionPractical, l10n.criterionPracticalHint),
        ];
}

const rubricNotesMaxLength = 2000;

// Texto de las notas: una línea por criterio y el comentario al final.
String buildRubricNotes(List<RubricCriterion> criteria, Map<String, RubricLevel> levels, String comment) {
  final lines = [
    for (final c in criteria)
      if (levels[c.name] != null) '${c.name}: ${levels[c.name]!.label}',
  ];
  final trimmed = comment.trim();
  if (trimmed.isNotEmpty) lines.add(L10n.current.rubricNotesComment(trimmed));
  final notes = lines.join('\n');
  return notes.length <= rubricNotesMaxLength ? notes : notes.substring(0, rubricNotesMaxLength);
}

// Sugerencia de decisión: se aprueba si ningún criterio quedó en Insuficiente y la mayoría está en Bueno o más.
bool suggestsApproval(Map<String, RubricLevel> levels) {
  if (levels.isEmpty) return false;
  if (levels.values.contains(RubricLevel.insufficient)) return false;
  final strong = levels.values.where((l) => l.index >= RubricLevel.good.index).length;
  return strong * 2 >= levels.length;
}
