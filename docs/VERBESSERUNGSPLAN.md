# Verbesserungsplan between

Stand: 08.12.2026 · Grundlage: Code-Analyse, Screenshots aller Screens, Durchrechnung aller 29.184 möglichen Eingaben durch den echten Report-Generator.

**Legende**

| Zeichen | Bedeutung |
|---|---|
| **P0** | Kostet Geld oder Glaubwürdigkeit. Gehört ins nächste Update. |
| **P1** | Großer Hebel, baut auf P0 auf. |
| **P2** | Wichtig, aber erst wenn P0/P1 stehen. |
| ⚡ | Quick Win: höchstens ca. 1 Personentag, spürbare Wirkung |
| PT | Personentage Entwicklung · **Text-PT** = Personentage Texten/Lektorat |

---

## 1. Quick Wins auf einen Blick

Wenig Aufwand, große Wirkung. Das meiste geht in einem Sprint. ✅ = erledigt (08.12.2026).

| # | Was | Aufwand | Warum es sich lohnt | Abschnitt |
|---|---|---|---|---|
| 1 | ✅ „MVP-Daten“ aus dem Onboarding-Text entfernen | 5 min | Interne Entwicklersprache im ersten Screen zerstört das Premium-Gefühl | A3 |
| 2 | ✅ Radar-Label „Vertrauen“ korrigieren | 15 min | Zeigt „Vertrauen 61“, gemeint ist hohe **Reibung**. Die Aussage ist ins Gegenteil verkehrt. | A3 |
| 3 | ✅ Kommafehler auf Paywall und gesperrten Kacheln | 30 min | Fehler genau auf dem Geld-Screen | A3 |
| 4 | ✅ „/ Monat“ an den Abo-Preis | 15 min | Klarheit und Vorgabe von Google Play | D2 |
| 5 | ✅ Verlauf: zusammenklebender Text („68Freigeschaltet“) | 30 min | Sichtbarer Layoutfehler | A3 |
| 6 | Paywall-Vorschau zeigt nicht mehr den Gratis-Text | 1–2 h | Bisher wird verschwommen ein Text gezeigt, den die Nutzerin schon gelesen hat | B1.4 |
| 7 | „Dating“ bekommt die Kennenlern-Fragen | 2–4 h | Heute 0 Fragen → immer dasselbe Ergebnis | B1.1 |
| 8 | Push-Erlaubnis direkt nach dem Ergebnis anfragen | ≤1 PT | Heute nur in den Einstellungen, standardmäßig aus. Der Erinnerungs-Check erreicht praktisch niemanden. | C1 |
| 9 | Paywall: Preis und Kaufbutton in den sichtbaren Bereich | ≤1 PT | Beim Öffnen ist kein Preis sichtbar | D2 |
| 10 | Schriften in die App packen statt zur Laufzeit von Google laden | 1–2 h | Widerspricht „bleibt lokal“, springende Schrift beim ersten Start | E3 |
| 11 | Mindestgröße 12 px für Radar-Beschriftung und gesperrte Kacheln | 1 h | 9–11 px sind auf dem Handy nicht lesbar | E1 |
| 12 | Text-Prüftest für alle Textbausteine (siehe B1.5) | 2–3 h | Verhindert, dass solche Fehler je wieder ausgeliefert werden | B1.5 |
| 13 | ✅ Ungenutztes `assets/images/background.png` (525 KB) entfernen | 5 min | Kleinere App | E3 |

---

## 2. Release-Fahrplan

| Update | Inhalt | Ziel |
|---|---|---|
| **Update A** (nächstes Release, ca. 3 Wochen) | Fundament (A), alle Quick Wins, **Content-Update 1** (B1) | Kein Geldverlust mehr, keine falschen Texte mehr, deutlich weniger gleiche Reports, Daten fließen |
| **Update B** (+4–6 Wochen) | **Content-Update 2** (B2), Retention (C), Abo neu begründen (D1) | Gründe zum Wiederkommen, ein Abo, das etwas Laufendes bietet |
| **Update C** | Optik-Redesign (E), Share-Karte (D3), Server-Prüfung der Käufe | Premium-Look, Reichweite |

