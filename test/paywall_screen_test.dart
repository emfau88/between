import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/l10n/generated/app_localizations.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_adapter.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_product.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_purchase_result.dart';
import 'package:love_insight_scanner/features/paywall/domain/entitlement_provider.dart';
import 'package:love_insight_scanner/features/paywall/presentation/paywall_screen.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_item.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/presentation/current_scan_draft_provider.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('paywall handles missing current draft without crashing', (
    tester,
  ) async {
    await _pumpPaywallScreen(tester);

    expect(find.text('Unlock Premium'), findsOneWidget);
    expect(find.text('No active scan found.'), findsOneWidget);
  });

  testWidgets('paywall renders offer cards and restore entry', (tester) async {
    await _pumpPaywallScreen(tester, draft: _sampleDraft());

    expect(find.text('Unlock this reading'), findsOneWidget);
    expect(find.text('Unlimited readings'), findsWidgets);
    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('Restore purchases'), findsOneWidget);
    expect(find.text('EUR 3.99'), findsOneWidget);
    expect(find.text('EUR 9.99'), findsOneWidget);
  });

  testWidgets('restore entry can be tapped without crashing', (tester) async {
    final completer = Completer<void>();

    await _pumpPaywallScreen(
      tester,
      draft: _sampleDraft(),
      billingAdapter: TestBillingAdapter(onRestore: () => completer.future),
    );

    await tester.ensureVisible(find.text('Restore purchases'));
    await tester.tap(find.text('Restore purchases'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete();
    await tester.pumpAndSettle();

    expect(find.text('Restore purchases'), findsOneWidget);
  });

  testWidgets('german paywall basics render correctly', (tester) async {
    await _pumpPaywallScreen(
      tester,
      locale: const Locale('de'),
      draft: _sampleDraft(),
    );

    expect(find.text('Premium freischalten'), findsOneWidget);
    expect(find.text('Unlock this reading'), findsOneWidget);
    expect(find.text('Unlimited readings'), findsWidgets);
    expect(find.text('Empfohlen'), findsOneWidget);
    expect(find.text('Kaufe wiederherstellen'), findsOneWidget);
  });
}

Future<void> _pumpPaywallScreen(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  CurrentScanDraft? draft,
  BillingAdapter? billingAdapter,
}) async {
  SharedPreferences.setMockInitialValues({});
  final sharedPreferences = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        if (draft != null)
          currentScanDraftProvider.overrideWith(
            () => TestCurrentScanDraftController(draft),
          ),
        billingAdapterProvider.overrideWithValue(
          billingAdapter ?? TestBillingAdapter(),
        ),
      ],
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: const PaywallScreen(),
      ),
    ),
  );

  await tester.pumpAndSettle();
}

CurrentScanDraft _sampleDraft() {
  return const CurrentScanDraft(
    input: _SampleInput.input,
    signalProfile: _SampleInput.profile,
    insightTeaser: _SampleInput.teaser,
    generatorVersion: 'mvp_v1',
  );
}

class _SampleInput {
  static const input = ScanInput(personAName: 'Anna', personBName: 'Ben');

  static const profile = SignalProfile(
    seed: 1,
    generatorVersion: 'mvp_v1',
    attraction: 80,
    emotionalAlignment: 64,
    tension: 70,
    trustFriction: 52,
    futurePull: 77,
    imbalance: 43,
  );

  static const teaser = InsightTeaser(
    generatorVersion: 'mvp_v1',
    headline: 'Something here keeps pulling both of you back in.',
    tensionLine: 'The tension sits in what still has not been said.',
    potentialLine:
        'There is still enough pull here to make the story feel open.',
    lockedHook:
        'What stays locked is the deeper pattern behind the hesitation.',
    lockedItems: [
      LockedTeaserItem(
        id: 'core_dynamic',
        title: 'What is really driving this',
        previewText: 'Preview',
        premiumTargetKey: 'core_dynamic',
      ),
    ],
  );
}

class TestCurrentScanDraftController extends CurrentScanDraftController {
  TestCurrentScanDraftController(this._draft);

  final CurrentScanDraft _draft;

  @override
  CurrentScanDraft? build() => _draft;
}

class TestBillingAdapter implements BillingAdapter {
  TestBillingAdapter({this.onRestore});

  final Future<void> Function()? onRestore;

  @override
  Future<List<BillingProduct>> loadProducts() async {
    return const [
      BillingProduct(
        id: 'single_unlock',
        title: 'Unlock this reading',
        subtitle: 'One-time clarity',
        priceLabel: 'EUR 3.99',
        isSubscription: false,
        isHighlighted: false,
      ),
      BillingProduct(
        id: 'subscription_monthly',
        title: 'Unlimited readings',
        subtitle: 'Get clarity without limits',
        priceLabel: 'EUR 9.99',
        isSubscription: true,
        isHighlighted: true,
      ),
    ];
  }

  @override
  Future<BillingPurchaseResult> purchase(String offerId) async {
    return BillingPurchaseResult.purchased;
  }

  @override
  Future<BillingPurchaseResult> restorePurchases() async {
    final callback = onRestore;
    if (callback != null) {
      await callback();
    }
    return BillingPurchaseResult.restored;
  }
}
