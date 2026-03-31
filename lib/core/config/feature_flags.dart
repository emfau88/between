class FeatureFlags {
  const FeatureFlags({
    required this.enablePricingExperiments,
    required this.enablePaywallVariantTesting,
    required this.enableAnalyticsDebugLogging,
  });

  final bool enablePricingExperiments;
  final bool enablePaywallVariantTesting;
  final bool enableAnalyticsDebugLogging;

  static const FeatureFlags baseline = FeatureFlags(
    enablePricingExperiments: false,
    enablePaywallVariantTesting: false,
    enableAnalyticsDebugLogging: false,
  );
}
