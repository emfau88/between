import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_local_storage.dart';
import '../data/shared_preferences_settings_repository.dart';
import 'settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final storage = ref.watch(settingsLocalStorageProvider);
  return SharedPreferencesSettingsRepository(storage: storage);
});
