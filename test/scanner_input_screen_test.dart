import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/app.dart';
import 'package:love_insight_scanner/core/analytics/analytics_events.dart';
import 'package:love_insight_scanner/core/analytics/analytics_service.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_adapter.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_product.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_purchase_result.dart';
import 'package:love_insight_scanner/features/paywall/domain/entitlement_provider.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_repository.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/presentation/scan_prefill_provider.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await TemplateRepository.instance.load();
  });

  Future<(TestAnalyticsService, ProviderContainer)> pumpScannerApp(
    WidgetTester tester, {
    String localeCode = 'en',
    TestAnalyticsService? analyticsService,
  }) async {
    final testAnalyticsService = analyticsService ?? TestAnalyticsService();

    SharedPreferences.setMockInitialValues({
      'settings.disclaimer.accepted': true,
      'settings.disclaimer.version': 'v1',
      'settings.onboarding.completed': true,
      'settings.locale.language_code': localeCode,
    });
    final sharedPreferences = await SharedPreferences.getInstance();

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        analyticsServiceProvider.overrideWithValue(testAnalyticsService),
        billingAdapterProvider.overrideWithValue(TestBillingAdapter()),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const LoveInsightScannerApp(),
      ),
    );
    await tester.pumpAndSettle();

    return (testAnalyticsService, container);
  }

  Future<void> openScan(WidgetTester tester, {String localeCode = 'en'}) async {
    final homeCta = localeCode == 'de'
        ? find.text('Jetzt Klarheit holen')
        : find.text('Start my clarity scan');
    await tester.ensureVisible(homeCta);
    await tester.tap(homeCta);
    await tester.pumpAndSettle();
  }

  /// Tippt den ersten Antwort-Chip des aktuellen Schritts an (Auto-Weiter).
  Future<void> tapFirstChip(WidgetTester tester) async {
    final chip = find
        .descendant(
          of: find.byType(Wrap),
          matching: find.byType(GestureDetector),
        )
        .first;
    await tester.tap(chip);
    await tester.pumpAndSettle();
  }

  Future<void> enterNames(
    WidgetTester tester, {
    String personA = 'Anna',
    String personB = 'Ben',
    String continueLabel = 'Continue',
  }) async {
    await tester.enterText(find.byType(TextField).first, personA);
    await tester.pumpAndSettle();
    await tester.tap(find.text(continueLabel));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, personB);
    await tester.pumpAndSettle();
    await tester.tap(find.text(continueLabel));
    await tester.pumpAndSettle();
  }

  testWidgets('name step blocks continue until a name is entered', (
    tester,
  ) async {
    await pumpScannerApp(tester);
    await openScan(tester);

    expect(find.text('Step 1 of 6'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField).first, 'Anna');
    await tester.pumpAndSettle();
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNotNull,
    );

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 2 of 6'), findsOneWidget);
  });

  testWidgets('crush type walks through its five questions step by step', (
    tester,
  ) async {
    await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);

    expect(
      find.text('What kind of situation is this for you?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Crush'));
    await tester.pumpAndSettle();

    expect(find.text('Step 4 of 11'), findsOneWidget);
    expect(
      find.text('What is weighing on you most right now?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Why are the signals so mixed?'));
    await tester.pumpAndSettle();

    const crushQuestions = [
      'How much real contact do you actually have?',
      'When you see each other, how do they react to you?',
      'Have they given you anything real to hold onto?',
      'What is stopping this from becoming real?',
      "If you're honest, where is this heading?",
    ];
    for (final question in crushQuestions) {
      expect(find.text(question), findsOneWidget);
      await tapFirstChip(tester);
    }

    expect(find.text('Your birthday (optional)'), findsWidgets);
  });

  testWidgets('dating type skips questions and reaches summary via skip', (
    tester,
  ) async {
    await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);

    await tester.tap(find.text('Dating'));
    await tester.pumpAndSettle();
    expect(find.text('Step 4 of 6'), findsOneWidget);

    await tapFirstChip(tester);
    expect(find.text('Your birthday (optional)'), findsWidgets);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Ready for your result?'), findsOneWidget);
    expect(find.text('Anna'), findsOneWidget);
    expect(find.text('Ben'), findsOneWidget);
  });

  testWidgets('back navigation returns to the previous step', (tester) async {
    await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);

    await tester.tap(find.text('Crush'));
    await tester.pumpAndSettle();
    expect(
      find.text('What is weighing on you most right now?'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(
      find.text('What kind of situation is this for you?'),
      findsOneWidget,
    );
  });

  testWidgets('full walk-through reaches teaser with analysis intro', (
    tester,
  ) async {
    final (analytics, _) = await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);

    await tester.tap(find.text('Crush'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Why are the signals so mixed?'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 5; i++) {
      await tapFirstChip(tester);
    }
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.textContaining('5 answers'), findsOneWidget);
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserViewed));
    expect(find.text('See it clearly'), findsNothing);
    expect(find.text('Anna'), findsWidgets);
  });

  testWidgets('german wizard flow reaches teaser', (tester) async {
    await pumpScannerApp(tester, localeCode: 'de');
    await openScan(tester, localeCode: 'de');
    await enterNames(tester, continueLabel: 'Weiter');

    await tester.tap(find.text('Dating'));
    await tester.pumpAndSettle();
    await tapFirstChip(tester);
    await tester.tap(find.text('Überspringen'));
    await tester.pumpAndSettle();

    expect(find.text('Bereit für dein Ergebnis?'), findsOneWidget);
    await tester.tap(find.text('Jetzt verstehen'));
    await tester.pumpAndSettle();

    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -500),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.text('Hier wird es schwierig'), findsOneWidget);
  });

  testWidgets('unlock cta reaches paywall route and tracks analytics', (
    tester,
  ) async {
    final (analytics, _) = await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);
    await tester.tap(find.text('Dating'));
    await tester.pumpAndSettle();
    await tapFirstChip(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserViewed));

    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -2000),
      3000,
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Unlock my full reading').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unlock my full reading').last);
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserUnlockTapped));
    expect(find.text('Unlock Premium'), findsOneWidget);
    expect(find.text('Unlock this reading'), findsOneWidget);
    expect(find.text('Unlimited readings'), findsWidgets);
    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('Restore purchases'), findsOneWidget);
    expect(find.text('Get clarity without limits'), findsWidgets);
  });

  testWidgets('full first paid flow reaches premium report', (tester) async {
    await pumpScannerApp(tester);
    await openScan(tester);
    await enterNames(tester);
    await tester.tap(find.text('Dating'));
    await tester.pumpAndSettle();
    await tapFirstChip(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -2000),
      3000,
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Unlock my full reading').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unlock my full reading').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Get clarity without limits').last);
    await tester.tap(find.text('Get clarity without limits').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Start subscription'));
    await tester.tap(find.text('Start subscription'));
    await tester.pumpAndSettle();

    expect(find.textContaining('really behind this'), findsOneWidget);
    expect(find.text('Core dynamic'), findsOneWidget);
    expect(find.text('What pulls you together'), findsOneWidget);
    expect(find.text('What creates friction'), findsOneWidget);
    expect(find.text('Hidden imbalance'), findsOneWidget);
    expect(find.text('Timing and outlook'), findsOneWidget);
    expect(find.text('Guidance'), findsWidgets);
    expect(find.text('Bottom line'), findsOneWidget);

    final sharedPreferences = await SharedPreferences.getInstance();
    expect(sharedPreferences.getString('history.saved_scans'), isNotNull);
  });

  testWidgets('follow-up prefill starts the wizard at the concern step', (
    tester,
  ) async {
    final (_, container) = await pumpScannerApp(tester);
    container.read(scanPrefillProvider.notifier).state = const ScanPrefill(
      personBName: 'Ben',
      relationshipType: RelationshipType.situationship,
    );
    await openScan(tester);

    expect(find.text('Step 4 of 11'), findsOneWidget);
    expect(
      find.text('What is weighing on you most right now?'),
      findsOneWidget,
    );
  });
}

class TestAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> events = <AnalyticsEvent>[];

  @override
  Future<void> track(AnalyticsEvent event) async {
    events.add(event);
  }
}

class TestBillingAdapter implements BillingAdapter {
  @override
  Future<List<BillingProduct>> loadProducts() async {
    return const [
      BillingProduct(
        id: 'single_unlock',
        title: 'Unlock this reading',
        subtitle: 'Single-use access',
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
      BillingProduct(
        id: 'subscription_yearly',
        title: 'Unlimited readings',
        subtitle: 'Best yearly value',
        priceLabel: 'EUR 39.99',
        isSubscription: true,
        isHighlighted: false,
      ),
    ];
  }

  @override
  Future<BillingPurchaseResult> purchase(String offerId) async {
    return BillingPurchaseResult.purchased;
  }

  @override
  Future<BillingPurchaseResult> restorePurchases() async {
    return BillingPurchaseResult.restored;
  }
}