Die Reihenfolge ist nicht beliebig:
- **Bezahl-Fix nicht an die Inhalte koppeln.** Bezahl-Fix und Quick Wins gehen als eigenes kleines Update raus, sobald der manuelle Kauftest bestanden ist. Danach Content-Update 1a, dann der Rest von Update A.
- **Share (D3) erst nach B1/B2.** Sonst teilen Freundinnen identische Texte und machen den Baukasten öffentlich.
- **Klarheitsreise (C2) erst nach B2.** Ohne mehr Inhalt wiederholt sie sich nach drei Tagen.

---

## A. Fundament

### A1. Bezahlen — P0
- [x] Bezahl-Lecks geschlossen: Einzelkauf wird verbraucht, „Wiederherstellen“ gibt kein Dauer-Premium mehr, Abo wird beim Start mit Google Play abgeglichen, späte und ausstehende Käufe gehen nicht verloren. *Erledigt, Commit `a76b814`, Details in `docs/Changelog-2026-12-08-billing.md`*
- [ ] ⚡ **Manueller Kauftest mit Lizenztester-Konto** (Checkliste im Changelog). Pflicht vor dem Release. *0,5 PT*
- [ ] Serverseitige Prüfung der Kaufbelege (Google Play Developer API, Benachrichtigungen bei Abo-Änderungen). *P2 · 3–5 PT*
- [ ] Abo-Status zusätzlich bei Rückkehr der App in den Vordergrund prüfen (gedrosselt, z. B. alle 12 h). *P2 · 0,5 PT*

### A2. Messen — P0
- [ ] Analytics anbinden: PostHog (EU-Hosting) oder Firebase, plus Einwilligungsdialog nach TTDSG. *1–2 PT*
  - Ersetzt den `NoopAnalyticsService` in `lib/core/analytics/analytics_service.dart`.
- [ ] Fehlende Events ergänzen (`analytics_events.dart`): `scan_started`, `scan_step_completed(step)`, `scan_abandoned(step)`, `teaser_viewed(type, pattern)`, `paywall_viewed`, `offer_selected(id)`, `purchase_result(id, result)`, `restore_result(outcome)`, `report_opened`, `push_opt_in(result)`, `app_opened(days_since_install)`. *0,5 PT*
  - Das Muster (`pattern`) mitsenden. Erst dann sieht man, welche Texte kaufen lassen.
- [ ] Wöchentliche Auswertung festlegen: Abbruch pro Scan-Schritt, Teaser→Paywall, Paywall→Kauf, Wiederkehr nach 1 und 7 Tagen. *0,5 PT*

### A3. Glaubwürdigkeits-Fehler — P0
- [x] ⚡ `onboardingIntroCardThreeBody` (DE+EN): „MVP-Daten“ entfernen. `lib/app/l10n/arb/app_*.arb`
- [x] ⚡ Radar: Achse `trustFriction` heißt „Vertrauen“ und hat kein Reibungs-Symbol. Umbenennen in „Unsicherheit“ bzw. „Vertrauensreibung“ und mit ↓ als Belastung markieren. `lib/shared/widgets/signal_radar_chart.dart` (Label ca. Z. 81, Erklärtext ca. Z. 302/311, Pfeil-Logik ca. Z. 392)
- [x] ⚡ Kommafehler auf der Paywall: „Du weißt, was du fühlst.“ / „Schalte frei, um …“ / gesperrte Kacheln „…, wenn …“. `paywall_screen.dart`, `locked_teaser_items_generator.dart`
- [x] ⚡ Verlauf: „Anziehung 48 · Reibung 68“ klebt an „Freigeschaltet“. Abstand bzw. Umbruch in `history_screen.dart` (`_ScanRow`).
- [x] Latenter Umlaut-Fehler: `softenStatement` ersetzt mit „fuer“ statt „für“. `lib/features/results/domain/text/safe_interpretation.dart` *(5 min)*
- [x] Beim Umsetzen gefunden und mit behoben: Entwicklersprache in zwei Leer-Hinweisen („Teaser-Flow“, „Unlock-Flow“), falscher Umbruch der Radar-Achse „Ungleichgewich / t“, Tautologie in einer gesperrten Kachel („vermeidet, wenn Klarheit vermieden wird“).

---

