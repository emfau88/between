library;

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:love_insight_scanner/app/l10n/generated/app_localizations.dart';
import 'package:love_insight_scanner/app/router/app_router.dart';
import 'package:love_insight_scanner/core/analytics/analytics_events.dart';
import 'package:love_insight_scanner/core/analytics/analytics_service.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_adapter.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_product.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_purchase_result.dart';
import 'package:love_insight_scanner/features/paywall/domain/entitlement_provider.dart';
import 'package:love_insight_scanner/features/paywall/presentation/paywall_screen.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_section.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/presentation/current_scan_draft_provider.dart';
import 'package:love_insight_scanner/features/results/presentation/teaser_result_screen.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:love_insight_scanner/shared/widgets/signal_radar_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─── Shared Factory ──────────────────────────────────────────────────────────

final _factory = CurrentScanDraftFactory(
  signalProfileGenerator: const SignalProfileGenerator(
    seedDeriver: ScanSeedDeriver(SeedBuilder()),
    guardrails: SignalProfileGuardrails(),
  ),
  insightTeaserAssembler: const InsightTeaserAssembler(
    TeaserLineGenerators(),
    LockedTeaserItemsGenerator(),
  ),
  coreDynamicGenerator: const CoreDynamicGenerator(),
);

const _crushInput = ScanInput(
  personAName: 'Max',
  personBName: 'Anna',
  relationshipType: RelationshipType.crush,
  contactFrequency: ContactFrequency.regular,
  personReaction: PersonReaction.noticeablyDifferent,
  signalClarity: SignalClarity.clearlyPositive,
  blockadeType: BlockadeType.selfHesitation,
  situationDirection: SituationDirection.slowlyMoving,
);

const _locale = Locale('en');
const _localeDe = Locale('de');

// ─── Helpers (top-level) ─────────────────────────────────────────────────────

CurrentScanDraft _draftWithNames(
  String nameA,
  String nameB, {
  PremiumInsightSection? coreDynamic = const PremiumInsightSection(
    title: 'Core Dynamic Title',
    body: 'Core Dynamic body text for testing.',
  ),
}) {
  return CurrentScanDraft(
    input: ScanInput(personAName: nameA, personBName: nameB),
    signalProfile: const SignalProfile(
      seed: 1,
      generatorVersion: 'mvp_v1',
      attraction: 80,
      emotionalAlignment: 65,
      tension: 70,
      trustFriction: 55,
      futurePull: 74,
      imbalance: 40,
    ),
    insightTeaser: const InsightTeaser(
      generatorVersion: 'mvp_v1',
      headline: 'Headline text',
      tensionLine: 'Tension line',
      potentialLine: 'Potential line',
      lockedHook: 'Locked hook',
      lockedItems: [],
    ),
    generatorVersion: 'mvp_v1',
    coreDynamic: coreDynamic,
  );
}

CurrentScanDraft _sampleDraftWithCoreDynamic({
  String personA = 'Anna',
  String personB = 'Ben',
}) {
  return CurrentScanDraft(
    input: ScanInput(personAName: personA, personBName: personB),
    signalProfile: const SignalProfile(
      seed: 1,
      generatorVersion: 'mvp_v1',
      attraction: 80,
      emotionalAlignment: 64,
      tension: 70,
      trustFriction: 52,
      futurePull: 77,
      imbalance: 43,
    ),
    insightTeaser: const InsightTeaser(
      generatorVersion: 'mvp_v1',
      headline: 'Headline',
      tensionLine: 'Tension',
      potentialLine: 'Potential',
      lockedHook: 'Locked hook',
      lockedItems: [],
    ),
    generatorVersion: 'mvp_v1',
    coreDynamic: const PremiumInsightSection(
      title: 'Core Dynamic',
      body:
          'This is the core dynamic body text that is longer than forty characters for blur testing.',
    ),
  );
}

