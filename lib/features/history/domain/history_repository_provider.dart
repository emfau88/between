import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/history_local_storage.dart';
import '../data/shared_preferences_history_repository.dart';
import 'history_repository.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  final storage = ref.watch(historyLocalStorageProvider);
  return SharedPreferencesHistoryRepository(storage: storage);
});