## B. Inhalte (ohne KI-Modell)

### Ausgangslage (gemessen)

| Typ | Verschiedene Premium-Reports | Verschiedene Texte „Kerndynamik“ | Größtes Muster |
|---|---|---|---|
| Schwarm | 38 | 6 | 56 % |
| Kennenlernen | 34 | 4 | **93 %** |
| Situationship | 21 | 4 | **93 %** |
| Ex | 45 | 8 | 44 % |
| Beziehung | 43 | 4 | 59 % |
| Dating | 4 | 1 | 100 % (keine Fragen) |
| **Gesamt** | **147** | | |

**In allen fünf Typen behauptet der Text in einem Teil der Fälle das Gegenteil dessen, was die Nutzerin angegeben hat** (mit dem echten Generator geprüft):

| Typ und Eingabe | Was die Nutzerin bekommt | Anteil der Antwortkombinationen |
|---|---|---|
| **Schwarm**, keine Reaktion oder gar keine Signale | „**Die Trennung ist passiert**, aber in dir ist sie noch nicht zu Ende …“. Der ganze Report handelt von einer Trennung, auch der Gratis-Teil. | 56 % |
| **Kennenlernen**, die andere Person schreibt meist zuerst oder beide gleich viel | „Du hältst den Kontakt eher am Laufen … Von der anderen Seite kommt Reaktion, aber **kaum eigener Antrieb**.“ | 59 % |
| **Situationship**, ich weiche mehr aus oder die andere Person investiert mehr | „… gibt **der anderen Person** den Vorteil der Offenheit, während **du** die Unsicherheit mittragen musst.“ | 56 % |
| **Ex**, ich schließe ab, es wird klarer | „Nach außen ist es vorbei, aber **innen läuft es weiter** …“ | 12 % |
| **Beziehung**, nah und verbunden, kein Auseinanderdriften | „Ihr funktioniert noch miteinander, aber **nicht mehr mit derselben Aufmerksamkeit** …“ | 15 % |

Die Anteile zählen jede Antwortkombination gleich. Wie oft echte Nutzerinnen diese Fälle treffen, zeigt erst die Messung (A2).

**Ursachen**
- Das Muster `projection_bias` enthält Trennungstexte, wird aber auch für Schwarm genutzt.
- Bei Beziehungen gibt es kein positives Muster, die Standardantwort ist `silent_drift`.
- Bei Ex fehlt ein Muster für „ich schließe ab“.
- Bei Kennenlernen ist `reactive_interest` („du trägst es allein“) die Standardantwort für fast alles, auch wenn die andere Person mehr schreibt.
- Bei Situationship gibt es kein Muster für „ich bremse“ oder „die andere Person investiert mehr“. Die Texte unterstellen immer, dass die andere Seite ausweicht.
- Außerdem: Namen kommen im Fließtext nicht vor, das „Anliegen“ beeinflusst nur unsichtbar die Zahlen, und die Kerndynamik steht dreimal wortgleich in der App.

### Content-Update 1 („das Schlimmste“) — P0, gehört in Update A

Ziel und Abnahme:
- 0 Fehlzuordnungen
- jeder Typ hat mindestens 4 Muster
- kein Muster deckt mehr als 45 % der Antworten eines Typs ab
- keine Wiederholung zwischen Gratis-Teil und Premium

Aufwand gesamt: **2,5–3 PT Entwicklung + 9–11 Text-PT** (DE schreiben, EN übertragen, Lektorat). Wird in zwei Schritten geliefert: **1a** (Light) und **1b** (Rest).

#### Content-Update 1a „Light: nichts Falsches mehr“ — P0, eigenes kleines Update
Ziel: **0 % Texte, die das Gegenteil der Antwort behaupten**, in allen Typen. Die Gleichförmigkeit wird hier noch nicht gelöst. 1a ist eine reine Teilmenge von 1b (gleiche Musternamen und Schlüssel), es wird nichts weggeworfen.
- [ ] Regeln für 5 neue Muster in `sub_pattern_detector.dart` *(0,5 PT)*:
  - Schwarm: keine Reaktion oder gar keine Signale → ★ `crush_no_echo` (vorerst für alle; die Aufteilung mit `crush_from_afar` folgt in 1b)
  - Kennenlernen: `reactive_interest` nur noch, wenn ich meistens schreibe. Interesse echt, Kontakt reißt nicht ab, kein Stillstand → ★ `slow_but_real`. Sonst `inconsistent_warmth`.
  - Situationship: Ich weiche mehr aus oder die andere Person investiert mehr → ★ `own_hesitation` (vorerst beides zusammen; in 1b getrennt in `own_hesitation` und `they_lead`)
  - Ex: Ich schließe ab, und es zieht mich nicht zurück → ★ `letting_go`
  - Beziehung: nah und verbunden, kein Auseinanderdriften, keine Eskalation → ★ `stable_with_question`
