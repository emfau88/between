import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/domain/settings_repository_provider.dart';

final appLocaleProvider = NotifierProvider<AppLocaleController, Locale>(
  AppLocaleController.new,
);

class AppLocaleController extends Notifier<Locale> {
  @override
  Locale build() {
    final repository = ref.watch(settingsRepositoryProvider);
    final storedLocale = repository.loadPreferredLocale();

    if (storedLocale != null) {
      return storedLocale;
    }

    final systemLocale = PlatformDispatcher.instance.locale;
    const supportedLanguages = {'de', 'en'};

    if (supportedLanguages.contains(systemLocale.languageCode)) {
      return Locale(systemLocale.languageCode);
    }

    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    if (state == locale) {
      return;
    }

    state = locale;
    await ref.read(settingsRepositoryProvider).savePreferredLocale(locale);
  }
}
