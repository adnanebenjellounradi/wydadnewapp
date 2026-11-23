// Accès global aux traductions, utilisable partout (widgets, services, helpers).
//   import '/l10n/l10n_global.dart';
//   Text(l10n.wpWalletTitle)
// Mis à jour par MaterialApp.builder (main.dart) à chaque changement de langue.
import 'package:flutter/widgets.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

AppLocalizations? _current;

AppLocalizations get l10n => _current ?? lookupAppLocalizations(const Locale('fr'));

void setGlobalL10n(AppLocalizations? value) {
  if (value != null) _current = value;
}
