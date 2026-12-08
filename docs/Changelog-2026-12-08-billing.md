# Changelog — 2026-12-08: Billing-Lecks geschlossen

## Behobene Fehler

| # | Fehler (alt) | Folge | Fix |
|---|---|---|---|
| 1 | `singleunlock` wurde per `buyNonConsumable` gekauft und nie verbraucht | Zweiter Einzelkauf scheitert bei Google Play mit „bereits gekauft“, ohne Rückmeldung | Kauf als Verbrauchsprodukt; wird **nach** der Gutschrift beim Store verbraucht |
| 2 | „Käufe wiederherstellen“ gab bei *jedem* wiederhergestellten Kauf dauerhaft Premium | 1,99 € + Wiederherstellen = unbegrenzter Zugang | Wiederherstellen gibt Abo-Zugang nur bei aktivem Abo; Einzelkauf wird zu genau einem Report-Guthaben |
| 3 | Abo-Zugang war ein lokales Flag, das nie entzogen wurde | Kündigung = Premium für immer | Abgleich mit Google Play bei jedem App-Start; kein aktives Abo → Zugang wird entzogen |
| 4 | Kauf-Ergebnis nur 1 Minute abgewartet, spätere Meldungen ignoriert | Bezahlt, aber nicht freigeschaltet | Kauf-Updates werden global verarbeitet; späte/ausstehende Käufe werden gutgeschrieben |
| 5 | Plugin-Restore markiert auch **ausstehende** Zahlungen als „restored“ | Zugang ohne Zahlung möglich | Zugang nur aus Status `purchased`; „restored“-Meldungen schalten nichts frei |

## Neues Modell

- **Abo** (`subscription_monthly`, Alt-ID `subscription_yearly`): Zugang, solange Google Play es als aktiv meldet (auch gekündigt bis Laufzeitende).
  Ist der Store nicht erreichbar, bleibt der gespeicherte Zustand.
- **Einzel-Report** (`singleunlock`): wird als Guthaben gutgeschrieben, genau einmal pro Kauf-Token (Schutz gegen Doppelbuchung, übersteht Neustarts).
  Das Guthaben wird erst abgezogen, wenn der Report gespeichert ist.
- Freischalt-Reihenfolge: aktives Abo → offenes Guthaben → neuer Kauf.
- Paywall: Wer schon Zugang hat, sieht „Report freischalten“ statt der Kaufangebote.
  Es gibt Rückmeldungen für ausstehende Käufe, fehlgeschlagene Käufe und das Ergebnis von „Wiederherstellen“.

## Einmaliger Effekt beim ersten Start nach dem Update

- Wer früher einen Einzel-Report gekauft hat (nie verbraucht), bekommt einmalig 1 Guthaben gutgeschrieben, und der Kauf wird verbraucht.
- Wer Premium nur über Einzelkauf + „Wiederherstellen“ bekommen hat oder sein Abo gekündigt hat, verliert den unbegrenzten Zugang.
  Bereits freigeschaltete Reports im Verlauf bleiben lesbar.

## Geänderte Dateien

- `lib/features/paywall/domain/`: `entitlement_provider.dart` (Kern), `entitlement_state.dart`, `billing_adapter.dart`, `billing_purchase_result.dart`, neu: `store_purchase.dart`, `restore_outcome.dart`
- `lib/features/paywall/data/play_billing_adapter.dart`, `fake_billing_adapter.dart`
- `lib/features/results/presentation/premium_unlock_controller.dart`
- `lib/features/paywall/presentation/paywall_screen.dart`
- `lib/features/settings/...`: Guthaben und verbuchte Kauf-Tokens persistieren
- `lib/core/config/pricing_config.dart`: Produkt-Klassifizierung + Alt-Abo-ID
- `lib/main.dart`: Store-Abgleich beim Start
- `pubspec.yaml`: `in_app_purchase_android` als direkte Abhängigkeit (gleiche Version wie bisher transitiv)

## Tests

- Neu: `test/features/paywall/domain/entitlement_controller_test.dart` (17 Tests), `test/features/results/presentation/premium_unlock_controller_test.dart` (6 Tests), gemeinsamer Fake `test/support/scripted_billing_adapter.dart`
- Gesamt: 193 Tests grün, `flutter analyze` ohne Fehler/Warnungen
- Mutationstest: Jeder der alten Fehler (1, 2, 3, 5 sowie die fehlende Doppelbuchungs-Sperre) wurde testweise wieder eingebaut und von den Tests erkannt.

## Vor dem Release manuell prüfen (nicht automatisierbar)

Mit einem Lizenztester-Konto in der Play Console (interner Test-Track):

- [ ] Einzel-Report kaufen → Report öffnet sich
- [ ] Zweiten Einzel-Report für eine andere Person kaufen → funktioniert (vorher: „bereits gekauft“)
- [ ] Nach Einzelkauf „Käufe wiederherstellen“ → **kein** Abo-Zugang
- [ ] Abo kaufen → Reports ohne weiteren Kauf freischaltbar
- [ ] Test-Abo kündigen und ablaufen lassen (Test-Abos laufen in Minuten ab) → App neu starten → Paywall zeigt wieder Angebote
- [ ] Langsame Testkarte („Slow test card, approves after a few minutes“) → Meldung „bestätigt deinen Kauf noch“ → nach Freigabe freischaltbar
- [ ] Flugmodus beim Start mit aktivem Abo → Zugang bleibt

## Bekannte Grenzen

- Prüfung nur auf dem Gerät, keine serverseitige Prüfung der Kaufbelege. Mit Root-Zugriff manipulierbar.
  Für den Maßstab der App vorerst akzeptabel; ein Server-Check (Play Developer API) ist der nächste Schritt.
- Abo-Ablauf wird beim App-Start erkannt, nicht während die App im Hintergrund weiterläuft.
- iOS: keine verlässliche Abfrage der aktiven Käufe implementiert (App ist dort nicht im Store). Der gespeicherte Zustand bleibt dort unverändert.