- [ ] Texte für die 5 Muster: 5 × 25 = **125 DE + 125 EN**. *ca. 3 Text-PT*
- [ ] Plausibilitätstest mit den fünf Gegenteil-Prüfungen aus der Tabelle oben (B1.2). *0,5 PT*
- [ ] ⚡ Dating-Fragen anzeigen (B1.1). Die Erkennung behandelt Dating schon wie Kennenlernen, es fehlen nur die Fragen.
- [ ] ⚡ Text-Prüftest (B1.5), damit die neuen Texte ohne Komma- und Umlautfehler hereinkommen.

Aufwand 1a: **ca. 1,5–2 PT + 3–4 Text-PT**.

Ergebnis (durchgerechnet):

| Typ | Falsche Aussagen heute → nach 1a | Größtes Muster nach 1a |
|---|---|---|
| Schwarm | 56 % → 0 % | 56 % |
| Kennenlernen | 59 % → 0 % | 63 % |
| Situationship | 56 % → 0 % | 56 % |
| Ex | 12 % → 0 % | 44 % |
| Beziehung | 15 % → 0 % | 44 % |

Optional **1a+**: zusätzlich `stalled_momentum` und `stay_out_of_fear` (+50 Texte je Sprache, ca. 1 Text-PT). Dann liegt das größte Muster bei Kennenlernen bei 37 % statt 63 %.

**1b** ist alles Folgende (B1.1–B1.5), soweit es nicht schon in 1a erledigt ist.

#### B1.1 Muster-Erkennung neu aufteilen und falsche Zuordnungen beheben
Datei: `lib/features/results/domain/text/sub_pattern_detector.dart`, Enum: `sub_pattern.dart`. Neue Muster sind mit ★ markiert. Die Prozente sind über alle 243 Antwortkombinationen je Typ durchgerechnet.

- [ ] **Schwarm** (danach max. 30 %). Regeln in dieser Reihenfolge:
  1. Keine Reaktion oder gar keine Signale, und dazu kaum Kontakt oder „wir kennen uns kaum“ → ★ `crush_from_afar`: „Schwärmen aus der Distanz. Du kennst vor allem dein Bild von {name}.“ (30 %)
  2. Keine Reaktion oder gar keine Signale, aber es gibt Kontakt → ★ `crush_no_echo`: „Dein Gefühl ist echt, die Resonanz fehlt (noch).“ (22 %)
  3. Eindeutig positive Signale → `emotional_openness_no_action` (bestehend; 26 % bis zum ★ `crush_self_block` aus Update 2)
  4. Sonst → `inconsistent_warmth` (22 %)
  - **`projection_bias` nie mehr für Schwarm verwenden.**
- [ ] **Kennenlernen** (danach max. 37 %, nach Update 2 max. 26 %):
  1. Meistens schreibe ich, und das Interesse wirkt nicht echt → `reactive_interest` (22 %)
  2. Richtung „stagniert“ → ★ `stalled_momentum` (26 %)
  3. Das Interesse fühlt sich echt an, und der Kontakt reißt nicht ab → ★ `slow_but_real`, **das erste positive Muster** (15 %)
  4. Sonst → `inconsistent_warmth` (37 %)
- [ ] **Situationship** (danach max. 33 %; korrigiert, die erste Fassung hatte für „ich weiche aus“ kein Muster):
  1. Ich weiche mehr aus → ★ `own_hesitation` (33 %)
  2. Die andere Person investiert mehr → ★ `they_lead` (22 %, aus Update 2 vorgezogen)
  3. Ich bleibe aus Angst, es zu verlieren → ★ `stay_out_of_fear` (15 %)
  4. Ich investiere mehr, und es ist nicht von beiden benannt → ★ `one_sided_investment` (10 %)
  5. Beide weichen aus → ★ `mutual_avoidance` (10 %)
  6. Sonst → `emotional_openness_no_action` (10 %)
