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
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await TemplateRepository.instance.load();
  });

  Future<TestAnalyticsService> pumpScannerApp(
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

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          analyticsServiceProvider.overrideWithValue(testAnalyticsService),
          billingAdapterProvider.overrideWithValue(TestBillingAdapter()),
        ],
        child: const LoveInsightScannerApp(),
      ),
    );
    await tester.pumpAndSettle();

    final homeCta = localeCode == 'de'
        ? find.text('Jetzt Klarheit holen')
        : find.text('Start my clarity scan');

    await tester.ensureVisible(homeCta);
    await tester.tap(homeCta);
    await tester.pumpAndSettle();

    return testAnalyticsService;
  }

  testWidgets('scan form shows localized required validation errors', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNWidgets(2));
  });

  testWidgets('scan form clears validation after valid name input', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), '  Ana  ');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNothing);
  });

  testWidgets('relationship type and concern selectors update cleanly', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(
      find.text('What kind of situation is this for you?'),
    );
    await tester.tap(find.text('Situationship').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.text('What is weighing on you most right now?'),
    );
    await tester.tap(find.text('Why are the signals so mixed?').last);
    await tester.pumpAndSettle();

    expect(find.text('Situationship'), findsOneWidget);
    expect(find.text('Why are the signals so mixed?'), findsOneWidget);
  });

  testWidgets('crush questions show only for crush relationship type', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    expect(
      find.text('How much real contact do you actually have?'),
      findsNothing,
    );

    await tester.ensureVisible(
      find.text('What kind of situation is this for you?'),
    );
    await tester.tap(find.text('Crush').last);
    await tester.pumpAndSettle();

    expect(
      find.text('How much real contact do you actually have?'),
      findsOneWidget,
    );
    expect(
      find.text('When you see each other, how do they react to you?'),
      findsOneWidget,
    );
    expect(
      find.text('Have they given you anything real to hold onto?'),
      findsOneWidget,
    );
    expect(
      find.text('What is stopping this from becoming real?'),
      findsOneWidget,
    );
    expect(
      find.text("If you're honest, where is this heading?"),
      findsOneWidget,
    );

    await tester.ensureVisible(
      find.text('What kind of situation is this for you?'),
    );
    await tester.tap(find.text('Dating').last);
    await tester.pumpAndSettle();

    expect(
      find.text('How much real contact do you actually have?'),
      findsNothing,
    );
  });

  testWidgets('optional birthday controls render without blocking the form', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    expect(find.text('Your birthday (optional)'), findsWidgets);
    expect(find.text("Other person's birthday (optional)"), findsWidgets);

    await tester.enterText(find.byType(TextField).at(0), 'Ana');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNothing);
  });

  testWidgets('submit opens dedicated teaser result screen', (tester) async {
    await pumpScannerApp(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(find.text('Anna'), findsWidgets);
    expect(find.text('Ben'), findsWidgets);
    expect(find.text('See it clearly'), findsNothing);
  });

  testWidgets('unlock cta reaches paywall route and tracks analytics', (
    tester,
  ) async {
    final analytics = await pumpScannerApp(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserViewed));

    await tester.fling(find.byType(CustomScrollView), const Offset(0, -2000), 3000);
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

  testWidgets('german teaser result basics render cleanly', (tester) async {
    await pumpScannerApp(tester, localeCode: 'de');

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Jetzt verstehen'));
    await tester.tap(find.text('Jetzt verstehen'));
    await tester.pumpAndSettle();

    await tester.fling(find.byType(CustomScrollView), const Offset(0, -500), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Hier wird es schwierig'), findsOneWidget);
    await tester.fling(find.byType(CustomScrollView), const Offset(0, -2000), 3000);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Meine vollständige Auswertung freischalten').last);
    await tester.pumpAndSettle();
    expect(find.text('Meine vollständige Auswertung freischalten'), findsWidgets);
  });

  testWidgets('german paywall basics render cleanly', (tester) async {
    await pumpScannerApp(tester, localeCode: 'de');

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Jetzt verstehen'));
    await tester.tap(find.text('Jetzt verstehen'));
    await tester.pumpAndSettle();

    await tester.fling(find.byType(CustomScrollView), const Offset(0, -2000), 3000);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Meine vollständige Auswertung freischalten').last);
    await tester.pumpAndSettle();

    expect(find.text('Premium freischalten'), findsOneWidget);
    expect(find.text('Unlock this reading'), findsOneWidget);
    expect(find.text('Unlimited readings'), findsWidgets);
    expect(find.text('Empfohlen'), findsOneWidget);
  });

  testWidgets('full first paid flow reaches premium report', (tester) async {
    await pumpScannerApp(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('See it clearly'));
    await tester.tap(find.text('See it clearly'));
    await tester.pumpAndSettle();

    await tester.fling(find.byType(CustomScrollView), const Offset(0, -2000), 3000);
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
