import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
import 'current_premium_scan_provider.dart';
import 'widgets/premium_report_section_card.dart';

class PremiumReportScreen extends ConsumerWidget {
  const PremiumReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final savedScan = ref.watch(currentPremiumScanProvider);

    if (savedScan?.premiumReport == null) {
      return AppScaffold(
        title: l10n.premiumReportTitle,
        body: AppBackground(
          overlayOpacity: 0.60,
          child: EmptyState(
            title: l10n.premiumReportMissingTitle,
            body: l10n.premiumReportMissingBody,
          ),
        ),
      );
    }

    final report = savedScan!.premiumReport!;

    return AppScaffold(
      title: l10n.premiumReportTitle,
      body: AppBackground(
        overlayOpacity: 0.60,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${savedScan.input.personAName} x ${savedScan.input.personBName}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              for (final section in report.sections) ...[
                PremiumReportSectionCard(
                  title: section.title,
                  body: section.body,
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
