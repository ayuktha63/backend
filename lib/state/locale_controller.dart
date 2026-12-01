import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The four languages the app ships UI translations for. English is the
/// default and the fallback when a device locale isn't one of these.
const List<Locale> supportedLocales = [Locale('en'), Locale('hi'), Locale('ml'), Locale('ar')];

/// Persists the user's chosen app language (see `lib/l10n/app_*.arb`) so it
/// survives a restart, and notifies `MaterialApp` to rebuild live when it
/// changes — mirrors `SessionController`'s shared_preferences pattern.
class LocaleController extends ChangeNotifier {
  LocaleController(this._prefs) {
    final saved = _prefs.getString(_kLocale);
    if (saved != null) {
      _locale = supportedLocales.firstWhere((l) => l.languageCode == saved, orElse: () => const Locale('en'));
    }
  }

  static const _kLocale = 'app.locale';

  final SharedPreferences _prefs;
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
    await _prefs.setString(_kLocale, locale.languageCode);
  }
}
