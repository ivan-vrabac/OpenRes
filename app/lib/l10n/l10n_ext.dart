import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

/// `context.l10n.someKey` for every screen's text (T2).
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