- [ ] **Ex** (danach max. 44 %):
  1. Ich schließe ab, und es zieht mich nicht zurück → ★ `letting_go` (22 %)
  2. Danach die bestehenden Regeln für `abandoned`, `mutual_dissolution` und `generic_misalignment`. Der Rest bekommt die alten `projection_bias`-Texte, die tatsächlich zu Trennungen passen.
- [ ] **Beziehung** (danach max. 32 %):
  1. Es eskaliert, und wir sind nicht eng verbunden, oder konkrete Spannungen bei klarer Distanz → `high_tension_relationship` (30 %)
  2. Nicht distanziert, wir weichen nicht aus, wir driften nicht, und keiner hat sich verändert → ★ `stable_with_question`, **positiv**: „Die Basis trägt. Die Frage ist …“ (15 %)
  3. Einer von uns hat sich verändert → ★ `one_changed` (23 %)
  4. Sonst → `silent_drift` (32 %)
- [ ] ⚡ **Dating**: Kennenlern-Fragen anzeigen (`scan_input_screen.dart`, `_questionStepsFor`, Schrittzahl `dating ? 6 : 11`). Alternativ Dating mit Kennenlernen zusammenlegen. Heute gibt es keine Fragen, und das Ergebnis ist immer gleich.
- [ ] **Textbausteine für die 12 neuen Muster** (`assets/templates_de.json` / `_en.json`). Je Muster ein schlanker Satz von **25 Texten pro Sprache**: 3× Teaser-Überschrift, je 2× Spannung, Potenzial und Haken, je 2× Kerndynamik, Anziehung, Reibung, Schieflage, Timing, Widerspruch, Orientierung, Fazit. Insgesamt **300 Texte DE + 300 EN**, davon 125 + 125 schon in 1a. *ca. 7–8 Text-PT*
  - Schreibregeln: Namen statt „die andere Person“ ({name}, siehe B1.3). Für positive Muster gilt: ehrlich bleiben, nicht schönreden („Die Basis trägt, und genau deshalb lohnt sich der Blick auf …“).
- [ ] **Texte nach Typ überschreibbar machen**: Der Schlüssel wird zuerst als `coreDynamic_<muster>_<typ>` gesucht, sonst `coreDynamic_<muster>`. Dann kann ein geteiltes Muster nie wieder Texte für den falschen Typ liefern. `template_repository.dart`, `deterministic_template_library.dart` *0,5 PT*

#### B1.2 Wächter-Tests, damit es so bleibt
- [ ] **Verteilungstest**: Alle Antwortkombinationen je Typ durchrechnen. Der Test schlägt fehl, wenn ein Muster mehr als 45 % hat oder ein Typ weniger als 4 Muster. *0,5 PT* (Vorlage: dieselbe Durchrechnung wie in der Analyse)
- [ ] **Plausibilitätstest**: Erlaubte Muster pro Typ als feste Liste (Schwarm darf nie `projection_bias`, Beziehung braucht `stable_with_question`), dazu die fünf Gegenteil-Prüfungen aus der Tabelle (z. B. Kennenlernen: `reactive_interest` nur, wenn ich meistens schreibe). *0,25 PT, in 1a enthalten*
- [ ] **Vielfalt als Messwert**: Anzahl verschiedener Reports und verschiedener Kerndynamik-Texte je Typ ausgeben (Namen herausgerechnet). Untergrenze festschreiben, sodass sie nur steigen darf. *0,25 PT*
  - Der Hauptgewinn von Update A ist Korrektheit und Verteilung, nicht die reine Anzahl. Die Anzahl springt erst mit dem Antwort-Echo (B2.2).

