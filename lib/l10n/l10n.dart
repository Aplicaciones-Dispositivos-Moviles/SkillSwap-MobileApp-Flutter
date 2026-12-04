import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

// Textos de la app en el idioma del teléfono: inglés (en_US) por defecto y español latinoamericano (es_419).
// Los widgets usan context.l10n; los BLoCs, los repositorios y las etiquetas del dominio no tienen BuildContext,
// así que usan L10n.current, que la app actualiza cada vez que cambia el idioma.
class L10n {
  L10n._();

  static const english = Locale('en', 'US');
  static const latinAmericanSpanish = Locale('es', '419');

  // Idiomas que ofrece la app; el primero es el de respaldo cuando el teléfono está en otro idioma.
  static const supportedLocales = [english, latinAmericanSpanish];

  static AppLocalizations _current = lookupAppLocalizations(english);

  static AppLocalizations get current => _current;

  static void use(Locale locale) =>
      _current = lookupAppLocalizations(locale.languageCode == 'es' ? latinAmericanSpanish : english);

  // Encabezado Accept-Language: el backend responde sus mensajes de error en el mismo idioma.
  static String get languageTag => _current.localeName.startsWith('es') ? 'es-419' : 'en-US';
}

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
