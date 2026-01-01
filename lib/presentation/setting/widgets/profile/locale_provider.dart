import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en'); // افتراضيًا إنجليزي

  Locale get locale => _locale;

  /// لتغيير اللغة مباشرة
  void setLocale(String langCode) {
    Locale newLocale = Locale(langCode);

    // التحقق إن اللغة مدعومة
    if (!AppLocalizations.supportedLocales.contains(newLocale)) return;

    _locale = newLocale;
    notifyListeners(); // يخلي كل الـ UI اللي بيستمع يتحدث
  }

  /// للتبديل بين العربية والإنجليزية
  void toggleLocale() {
    if (_locale.languageCode == 'en') {
      setLocale('ar');
    } else {
      setLocale('en');
    }
  }

  /// لإعادة تعيين اللغة للإنجليزية
  void clearLocale() {
    _locale = const Locale('en');
    notifyListeners();
  }
}
