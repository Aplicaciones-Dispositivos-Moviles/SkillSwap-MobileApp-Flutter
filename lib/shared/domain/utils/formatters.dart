// Formatos de texto compartidos por las pantallas, en el idioma de la app (en_US o es_419).

import '../../../l10n/l10n.dart';
import 'skill_catalog.dart';

// The name of the skill as the backend catalog writes it ("oop" -> "Object-oriented programming"). A tag outside the
// catalog is made readable: "python-data-science" -> "Python data science".
String skillLabel(String tag) {
  final known = skillCatalogNames[tag];
  if (known != null) return known;
  final words = tag.replaceAll('_', '-').split('-').where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return tag;
  final text = words.join(' ');
  return text[0].toUpperCase() + text.substring(1);
}

// Tiempo que falta para el plazo de revisión: "Due in 6 h" / "Vence en 6 h", "Due in 2 days" u "Overdue".
String? dueLabel(DateTime? dueAt, {DateTime? now}) {
  if (dueAt == null) return null;
  final l10n = L10n.current;
  final left = dueAt.difference(now ?? DateTime.now());
  if (left.isNegative) return l10n.dueOverdue;
  if (left.inHours < 1) return l10n.dueInMinutes(left.inMinutes);
  if (left.inHours < 24) return l10n.dueInHours(left.inHours);
  return l10n.dueInDays(left.inDays);
}

// El plazo ya pasó: el chip del caso se pinta en rojo
bool isOverdue(DateTime? dueAt, {DateTime? now}) => dueAt != null && dueAt.isBefore(now ?? DateTime.now());

String _two(int n) => n.toString().padLeft(2, '0');

// Día, mes y año en el orden del idioma: 10/26/2026 (en_US) o 26/10/2026 (es_419)
String _day(DateTime d) => L10n.current.localeName.startsWith('es')
    ? '${_two(d.day)}/${_two(d.month)}/${d.year}'
    : '${_two(d.month)}/${_two(d.day)}/${d.year}';

// Fecha corta en hora local: 10/26/2026 18:40 (en_US) o 26/10/2026 18:40 (es_419)
String shortDate(DateTime? date) {
  if (date == null) return '—';
  final d = date.toLocal();
  return '${_day(d)} ${_two(d.hour)}:${_two(d.minute)}';
}

// Fecha sin hora: 03/05/2026 (en_US) o 05/03/2026 (es_419). Las fechas de emisión no traen hora.
String shortDay(DateTime? date) => date == null ? '—' : _day(date);

// yyyy-MM-dd para los parámetros from/to de las métricas
String isoDay(DateTime date) => '${date.year}-${_two(date.month)}-${_two(date.day)}';

DateTime? parseDate(dynamic value) => value is String ? DateTime.tryParse(value) : null;

// One line for a list of skills: the first one and how many more ("Object-oriented programming · +2 more").
String skillsSummary(List<String> tags) {
  if (tags.isEmpty) return '';
  final first = skillLabel(tags.first);
  return tags.length == 1 ? first : L10n.current.skillsSummary(first, tags.length - 1);
}

// Up to two initials for the avatar: "Rodrigo Castillo" -> "RC", "victest" -> "VI".
String initialsOf(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return '?';
  if (words.length == 1) return words.first.substring(0, words.first.length < 2 ? 1 : 2).toUpperCase();
  return (words.first[0] + words[1][0]).toUpperCase();
}
