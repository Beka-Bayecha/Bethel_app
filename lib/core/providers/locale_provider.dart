import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

final appLocaleProvider = NotifierProvider<AppLocaleController, Locale?>(
  AppLocaleController.new,
);

class AppLocaleController extends Notifier<Locale?> {
  static const _preferenceKey = 'app_locale';
  bool _selectionChanged = false;

  @override
  Locale? build() {
    _restore();
    return null;
  }

  Future<void> _restore() async {
    final preferences = await SharedPreferences.getInstance();
    if (_selectionChanged) return;

    state = switch (preferences.getString(_preferenceKey)) {
      'en' => const Locale('en'),
      'am' => const Locale('am'),
      'om' => const Locale('om'),
      _ => null,
    };
  }

  Future<void> setLocale(Locale? locale) async {
    _selectionChanged = true;
    state = locale;

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _preferenceKey,
      locale?.languageCode ?? 'system',
    );
  }
}
