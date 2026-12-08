class EntitlementState {
  const EntitlementState({
    this.hasPremiumAccess = false,
    this.unlockCredits = 0,
    this.isRestoring = false,
  });

  /// Aktives Abo. Wird bei jedem erfolgreichen Store-Abgleich neu gesetzt
  /// und bei Kündigung/Ablauf wieder entzogen.
  final bool hasPremiumAccess;

  /// Bezahlte, noch nicht eingelöste Einzel-Reports.
  final int unlockCredits;

  final bool isRestoring;

  bool get canUnlockWithoutPurchase => hasPremiumAccess || unlockCredits > 0;

  EntitlementState copyWith({
    bool? hasPremiumAccess,
    int? unlockCredits,
    bool? isRestoring,
  }) {
    return EntitlementState(
      hasPremiumAccess: hasPremiumAccess ?? this.hasPremiumAccess,
      unlockCredits: unlockCredits ?? this.unlockCredits,
      isRestoring: isRestoring ?? this.isRestoring,
    );
  }
}
