/// Ergebnis eines Abgleichs mit den Käufen des Store-Kontos.
enum RestoreOutcome {
  /// Ein aktives Abo wurde gefunden.
  subscriptionActive,

  /// Mindestens ein bezahlter, noch nicht eingelöster Report wurde gefunden.
  unlockRestored,

  /// Abfrage erfolgreich, aber nichts Aktives gefunden.
  nothingFound,

  /// Store nicht erreichbar – gespeicherter Zugang bleibt unverändert.
  storeUnavailable,
}
