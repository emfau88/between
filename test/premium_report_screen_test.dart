import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/l10n/generated/app_localizations.dart';
import 'package:love_insight_scanner/features/history/domain/saved_scan.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_item.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_section.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/presentation/current_premium_scan_provider.dart';
import 'package:love_insight_scanner/features/results/presentation/premium_report_screen.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';

void main() {
  testWidgets('premium report screen renders saved premium sections', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentPremiumScanProvider.overrideWith(
            () => TestCurrentPremiumScanController(_savedScan),
          ),
        ],
        child: MaterialApp(
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: const PremiumReportScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('What’s really behind this'), findsOneWidget);
    expect(find.text('Anna × Ben'), findsOneWidget);
    expect(find.text('Core dynamic'), findsOneWidget);
    expect(find.text('Guidance'), findsWidgets);
    expect(find.text('Summary'), findsOneWidget);
  });
}

const _savedScan = SavedScan(
  id: 'saved-1',
  timestampIso8601: '2026-03-01T00:00:00.000Z',
  localeCode: 'en',
  input: ScanInput(personAName: 'Anna', personBName: 'Ben'),
  signalProfile: SignalProfile(
    seed: 1,
    generatorVersion: 'mvp_v1',
    attraction: 80,
    emotionalAlignment: 65,
    tension: 70,
    trustFriction: 55,
    futurePull: 74,
    imbalance: 40,
  ),
  teaser: InsightTeaser(
    generatorVersion: 'mvp_v1',
    headline: 'Teaser headline',
    tensionLine: 'Tension',
    potentialLine: 'Potential',
    lockedHook: 'Hook',
    lockedItems: [
      LockedTeaserItem(
        id: 'core_dynamic',
        title: 'What is really driving this',
        previewText: 'Preview',
        premiumTargetKey: 'core_dynamic',
      ),
    ],
  ),
  premiumUnlocked: true,
  premiumReport: PremiumInsightReport(
    generatorVersion: 'mvp_v1',
    coreDynamic: PremiumInsightSection(title: 'Core dynamic', body: 'Body'),
    attractionGlue: PremiumInsightSection(title: 'Attraction', body: 'Body'),
    friction: PremiumInsightSection(title: 'Friction', body: 'Body'),
    hiddenImbalance: PremiumInsightSection(title: 'Imbalance', body: 'Body'),
    timingOutlook: PremiumInsightSection(title: 'Timing', body: 'Body'),
    guidance: PremiumInsightSection(title: 'Guidance', body: 'Body'),
    redGreenSummary: PremiumInsightSection(title: 'Summary', body: 'Body'),
  ),
  generatorVersion: 'mvp_v1',
);

class TestCurrentPremiumScanController extends CurrentPremiumScanController {
  TestCurrentPremiumScanController(this._scan);

  final SavedScan _scan;

  @override
  SavedScan? build() => _scan;
}