#### B1.3 Namen in die Texte
- [ ] Platzhalter `{name}` (andere Person) und `{me}` (eigener Name) in der Template-Engine einführen. Fehlt der Wert, wird mit „die andere Person“ bzw. „du“ ersetzt. *0,5 PT*
- [ ] Bestehende 284 Texte je Sprache überarbeiten: „die andere Person“ / „die Person“ (DE 43×, EN 39×) durch `{name}` ersetzen, wo es natürlich klingt. Nicht in jedem Satz; ein- bis zweimal pro Abschnitt reicht. *1 Text-PT*
- [ ] Genitiv-Fallen vermeiden: Sätze so bauen, dass der Name im Nominativ oder Dativ steht („bei Jonas“, nicht „Jonas’ Verhalten“).

#### B1.4 Gratis und Premium sauber trennen
- [ ] Gratis-Teil bekommt einen **eigenen** Abschnitt „Erste Beobachtung“: 1–2 Sätze je Muster, die etwas zeigen, aber nichts auflösen. Die Kerndynamik bleibt Premium. Der erste bezahlte Absatz ist damit neu. *0,5 PT + 1 Text-PT*
  - `current_scan_draft_factory.dart` (`coreDynamic` → `freeInsight`), `teaser_result_screen.dart` (`_FreeDynamicCard`)
- [ ] ⚡ Paywall-Vorschau (`_BlurredPreviewCard`): einen **Premium-Abschnitt** verschwommen zeigen, z. B. den Anfang von „Verdeckte Schieflage“, nicht den Gratis-Text.

#### B1.5 Sprachqualität
- [ ] **Lektorat aller deutschen Textbausteine.** Kommas fehlen systematisch: „Was euch jetzt führt**,** ist …“, „Du denkst**,** dass …“, „das Ende**,** das nie …“. Dazu ein EN-Durchgang. *1,5 Text-PT*
- [ ] ⚡ **Text-Prüftest** über `templates_*.json` und `.arb` *(2–3 h)*:
  - verbotene Wörter: MVP, TODO, Platzhalter, „fuer/ueber/aehnlich“
  - doppelte Leerzeichen
  - nicht auflösbare `{platzhalter}`
  - Heuristik „Wort ohne Komma vor *dass/wenn/weil/ob*“ als Warnliste
  - Grenze für maximale Satzlänge

### Content-Update 2 („wirklich persönlich“) — P1, gehört in Update B

Ziel und Abnahme:
- mindestens 1.000 verschiedene Reports
- jeder Report greift mindestens 3 eigene Antworten auf
- jeder Report endet mit einem konkreten nächsten Schritt

Aufwand: **3–4 PT Entwicklung + 12–14 Text-PT**.

#### B2.1 Restliche Muster (★)
- [ ] `crush_self_block` (Signale positiv, die Bremse ist die Nutzerin selbst), `they_lead` für Kennenlernen (die andere Seite investiert mehr, die Nutzerin zögert; für Situationship schon in 1b), `named_but_open` (benannt, aber offen), `ex_contact_loop` (regelmäßiger Kontakt hält es offen). Je 25 Texte pro Sprache. *2,5 Text-PT*
  - Danach liegt jeder Typ bei höchstens etwa 33 %.

#### B2.2 Antwort-Echo („Was du beschrieben hast“)
- [ ] Je Antwortoption **ein Satz, der die Antwort aufgreift und einordnet**: 5 Typen × 5 Fragen × 3 Optionen = **75 Sätze × 2 Varianten × 2 Sprachen = 300 Texte**. *3 Text-PT*
  - Beispiel (Situationship, „Ich investiere mehr“): „Du hast gesagt, dass du mehr investierst als {name}. Das ist kein Detail. Es bestimmt, wer hier auf wen wartet.“
- [ ] Engine: 2–3 Echo-Sätze in Teaser und Kerndynamik einbauen. Auswahl nach „Aussagekraft“: Antworten an den Rändern vor neutralen Antworten. *1 PT*

#### B2.3 Das Anliegen sichtbar machen
- [ ] Neuer Abschnitt „Zu deiner Frage“: 8 Anliegen × 5 Typen = **40 Texte × 2 Sprachen**. Das gewählte Anliegen (Vertrauen, gemischte Signale, Zukunft, Verbindlichkeit, Distanz, Rückkehr, Warnsignale, allgemein) wird heute nur als unsichtbarer Zahlen-Schubs verwendet. *1,5 Text-PT + 0,5 PT*

