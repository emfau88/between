import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/settings/data/settings_local_storage.dart';
import '../domain/saved_scan.dart';

final historyLocalStorageProvider = Provider<HistoryLocalStorage>((ref) {
  final sharedPreferences = ref.watch(sharedPreferencesProvider);
  return HistoryLocalStorage(sharedPreferences);
});

class HistoryLocalStorage {
  HistoryLocalStorage(this._sharedPreferences);

  static const _savedScansKey = 'history.saved_scans';

  final SharedPreferences _sharedPreferences;

  List<SavedScan> loadSavedScans() {
    final raw = _sharedPreferences.getString(_savedScansKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => SavedScan.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }

  Future<void> saveSavedScans(List<SavedScan> scans) {
    final encoded = jsonEncode(scans.map((scan) => scan.toJson()).toList());
    return _sharedPreferences.setString(_savedScansKey, encoded);
  }
}