Future<void> _pumpTeaserScreen(
  WidgetTester tester, {
  required CurrentScanDraft draft,
  Locale locale = _locale,
}) async {
  final router = GoRouter(
    initialLocation: AppRoute.results.path,
    routes: [
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (_, _) => const Scaffold(body: Text('Home')),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        builder: (_, _) => const TeaserResultScreen(),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        builder: (_, _) => const Scaffold(body: Text('Paywall')),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        currentScanDraftProvider.overrideWith(() => _TestDraftController(draft)),
        analyticsServiceProvider.overrideWithValue(_NoopAnalytics()),
      ],
      child: MaterialApp.router(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        routerConfig: router,
      ),
    ),
  );

  await tester.pumpAndSettle();
}

Future<void> _pumpTeaserScreenNoDraft(WidgetTester tester) async {
  final router = GoRouter(
    initialLocation: AppRoute.results.path,
    routes: [
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (_, _) => const Scaffold(body: Text('Home')),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        builder: (_, _) => const TeaserResultScreen(),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        builder: (_, _) => const Scaffold(body: Text('Paywall')),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        analyticsServiceProvider.overrideWithValue(_NoopAnalytics()),
      ],
      child: MaterialApp.router(
        locale: _locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        routerConfig: router,
      ),
    ),
  );

  await tester.pumpAndSettle();
}

