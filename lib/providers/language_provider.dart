import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_strings.dart';

class LanguageProvider extends ChangeNotifier {
  AppLanguage _lang = AppLanguage.ka;

  AppLanguage get lang => _lang;
  AppStrings get strings => AppStrings(_lang);

  LanguageProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('lang');
    if (saved != null) {
      _lang = AppLanguage.values.firstWhere(
        (l) => l.name == saved,
        orElse: () => AppLanguage.ka,
      );
      notifyListeners();
    }
  }

  Future<void> setLanguage(AppLanguage lang) async {
    _lang = lang;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', lang.name);
  }

  void cycle() {
    final next = AppLanguage.values[(_lang.index + 1) % AppLanguage.values.length];
    setLanguage(next);
  }
}
