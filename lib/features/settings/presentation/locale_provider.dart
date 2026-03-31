import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = StateProvider<Locale>((ref) {
  final systemLocale = PlatformDispatcher.instance.locale;
  const supportedLanguages = {'de', 'en'};

  if (supportedLanguages.contains(systemLocale.languageCode)) {
    return Locale(systemLocale.languageCode);
  }

  return const Locale('en');
});
