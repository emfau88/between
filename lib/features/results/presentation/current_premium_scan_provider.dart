import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../history/domain/saved_scan.dart';

final currentPremiumScanProvider =
    NotifierProvider<CurrentPremiumScanController, SavedScan?>(
      CurrentPremiumScanController.new,
    );

class CurrentPremiumScanController extends Notifier<SavedScan?> {
  @override
  SavedScan? build() => null;

  void setScan(SavedScan scan) {
    state = scan;
  }

  void clear() {
    state = null;
  }
}