#### B2.4 Premium mündet in Handlung
- [ ] Neuer Premium-Abschnitt **„Dein nächster Schritt“** je Muster (23 Muster × 2 Varianten). Drei Teile:
  - **Was du konkret tun kannst** (1 Handlung, kein Ratschlag-Brei)
  - **So könntest du es ansprechen**: ein Nachrichtenentwurf, der sich kopieren lässt
  - **Woran du in 7 Tagen merkst, ob sich etwas bewegt**: liefert gleichzeitig den Grund für den Verlaufs-Check (C3)

  *4 Text-PT + 0,5 PT (inkl. „Text kopieren“-Button)*
- [ ] Jeden Abschnitt nach dem Schema „Was ich sehe → Warum → Was das für dich heißt“ aufbauen (Überarbeitung). *1 Text-PT*

#### B2.5 Mehr Tiefe und Breite
- [ ] Varianten der Premium-Abschnitte für die 6 häufigsten Muster von 2 auf 4 erhöhen. *2 Text-PT*
- [ ] Gesperrte Vorschau-Kacheln je **Muster** statt je Typ (`locked_teaser_items_generator.dart`). Dann passt der Haken zur Situation. *0,5 PT + 0,5 Text-PT*
- [ ] Report als **Bausteinsystem** zusammensetzen: Eröffnung (Muster) + Echo (Antworten) + Anliegen + Vertiefung (Muster × Band) + nächster Schritt. Damit kommt die Vielfalt aus der Kombination statt aus der Textmenge. *1 PT*

### Später, mit KI-Modell (bewusst nicht jetzt)
- [ ] Freitext „Was ist zuletzt passiert?“ und Analyse von Chat-Screenshots. Dafür nötig: eigener Server, Datenschutz-Vertrag, Pseudonymisierung (Namen erst auf dem Gerät einsetzen), Sicherheitsregeln (Hinweise bei Anzeichen von Gewalt), Ehrlichkeit statt „bleibt lokal“. *P2 · 2–4 Wochen*

---

## C. Retention: Gründe, am nächsten Tag wiederzukommen

Grundsatz: Neue Tiefe gibt es nur aus **neuen Daten der Nutzerin**, nicht aus täglich „neu gemischten“ Texten. Mit dem heutigen Textbestand wiederholt sich eine tägliche Analyse nach drei Tagen, und das passt nicht zur Positionierung „geerdet, nicht mystisch“.

- [ ] **C1 ⚡ Push-Erlaubnis im richtigen Moment.** Nach dem Ergebnis fragen: „Soll ich dich in 3 Tagen erinnern nachzusehen, ob sich etwas bewegt hat?“ Standard: **diskrete Texte ohne Namen** auf dem Sperrbildschirm, Namen nur per Schalter. *P0 · ≤1 PT*
- [ ] **C2 Täglicher 20-Sekunden-Check-in** je Person: Kontakt heute? (er / ich / beide / Funkstille), Gefühl (1–5), optional ein Ereignis-Chip. *P1 · 6–10 PT*
  - Ab 5 Check-ins zeigt die App echte Muster: „An 4 von 5 Tagen hast du zuerst geschrieben.“
  - Für Ex: Zähler „Tage ohne Kontakt“.
  - **Schutz vor Grübel-Spiralen:** positiv rahmen („Tage, an denen es dir ohne Kontakt gut ging“), keine Sammelserie, die Druck macht.
- [ ] **C3 7-Tage-Klarheitsreise** (die Idee einer täglichen Analyse, in robuster Form). An Tag 1–7 schaltet sich je ein Premium-Kapitel kostenlos frei, dazu der Check-in. Daneben immer „Alles sofort für 1,99 €“. *P1 · 3–4 PT, erst nach B2*
  - **Nur als A/B-Test** (A2), weil der Spontankauf darunter leiden kann.
- [ ] **C4 Verlaufs-Check, der Veränderung erfasst.** Statt derselben fünf Fragen fragt der Check nach Veränderungen: „Seit dem 2. Dez.: mehr / gleich / weniger Kontakt?“ Dazu eine Zeitleiste für Anziehung und Reibung. Wird mit B2.4 „Woran du in 7 Tagen merkst“ verknüpft. *P1 · 3–4 PT*

