import 'package:flutter/widgets.dart';
import 'package:pokemon_test/l10n/gen/app_localizations.dart';

export 'package:pokemon_test/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get words => AppLocalizations.of(this);
}
