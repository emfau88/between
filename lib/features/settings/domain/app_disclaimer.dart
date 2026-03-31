class AppDisclaimer {
  const AppDisclaimer({
    required this.version,
    required this.accepted,
    this.acceptedAtIso8601,
  });

  factory AppDisclaimer.initial() {
    return const AppDisclaimer(version: currentVersion, accepted: false);
  }

  factory AppDisclaimer.acceptedNow() {
    return AppDisclaimer(
      version: currentVersion,
      accepted: true,
      acceptedAtIso8601: DateTime.now().toUtc().toIso8601String(),
    );
  }

  static const currentVersion = 'v1';

  final String version;
  final bool accepted;
  final String? acceptedAtIso8601;
}
