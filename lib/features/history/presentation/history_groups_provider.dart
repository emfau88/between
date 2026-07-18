import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/history_repository_provider.dart';
import '../domain/saved_scan.dart';

/// Alle gespeicherten Scans, gruppiert nach der anderen Person
/// (Person B), Gruppen und Einträge jeweils neueste zuerst.
final historyGroupsProvider = FutureProvider<List<HistoryPersonGroup>>((
  ref,
) async {
  final scans = await ref.watch(historyRepositoryProvider).loadSavedScans();

  final groups = <String, List<SavedScan>>{};
  for (final scan in scans) {
    groups.putIfAbsent(normalizedPersonKey(scan.input.personBName), () => []);
    groups[normalizedPersonKey(scan.input.personBName)]!.add(scan);
  }

  final result = groups.values
      .map(HistoryPersonGroup.new)
      .toList(growable: false);
  result.sort((a, b) => b.latest.timestamp.compareTo(a.latest.timestamp));
  return result;
});

String normalizedPersonKey(String name) {
  return name.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();
}

class HistoryPersonGroup {
  const HistoryPersonGroup(this.scans);

  /// Neueste zuerst (Sortierung kommt aus dem Repository).
  final List<SavedScan> scans;

  SavedScan get latest => scans.first;

  SavedScan? get previous => scans.length > 1 ? scans[1] : null;

  String get displayName => latest.input.personBName;
}
