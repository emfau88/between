import 'saved_scan.dart';

abstract interface class HistoryRepository {
  Future<void> saveScan(SavedScan scan);

  Future<List<SavedScan>> loadSavedScans();
}
