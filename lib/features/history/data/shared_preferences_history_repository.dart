import '../domain/history_repository.dart';
import '../domain/saved_scan.dart';
import 'history_local_storage.dart';

class SharedPreferencesHistoryRepository implements HistoryRepository {
  SharedPreferencesHistoryRepository({required HistoryLocalStorage storage})
    : _storage = storage;

  final HistoryLocalStorage _storage;

  @override
  Future<List<SavedScan>> loadSavedScans() async {
    final scans = _storage.loadSavedScans().toList(growable: false);
    scans.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return scans;
  }

  @override
  Future<void> saveScan(SavedScan scan) async {
    final existing = await loadSavedScans();
    final updated = <SavedScan>[
      scan,
      ...existing.where((item) => item.id != scan.id),
    ];
    await _storage.saveSavedScans(updated);
  }
}
