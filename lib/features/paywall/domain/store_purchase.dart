/// Store-unabhängige Sicht auf einen Kauf, wie ihn der Billing-Adapter meldet.
enum StorePurchaseStatus {
  /// Zahlung noch nicht abgeschlossen (z. B. verzögerte Zahlungsmethode).
  /// Darf niemals Zugang freischalten.
  pending,

  /// Bezahlt und gültig.
  purchased,

  /// Vom Store als „wiederhergestellt“ gemeldet. Schaltet nichts frei:
  /// Zugang entsteht nur aus [purchased] oder aus dem Abgleich mit
  /// den aktuell besessenen Käufen.
  restored,

  canceled,
  failed,
}

class StorePurchase {
  const StorePurchase({
    required this.productId,
    required this.purchaseToken,
    required this.status,
  });

  final String productId;

  /// Eindeutiger Kauf-Token des Stores (Android: purchaseToken).
  /// Leer bei Abbruch/Fehler.
  final String purchaseToken;

  final StorePurchaseStatus status;
}

/// Momentaufnahme der aktuell besessenen Käufe: aktive Abos und noch nicht
/// verbrauchte Einmalkäufe.
class OwnedPurchases {
  const OwnedPurchases({required this.purchases, required this.isReliable});

  /// Abfrage fehlgeschlagen oder Plattform ohne Abfrage – der bisher
  /// gespeicherte Zugang bleibt dann unverändert.
  const OwnedPurchases.unavailable() : purchases = const [], isReliable = false;

  final List<StorePurchase> purchases;
  final bool isReliable;
}