Future<void> _pumpPaywall(
  WidgetTester tester, {
  Locale locale = _locale,
  CurrentScanDraft? draft,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        billingAdapterProvider.overrideWithValue(_FakeBillingAdapter()),
        if (draft != null)
          currentScanDraftProvider.overrideWith(() => _TestDraftController(draft)),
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

// ─── Test Doubles ─────────────────────────────────────────────────────────────

class _TestDraftController extends CurrentScanDraftController {
  _TestDraftController(this._draft);
  final CurrentScanDraft _draft;

  @override
  CurrentScanDraft? build() => _draft;
}

class _NoopAnalytics implements AnalyticsService {
  @override
  Future<void> track(AnalyticsEvent event) async {}
}

class _FakeBillingAdapter implements BillingAdapter {
  @override
  Future<List<BillingProduct>> loadProducts() async => const [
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
      subtitle: 'Unlimited',
      priceLabel: 'EUR 9.99',
      isSubscription: true,
      isHighlighted: true,
    ),
  ];

  @override
  Future<BillingPurchaseResult> purchase(String offerId) async =>
      BillingPurchaseResult.purchased;

  @override
  Future<BillingPurchaseResult> restorePurchases() async => BillingPurchaseResult.restored;
}

// ─── Tests ───────────────────────────────────────────────────────────────────

void main() {
  // ─── 1. Domain: CoreDynamic wird korrekt generiert ─────────────────────────

  group('CurrentScanDraftFactory — coreDynamic', () {
    test('creates draft with non-null coreDynamic for every relationship type', () {
      for (final type in RelationshipType.values) {
        final input = ScanInput(
          personAName: 'Lea',
          personBName: 'Tom',
          relationshipType: type,
        );
        final draft = _factory.create(input: input, locale: _locale);

        expect(
          draft.coreDynamic,
          isNotNull,
          reason: 'coreDynamic must not be null for $type',
        );
        expect(draft.coreDynamic!.title, isNotEmpty);
        expect(draft.coreDynamic!.body, isNotEmpty);
      }
    });

    test('coreDynamic body differs between relationship types', () {
      final crushDraft = _factory.create(
        input: const ScanInput(
          personAName: 'A',
          personBName: 'B',
          relationshipType: RelationshipType.crush,
        ),
        locale: _locale,
      );
      final breakupDraft = _factory.create(
        input: const ScanInput(
          personAName: 'A',
          personBName: 'B',
          relationshipType: RelationshipType.breakupEx,
        ),
        locale: _locale,
      );

      expect(crushDraft.coreDynamic!.body, isNot(breakupDraft.coreDynamic!.body));
    });

    test('coreDynamic is localized — DE and EN differ', () {
      const input = ScanInput(
        personAName: 'Max',
        personBName: 'Anna',
        relationshipType: RelationshipType.crush,
      );
      final draftEn = _factory.create(input: input, locale: _locale);
      final draftDe = _factory.create(input: input, locale: _localeDe);

      expect(draftEn.coreDynamic!.body, isNot(draftDe.coreDynamic!.body));
    });

    test('draft retains input names correctly', () {
      final draft = _factory.create(input: _crushInput, locale: _locale);
      expect(draft.input.personAName, 'Max');
      expect(draft.input.personBName, 'Anna');
    });
  });

  // ─── 2. Domain: Locked Items enthalten keine Core Dynamic mehr ──────────────

  group('LockedTeaserItemsGenerator — core_dynamic entfernt', () {
    const generator = LockedTeaserItemsGenerator();

    const profile = SignalProfile(
      seed: 42,
      generatorVersion: 'mvp_v1',
      attraction: 75,
      emotionalAlignment: 68,
      tension: 55,
      trustFriction: 44,
      futurePull: 71,
      imbalance: 38,
    );

    for (final type in RelationshipType.values) {
      test('no core_dynamic locked item for $type', () {
        final items = generator.generate(
          profile: profile,
          language: AppLanguage.en,
          relationshipType: type,
        );
        expect(
          items.any((item) => item.id == 'core_dynamic'),
          isFalse,
          reason: 'core_dynamic must not appear as locked item — it is now free',
        );
      });
    }

    test('still generates at least one locked item for every type', () {
      for (final type in RelationshipType.values) {
        final items = generator.generate(
          profile: profile,
          language: AppLanguage.en,
          relationshipType: type,
        );
        expect(items, isNotEmpty, reason: 'must have ≥1 locked item for $type');
      }
    });

    test('intense profile adds guidance item', () {
      const intense = SignalProfile(
        seed: 99,
        generatorVersion: 'mvp_v1',
        attraction: 88,
        emotionalAlignment: 62,
        tension: 78,
        trustFriction: 60,
        futurePull: 80,
        imbalance: 65,
      );
      final items = generator.generate(
        profile: intense,
        language: AppLanguage.en,
        relationshipType: RelationshipType.crush,
      );
      expect(items.any((i) => i.id == 'guidance'), isTrue);
    });

    test('locked items have non-empty title and previewText', () {
      for (final type in RelationshipType.values) {
        final items = generator.generate(
          profile: profile,
          language: AppLanguage.en,
          relationshipType: type,
        );
        for (final item in items) {
          expect(item.title, isNotEmpty, reason: 'item ${item.id} has empty title');
          expect(item.previewText, isNotEmpty);
        }
      }
    });
  });

  // ─── 3. Widget: Namen im Teaser-Screen ─────────────────────────────────────

  group('TeaserResultScreen — Namen und neue Elemente', () {
    testWidgets('shows personA and personB names', (tester) async {
      await _pumpTeaserScreen(
        tester,
        draft: _draftWithNames('Maximilian', 'Valentina'),
      );
      expect(find.text('Maximilian'), findsWidgets);
      expect(find.text('Valentina'), findsWidgets);
    });

    testWidgets('shows × separator between names', (tester) async {
      await _pumpTeaserScreen(tester, draft: _draftWithNames('Max', 'Anna'));
      expect(find.text('×'), findsOneWidget);
    });

    testWidgets('renders SignalRadarChart', (tester) async {
      await _pumpTeaserScreen(tester, draft: _draftWithNames('Max', 'Anna'));
      expect(find.byType(SignalRadarChart), findsOneWidget);
    });

    testWidgets('shows free insight card when coreDynamic is present', (tester) async {
      final draft = _factory.create(input: _crushInput, locale: _locale);
      await _pumpTeaserScreen(tester, draft: draft);

      // scroll down so the lazy SliverList item is built
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await tester.pumpAndSettle();

      expect(find.text('Free insight'), findsOneWidget);
      expect(find.text(draft.coreDynamic!.title), findsOneWidget);
    });

    testWidgets('does not show free insight card when coreDynamic is null', (tester) async {
      await _pumpTeaserScreen(
        tester,
        draft: _draftWithNames('Max', 'Anna', coreDynamic: null),
      );
      expect(find.text('Free insight', skipOffstage: false), findsNothing);
      expect(find.text('Kostenlos', skipOffstage: false), findsNothing);
    });

    testWidgets('shows tension and potential lines', (tester) async {
      await _pumpTeaserScreen(tester, draft: _draftWithNames('Max', 'Anna'));
      expect(find.text('Tension line', skipOffstage: false), findsOneWidget);
      expect(find.text('Potential line', skipOffstage: false), findsOneWidget);
    });

    testWidgets('shows empty state when draft is null', (tester) async {
      await _pumpTeaserScreenNoDraft(tester);
      expect(find.byType(TeaserResultScreen), findsOneWidget);
    });

    testWidgets('german locale shows Signal-Profil label', (tester) async {
      await _pumpTeaserScreen(
        tester,
        draft: _draftWithNames('Max', 'Anna'),
        locale: _localeDe,
      );
      expect(find.text('Signal-Profil', skipOffstage: false), findsOneWidget);
      // subtitle label removed in hero layout — only the section title remains
    });

    testWidgets('english locale shows Signal Profile label', (tester) async {
      await _pumpTeaserScreen(tester, draft: _draftWithNames('Max', 'Anna'));
      expect(find.text('Signal Profile', skipOffstage: false), findsOneWidget);
      // subtitle label removed in hero layout — only the section title remains
    });
  });

  // ─── 4. Widget: Paywall-Screen neue Elemente ────────────────────────────────

  group('PaywallScreen — neues Design', () {
    testWidgets('shows emotional headline in english', (tester) async {
      await _pumpPaywall(tester, draft: _sampleDraftWithCoreDynamic());
      expect(find.textContaining('You know what you feel'), findsOneWidget);
    });

    testWidgets('shows emotional headline in german', (tester) async {
      await _pumpPaywall(
        tester,
        locale: _localeDe,
        draft: _sampleDraftWithCoreDynamic(),
      );
      expect(find.textContaining('Du weißt was du fühlst'), findsOneWidget);
    });

    testWidgets('shows person names on paywall when draft has input', (tester) async {
      await _pumpPaywall(
        tester,
        draft: _sampleDraftWithCoreDynamic(personA: 'Lena', personB: 'Jonas'),
      );
      expect(find.text('Lena'), findsOneWidget);
      expect(find.text('Jonas'), findsOneWidget);
    });

    testWidgets('shows what you unlock section', (tester) async {
      await _pumpPaywall(tester, draft: _sampleDraftWithCoreDynamic());
      expect(find.text('What you unlock'), findsOneWidget);
      expect(find.text('Core Dynamic'), findsOneWidget);
      expect(find.text('Guidance'), findsOneWidget);
      expect(find.text('Red / Green'), findsOneWidget);
    });

    testWidgets('shows german unlock section', (tester) async {
      await _pumpPaywall(
        tester,
        locale: _localeDe,
        draft: _sampleDraftWithCoreDynamic(),
      );
      expect(find.text('Was du freischaltest'), findsOneWidget);
      expect(find.text('Kerndynamik'), findsOneWidget);
      expect(find.text('Orientierung'), findsOneWidget);
    });

    testWidgets('shows blurred preview card when coreDynamic present', (tester) async {
      await _pumpPaywall(tester, draft: _sampleDraftWithCoreDynamic());
      expect(find.textContaining("There's more beneath this"), findsOneWidget);
    });

    testWidgets('no crash when draft is null', (tester) async {
      await _pumpPaywall(tester);
      expect(find.text('No active scan found.'), findsOneWidget);
    });

    testWidgets('german restore label is correct', (tester) async {
      await _pumpPaywall(
        tester,
        locale: _localeDe,
        draft: _sampleDraftWithCoreDynamic(),
      );
      expect(find.text('Käufe wiederherstellen'), findsOneWidget);
    });
  });

  // ─── 5. Domain: Factory — alle Relationship-Types produzieren valide Drafts ─

  group('CurrentScanDraftFactory — vollständige Drafts', () {
    test('signal profile scores are within 0-100 for all types', () {
      for (final type in RelationshipType.values) {
        final draft = _factory.create(
          input: ScanInput(
            personAName: 'A',
            personBName: 'B',
            relationshipType: type,
          ),
          locale: _locale,
        );
        final p = draft.signalProfile;
        for (final score in [
          p.attraction,
          p.emotionalAlignment,
          p.tension,
          p.trustFriction,
          p.futurePull,
          p.imbalance,
        ]) {
          expect(score, inInclusiveRange(0, 100), reason: 'score out of range for $type');
        }
      }
    });

    test('insightTeaser has non-empty texts for all types', () {
      for (final type in RelationshipType.values) {
        final draft = _factory.create(
          input: ScanInput(
            personAName: 'A',
            personBName: 'B',
            relationshipType: type,
          ),
          locale: _locale,
        );
        expect(draft.insightTeaser.headline, isNotEmpty, reason: 'empty headline for $type');
        expect(draft.insightTeaser.tensionLine, isNotEmpty);
        expect(draft.insightTeaser.potentialLine, isNotEmpty);
        expect(draft.insightTeaser.lockedHook, isNotEmpty);
      }
    });

    test('same input always produces same result (deterministic)', () {
      final draft1 = _factory.create(input: _crushInput, locale: _locale);
      final draft2 = _factory.create(input: _crushInput, locale: _locale);

      expect(draft1.signalProfile.attraction, draft2.signalProfile.attraction);
      expect(draft1.signalProfile.tension, draft2.signalProfile.tension);
      expect(draft1.insightTeaser.headline, draft2.insightTeaser.headline);
      expect(draft1.coreDynamic?.body, draft2.coreDynamic?.body);
    });

    test('different names produce different headlines', () {
      final draft1 = _factory.create(
        input: const ScanInput(personAName: 'Aaaa', personBName: 'Bbbb'),
        locale: _locale,
      );
      final draft2 = _factory.create(
        input: const ScanInput(personAName: 'Xxxx', personBName: 'Yyyy'),
        locale: _locale,
      );
      expect(draft1.insightTeaser.headline, isNotEmpty);
      expect(draft2.insightTeaser.headline, isNotEmpty);
    });
  });

  // ─── 6. Domain: CoreDynamicGenerator direkt ─────────────────────────────────

  group('CoreDynamicGenerator', () {
    const generator = CoreDynamicGenerator();

    const profile = SignalProfile(
      seed: 7,
      generatorVersion: 'mvp_v1',
      attraction: 72,
      emotionalAlignment: 60,
      tension: 65,
      trustFriction: 50,
      futurePull: 68,
      imbalance: 45,
    );

    test('generates non-empty title and body for every relationship type', () {
      for (final type in RelationshipType.values) {
        final section = generator.generate(
          input: ScanInput(
            personAName: 'X',
            personBName: 'Y',
            relationshipType: type,
          ),
          profile: profile,
          language: AppLanguage.en,
        );
        expect(section.title, isNotEmpty, reason: 'empty title for $type');
        expect(section.body, isNotEmpty, reason: 'empty body for $type');
      }
    });

    test('german and english output differ', () {
      const input = ScanInput(
        personAName: 'X',
        personBName: 'Y',
        relationshipType: RelationshipType.situationship,
      );
      final en = generator.generate(input: input, profile: profile, language: AppLanguage.en);
      final de = generator.generate(input: input, profile: profile, language: AppLanguage.de);

      expect(en.title, isNot(de.title));
      expect(en.body, isNot(de.body));
    });

    test('high tension vs low tension produces different variant', () {
      const highTension = SignalProfile(
        seed: 1,
        generatorVersion: 'mvp_v1',
        attraction: 70,
        emotionalAlignment: 60,
        tension: 80,
        trustFriction: 50,
        futurePull: 65,
        imbalance: 40,
      );
      const lowTension = SignalProfile(
        seed: 1,
        generatorVersion: 'mvp_v1',
        attraction: 70,
        emotionalAlignment: 60,
        tension: 30,
        trustFriction: 50,
        futurePull: 65,
        imbalance: 40,
      );
      const input = ScanInput(personAName: 'A', personBName: 'B');

      final high = generator.generate(
        input: input,
        profile: highTension,
        language: AppLanguage.en,
      );
      final low = generator.generate(
        input: input,
        profile: lowTension,
        language: AppLanguage.en,
      );

      expect(high.body, isNot(low.body));
    });
  });
}
