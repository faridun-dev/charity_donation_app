import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';

class LocaleNotifier extends Notifier<Locale> {
  static const _fallbackLocale = Locale("ru");

  @override
  Locale build() {
    _restore();
    return _fallbackLocale;
  }

  Future<void> _restore() async {
    final appPrefs = await ref.read(appPrefsProvider.future);
    final storedCode = appPrefs.getLocale();
    if (storedCode != null) {
      state = Locale(storedCode);
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    final appPrefs = await ref.read(appPrefsProvider.future);
    await appPrefs.setLocale(locale.languageCode);
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);