---

## D. Monetarisierung und Wachstum

- [ ] **D1 Das Abo neu begründen.** Heute heißt „Unbegrenzt“: unbegrenzt fast dieselben Texte. Künftig enthält das Abo Check-ins, einen wöchentlichen Muster-Report, beliebig viele Personen und den Verlaufsvergleich. Preise erst testen, wenn A2 steht. *P1 · 2–3 PT, nach C2/C4*
- [ ] **D2 Paywall umbauen** *(P0 · 1–2 PT)*:
  - [ ] ⚡ Preis und Kaufbutton beim Öffnen sichtbar, die Liste der 7 Punkte darunter
  - [x] ⚡ „/ Monat“ am Abo-Preis
  - [ ] Die generische 7-Punkte-Liste durch die **persönlichen gesperrten Teaser** ersetzen („Was {name} vermeidet, wenn …“)
- [ ] **D3 Teilbare Ergebniskarte** im Story-Format, mit Option „nur Initialen“. *P2 · 2–3 PT, **erst nach B1 + B2***

---

## E. Optik

- [ ] **E1 Ergebnis-Screen neu ordnen** *(P1 · 3–5 PT)*:
  - [ ] Radar ersetzen durch zwei klar getrennte Gruppen „Was verbindet“ / „Was belastet“. Der Radar mischt gute und belastende Achsen, eine größere Fläche bedeutet weder gut noch schlecht.
  - [ ] Oben ein großer Kernsatz als Zitat, dazu die beiden Ringe, weniger Zahlen-Chips
  - [ ] Gesperrte Kacheln: statt knallvioletter Blöcke mit Mini-Text ein echter, verschwommener erster Satz („geschwärzter Text“)
  - [ ] ⚡ Mindestens 12–13 px Schrift
- [ ] **E2 Home als Personen-Dashboard**: eine Karte je Person (Typ, letzter Check, Trend-Pfeil), ganz oben „Heute: dein Check-in“, ersetzt den leeren Startscreen. *P1 · 3–5 PT, zusammen mit C2*
- [ ] **E3 Typografie und Erscheinungsbild** *(P2 · 3–4 PT)*:
  - [ ] Redaktionelle Serifenschrift für Einsichten und Überschriften, Plus Jakarta nur für die Bedienoberfläche
  - [ ] ⚡ Schriften in die App packen (`google_fonts` lädt sie zur Laufzeit von Google)
  - [ ] Hintergrund-Glows sichtbar machen (die Vignette in `app_background_painter.dart` verschluckt sie fast komplett)
  - [ ] Weniger Karte-in-Karte
  - [x] ⚡ Ungenutztes `background.png` entfernen
- [ ] **E4 Onboarding auf einen Screen kürzen**: emotionale Frage + Name, „Weiter“ im sichtbaren Bereich. Die drei Feature-Karten entfallen. *P2 · 1 PT*

---

## F. Bewusst später
- [ ] iOS-Version: erst wenn der Ablauf auf Android nachweislich funktioniert. Auf iOS braucht es eine eigene, verlässliche Prüfung der Käufe.
- [ ] Weitere Beziehungstypen: nein, solange die bestehenden fünf nicht sauber sind.

---

## Messgrößen

| Messgröße | Heute | Nach Update A | Nach Update B |
|---|---|---|---|
| Größtes Muster je Typ | bis 93 % (Dating 100 %) | ≤ 45 % (nach 1a noch bis 63 %) | ≤ 33 % |
| Muster je Typ | 2–4 (Dating 1) | ≥ 4 | ≥ 5 |
| Texte, die das Gegenteil der Antwort behaupten | Schwarm 56 %, Kennenlernen 59 %, Situationship 56 %, Ex 12 %, Beziehung 15 % | 0 % (schon nach 1a) | 0 % |
| Verschiedene Premium-Reports (ohne Namen gezählt) | 147 | ≈ 250 | ≥ 1.000 |
| Report greift eigene Antworten auf | nein | Namen ja | ≥ 3 Antworten |
| Wiederkehr nach 1 / 7 Tagen, Teaser→Kauf | nicht gemessen | gemessen | Zielwerte festlegen |
