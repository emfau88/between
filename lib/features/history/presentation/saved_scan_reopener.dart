import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../results/domain/current_scan_draft.dart';
import '../../results/domain/premium_sections/core_dynamic_generator.dart';
import '../../results/domain/text/app_language.dart';
import '../../results/presentation/current_premium_scan_provider.dart';
import '../../results/presentation/current_scan_draft_provider.dart';
import '../domain/saved_scan.dart';

final savedScanReopenerProvider = Provider<SavedScanReopener>((ref) {
  return SavedScanReopener(ref);
});

/// Macht gespeicherte Scans wieder in den bestehenden Screens sichtbar.
class SavedScanReopener {
  const SavedScanReopener(this._ref);

  final Ref _ref;

  /// Freigeschalteter Scan → Premium-Report-Screen liest ihn direkt.
  void openPremium(SavedScan scan) {
    _ref.read(currentPremiumScanProvider.notifier).setScan(scan);
  }

  /// Teaser-Scan → Draft aus gespeicherten Daten rehydrieren; nur die
  /// Kerndynamik wird regeneriert (deterministisch aus input + profile,
  /// in der Sprache, in der der Scan erstellt wurde).
  void openTeaser(SavedScan scan) {
    final language = appLanguageFromCode(scan.localeCode);
    final coreDynamic = const CoreDynamicGenerator().generate(
      input: scan.input,
      profile: scan.signalProfile,
      language: language,
    );

    _ref
        .read(currentScanDraftProvider.notifier)
        .save(
          CurrentScanDraft(
            input: scan.input,
            signalProfile: scan.signalProfile,
            insightTeaser: scan.teaser,
            generatorVersion: scan.generatorVersion,
            coreDynamic: coreDynamic,
            savedScanId: scan.id,
          ),
        );
  }
}
