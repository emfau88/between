class EntitlementState {
  const EntitlementState({
    this.hasPremiumAccess = false,
    this.isRestoring = false,
    this.isUnlocking = false,
  });

  final bool hasPremiumAccess;
  final bool isRestoring;
  final bool isUnlocking;

  EntitlementState copyWith({
    bool? hasPremiumAccess,
    bool? isRestoring,
    bool? isUnlocking,
  }) {
    return EntitlementState(
      hasPremiumAccess: hasPremiumAccess ?? this.hasPremiumAccess,
      isRestoring: isRestoring ?? this.isRestoring,
      isUnlocking: isUnlocking ?? this.isUnlocking,
    );
  }
}
