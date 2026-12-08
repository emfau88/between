import 'billing_product.dart';
import 'store_purchase.dart';

abstract interface class BillingAdapter {
  Future<List<BillingProduct>> loadProducts();

  /// Alle Kauf-Updates des Stores – auch solche, die erst lange nach dem
  /// Kaufdialog eintreffen. Muss früh abonniert werden, damit kein
  /// bezahlter Kauf verloren geht.
  Stream<StorePurchase> get purchaseUpdates;

  /// Öffnet den Kaufdialog. `true` heißt nur: Dialog wurde gestartet.
  /// Das Ergebnis kommt über [purchaseUpdates].
  Future<bool> launchPurchase(String productId, {required bool consumable});

  /// Aktive Abos und noch nicht verbrauchte Einmalkäufe des Store-Kontos.
  Future<OwnedPurchases> queryOwnedPurchases();

  /// Schließt einen Kauf beim Store ab: Abos werden bestätigt,
  /// Einmalkäufe ([consume]) verbraucht, damit sie erneut kaufbar sind.
  /// `false` = nicht erledigt, wird beim nächsten Abgleich erneut versucht.
  Future<bool> finalizePurchase(
    StorePurchase purchase, {
    required bool consume,
  });
}
