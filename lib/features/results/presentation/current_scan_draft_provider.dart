import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/current_scan_draft.dart';

final currentScanDraftProvider =
    NotifierProvider<CurrentScanDraftController, CurrentScanDraft?>(
      CurrentScanDraftController.new,
    );

class CurrentScanDraftController extends Notifier<CurrentScanDraft?> {
  @override
  CurrentScanDraft? build() => null;

  void save(CurrentScanDraft draft) {
    state = draft;
  }

  void clear() {
    state = null;
  }
}
