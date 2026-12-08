# Musterkarten und Abschnitte (verbindlich für alle Textagenten)

## Wie ein Report entsteht
Die Nutzerin wählt einen Beziehungstyp, beantwortet 5 Fragen mit je 3 Optionen und gibt zwei Namen ein. Daraus bestimmt die App **ein Muster**. Für jedes Muster gibt es pro Abschnitt eine kleine Liste von Varianten. Welche Variante gezeigt wird, hängt von einem Signalwert ab (niedrig → erste Variante, hoch → letzte).

Der Text muss für **jede** Kombination von Antworten stimmen, die zu diesem Muster führt. Darum steht auf jeder Karte, was sicher bekannt ist, was unbekannt ist und was **nie** behauptet werden darf.

## Abschnitte, die pro Muster geschrieben werden (27 Texte pro Muster und Sprache)

| Schlüssel | Anzahl | Wo es erscheint | Inhalt | Reihenfolge der Varianten |
|---|---|---|---|---|
| `teaserHeadline_<muster>` | 3 | Gratis, große Überschrift | ein kurzer Satz, prägnant | ruhig → intensiv |
| `freeInsight_<muster>` | 2 | Gratis, Karte „Erste Beobachtung“ | 1–2 Sätze: zeigt eine echte Beobachtung, löst aber nichts auf; darf nicht dasselbe sagen wie `coreDynamic` | ruhig → intensiv |
| `teaserTension_<muster>` | 2 | Gratis | 1–2 Sätze: wo die Spannung liegt | ruhig → intensiv |
| `teaserPotential_<muster>` | 2 | Gratis | 1–2 Sätze: was es tragen oder weiterbringen könnte | wenig Zug nach vorn → viel Zug nach vorn |
| `teaserLockedHook_<muster>` | 2 | Gratis, Neugier auf Premium | ein Satz, eine Frage oder ein Halbsatz, der auf den bezahlten Teil neugierig macht, ohne Clickbait | ruhig → intensiv |
| `coreDynamic_<muster>` | 2 | Premium „Kerndynamik“ | 2–3 Sätze: der Mechanismus der Situation | ruhig → intensiv |
| `attraction_<muster>` | 2 | Premium „Was euch zusammenzieht“ | 2–3 Sätze: was verbindet oder anzieht | schwache Anziehung → starke |
| `friction_<muster>` | 2 | Premium „Was Reibung erzeugt“ | 2–3 Sätze: woran es reibt | wenig Reibung → viel |
| `imbalance_<muster>` | 2 | Premium „Verdeckte Schieflage“ | 2–4 Sätze: wer was trägt, ohne Schuldzuweisung | wenig Schieflage → viel |
| `timing_<muster>` | 2 | Premium „Timing und Ausblick“ | 2–3 Sätze: wohin es läuft, wenn nichts passiert, und was das Timing bedeutet | wenig Zug nach vorn → viel |
| `contradiction_<muster>` | 2 | Premium, erster Teil von „Orientierung“ | 1–2 kurze Sätze: ein innerer Widerspruch, den die Nutzerin vielleicht nicht sieht | wenig Schieflage → viel |
| `guidance_<muster>` | 2 | Premium, direkt nach `contradiction` | 3–4 Sätze: Denkfehler oder blinder Fleck, dann eine klare, umsetzbare Richtung (kein Ratschlag-Brei, eine konkrete Sache) | ruhig → intensiv |
| `summary_<muster>` | 2 | Premium „Kernaussage“ | 1–2 Sätze: das Fazit | wenig Zug nach vorn → viel |

Premium-Texte dürfen tiefer gehen als die Gratis-Texte, aber nichts behaupten, was die Antworten nicht hergeben.

---

## SCHWARM (Crush)
Fragen: (1) Wie viel echten Kontakt habt ihr? kaum/keinen · hin und wieder · regelmäßig. (2) Wie reagiert die Person, wenn ihr euch seht? nichts fällt auf · freundlich, aber nicht besonders · anders als mit anderen. (3) Hat sie dir etwas Echtes gegeben, woran du dich festhalten kannst? nicht wirklich · vielleicht, aber ich trau dem nicht · ja, eindeutig. (4) Was hält es davon ab, real zu werden? wir kennen uns kaum · ich weiß nicht, wo ich stehe · ich halte mich selbst zurück. (5) Wohin geht es? nirgendwohin · kann ich nicht einschätzen · bewegt sich langsam.

Bei Schwarm gibt es **keine Beziehung, keine Trennung, keine gemeinsame Geschichte**. Wer den Kontakt startet, ist unbekannt.

### `crush_from_afar` (★ neu, ca. 30 %)
- Greift wenn: keine auffällige Reaktion **oder** nichts Echtes zum Festhalten, **und** dazu kaum Kontakt **oder** „wir kennen uns kaum“.
- Sicher: Es gibt wenig echten Austausch. Das Gefühl stützt sich vor allem auf Beobachtung und Vorstellung. Ein klares Signal fehlt.
- Unbekannt: ob die andere Person Interesse hat (sie zeigt es nur nicht erkennbar).
- Nie behaupten: Ablehnung, Desinteresse als Tatsache, Trennung, „ihr seid euch nah“, Kontaktmuster („sie meldet sich nicht“).
- Kern: Das Gefühl ist echt, das Wissen über {name} noch dünn. Man verliebt sich zum Teil in ein Bild, das man selbst ergänzt. Das ist menschlich und kein Fehler. Nur echter Kontakt verwandelt das Bild in eine Person. Ohne Beschämung.
- Ton: sanft, ehrlich, ermutigend.

### `crush_no_echo` (★ neu, ca. 22 %)
- Greift wenn: keine auffällige Reaktion **oder** nichts Echtes zum Festhalten, **aber** es gibt hin und wieder oder regelmäßig Kontakt, und ihr kennt euch nicht nur kaum.
- Sicher: Ihr habt Kontakt, aber auf der romantischen Ebene kommt (noch) kein erkennbares Echo. Die Bremse kann „ich weiß nicht, wo ich stehe“ oder „ich halte mich zurück“ sein.
- Nie behaupten: dass {name} kein Interesse hat (es ist nur nicht erkennbar), Ablehnung, Trennung, dass {name} ausweicht.
- Kern: Dein Gefühl ist echt, die Resonanz fehlt bisher. Freundlich heißt nicht interessiert, nicht reagieren heißt nicht abgelehnt. Mehr Beobachten und Beweise sammeln bringt keine Klarheit; ein kleiner, druckfreier Schritt schon.
- Ton: ehrlich, warm, nüchtern.

### `crush_open_signals` (★ neu, ca. 15 %)
- Greift wenn: eindeutig etwas Echtes zum Festhalten, Reaktion freundlich oder „anders als mit anderen“, die Bremse ist „wir kennen uns kaum“ oder „ich weiß nicht, wo ich stehe“.
- Sicher: Die Nutzerin hat klare positive Signale wahrgenommen. Es ist noch nichts ausgesprochen oder passiert.
- Nie behaupten: „ihr seid euch nah“ (Kontakt kann gering sein), dass {name} sich drückt oder ausweicht, Gewissheit über die Gefühle von {name}.
- Kern: Die Signale sind da. Was fehlt, ist ein Schritt, der aus Signalen etwas Gesagtes oder Gemeinsames macht. Positive Signale sind eine Einladung, keine Garantie. Das Risiko ist, auf 100 % Sicherheit zu warten.
- Ton: positiv, geerdet.

### `crush_self_block` (★ neu, ca. 11 %)
- Greift wenn: eindeutig etwas Echtes zum Festhalten **und** „ich halte mich selbst zurück“.
- Sicher: Klare positive Signale wahrgenommen; die Nutzerin bremst sich selbst.
- Nie behaupten: dass {name} ausweicht, sich zurückhält oder Interesse sicher hat.
- Kern: Die Bremse liegt bei dir. Zurückhalten schützt vor einem Nein, kostet aber Zeit und Möglichkeit. Was genau hält dich zurück? Ein kleiner Schritt verrät mehr als weiteres Abwägen.
- Ton: ermutigend, ehrlich, nicht drängend.

---

## KENNENLERNEN (Talking stage; dieselben Texte gelten auch für **Dating**)
Fragen: (1) Wer hält das am Laufen? meistens ich · ungefähr gleich · meistens die andere Person. (2) Wie echt fühlt sich das Interesse an? eher zurückgehalten · kann ich nicht lesen · fühlt sich echt an. (3) Wie verlässlich ist der Kontakt? bricht immer wieder ab · kommt in Wellen · stabil. (4) Warum fühlt es sich unklar an? wir kennen uns zu wenig · einer hält Abstand · ich weiß nicht, ob es gegenseitig ist. (5) Wohin geht es? stagniert · kann ich nicht einschätzen · geht vorwärts.

Texte müssen sowohl für Schreiben/Kennenlernen als auch für erste Dates passen. Keine Wörter wie „Beziehung“, „Trennung“, „Ex“.

### `stalled_momentum` (★ neu, ca. 26 %)
- Greift wenn: Richtung „stagniert“ (und nicht der Fall „meistens ich + Interesse nicht echt“).
- Sicher: Die Nutzerin erlebt Stillstand. Die Initiative liegt bei beiden etwa gleich, eher bei der anderen Person, oder bei ihr selbst bei echt wirkendem Interesse.
- Nie behaupten: „du trägst es allein“, wer schreibt, dass {name} kein Interesse hat.
- Kern: Der Anfangsschwung ist weg. Stillstand ist eine Information, kein Urteil. Kennenlernen braucht irgendwann einen Ebenenwechsel (treffen, mehr Tiefe, ein klarer nächster Schritt), sonst wird es flach. Mehr vom Gleichen hilft nicht.
- Ton: direkt, nicht dramatisch.

### `slow_but_real` (★ neu, ca. 15 %, **positives Muster**)
- Greift wenn: Interesse fühlt sich echt an, Kontakt kommt in Wellen oder ist stabil, Richtung nicht „stagniert“.
- Sicher: Echt wirkendes Interesse, Kontakt reißt nicht ab, kein Stillstand. Die Initiative kann bei jeder Seite liegen (auch „meistens ich“).
- Nie behaupten: gleich verteilte Initiative, Garantie, dass es schon eine Beziehung ist.
- Kern: Was hier wächst, wirkt echt. Die Aufgabe ist, es wachsen zu lassen, ohne zu drängen oder zu überanalysieren. Woran es sich zeigt: nicht an der Menge Nachrichten, sondern daran, ob es tiefer und verbindlicher wird (Pläne, Begegnungen im echten Leben). Ehrlich bleiben: echt heißt noch nicht entschieden.
- Ton: warm, positiv, geerdet.

---

## SITUATIONSHIP
Fragen: (1) Wie klar habt ihr definiert, was das ist? nie darüber geredet · angedeutet, nie benannt · wir wissen beide, was das ist. (2) Wer drückt sich vor einer Entscheidung? eher die andere Person · wir beide · eher ich. (3) Wer ist emotional mehr drin? ich · ausgeglichen · die andere Person. (4) Warum hältst du daran fest? fühlt sich echt an · Angst, es zu verlieren · hoffe, es klärt sich von selbst. (5) Was macht es gerade? dreht sich im Kreis · schwer greifbar · bewegt sich langsam irgendwohin.

### `own_hesitation` (★ neu, ca. 33 %)
- Greift wenn: „Eher ich“ drücke mich vor einer Entscheidung.
- Sicher: Die Nutzerin sagt selbst, dass sie die Entscheidung mehr vermeidet.
- Unbekannt: wer emotional mehr drin ist, warum sie bleibt.
- Nie behaupten: dass {name} ausweicht oder den Vorteil der Offenheit hat, dass die Nutzerin ausgenutzt wird, dass die Nutzerin „die Unsicherheit trägt“ wegen {name}.
- Kern: Du bist die Person, die es offen hält. Offenheit gibt dir etwas (Freiheit, Schutz, keine Wahl treffen müssen). Welche Frage weichst du eigentlich aus? Erst für dich klären, was du willst, dann mit {name}. Ohne Vorwurf, aber ehrlich: Offenhalten ist auch eine Entscheidung.
- Ton: ehrlich, nicht verurteilend.

### `they_lead` (★ neu, ca. 22 %)
- Greift wenn: die andere Person ist emotional mehr drin (und die Nutzerin weicht nicht selbst am meisten aus).
- Sicher: {name} ist aus Sicht der Nutzerin emotional weiter. Ausweichen: eher {name} oder beide.
- Nie behaupten: dass die Nutzerin mehr investiert, wartet oder benutzt wird.
- Kern: Die andere Seite ist emotional weiter als du. Deine Position ist die bequemere, und damit trägst du einen Teil der Verantwortung für Klarheit. Frag dich, was du fühlst und was nur angenehm ist. Wenn auch {name} einer Entscheidung ausweicht: Nähe ohne Benennung kann aus Angst vor Zurückweisung kommen.
- Ton: ehrlich, fair zu beiden.

### `stay_out_of_fear` (★ neu, ca. 15 %)
- Greift wenn: „Weil ich Angst habe, es zu verlieren“ (und weder „eher ich weiche aus“ noch „die andere Person ist mehr drin“).
- Sicher: Angst vor Verlust hält die Nutzerin. Investition: sie selbst mehr oder ausgeglichen. Ausweichen: eher {name} oder beide.
- Nie behaupten: dass nichts Echtes da ist, dass {name} nichts empfindet.
- Kern: Angst ist der Kleber. Bleiben, um nicht zu verlieren, ist etwas anderes als bleiben, weil es gut ist. Den Verlust gibt es zum Teil schon: in der Unsicherheit. Was würdest du wählen, wenn die Angst nicht mitentscheiden dürfte?
- Ton: sanft, klar.

### `one_sided_investment` (★ neu, ca. 10 %)
- Greift wenn: „Ich“ bin emotional mehr drin, es ist nicht von beiden benannt, Angst ist nicht der Grund zu bleiben, die Nutzerin weicht nicht selbst am meisten aus.
- Sicher: Die Nutzerin investiert mehr, die Situation ist nicht klar definiert, Ausweichen eher {name} oder beide.
- Nie behaupten: dass {name} nichts empfindet.
- Kern: Mehr investieren erzeugt keine Klarheit, es verschiebt nur, wer auf wen wartet. Was du brauchst, ist ein Zeichen gleichwertiger Investition, nicht noch mehr eigene.
- Ton: direkt, fürsorglich.

### `mutual_avoidance` (★ neu, ca. 10 %)
- Greift wenn: „Ehrlich gesagt wir beide“ weichen aus (Investition ausgeglichen, oder die Nutzerin mehr, wenn beide wissen, was es ist; Grund zu bleiben: fühlt sich echt an oder Hoffnung).
- Sicher: Beide vermeiden eine Entscheidung.
- Nie behaupten: dass nur {name} ausweicht, dass eine Seite die Schuld trägt.
- Kern: Ihr schützt euch beide mit Offenheit. Es ist eine stille Vereinbarung, nicht zu entscheiden. Irgendwer muss zuerst etwas sagen. Die Unklarheit gehört euch beiden, aber damit auch die Möglichkeit, sie zu ändern.
- Ton: ruhig, ermutigend.

---

## EX / TRENNUNG
Fragen: (1) Wer hat Schluss gemacht? ich · gegenseitig · die andere Person. (2) Wie viel Kontakt habt ihr noch? gar keinen · ab und zu · regelmäßig. (3) Was fühlt sich unfertig an? nicht viel · die Gefühle sind noch da · es gibt noch einen echten Konflikt. (4) Wo stehst du emotional? ich komme weiter · hin und her · ich will es zurück. (5) Was macht das gerade mit dir? es wird klarer · es ist noch ungelöst · es zieht mich immer wieder rein.

### `letting_go` (★ neu, ca. 22 %)
- Greift wenn: „Ich komme weiter“ und es zieht die Nutzerin **nicht** immer wieder rein (Richtung „wird klarer“ oder „noch ungelöst“).
- Sicher: Die Nutzerin bewegt sich weiter.
- Unbekannt: wer Schluss gemacht hat, wie viel Kontakt besteht (kann „gar keiner“ sein), ob noch Gefühle oder ein Konflikt da sind.
- Nie behaupten: „innen läuft es weiter“, dass sie zurück will, dass sie schon völlig durch ist, dass Kontakt besteht.
- Kern: Weitergehen ist ein Prozess mit Rückschritten. Was übrig ist, muss nicht gelöst, sondern eingeordnet werden. Gefühle, die noch da sind, sind kein Rückweg-Signal. Den eigenen Fortschritt ernst nehmen und schützen.
- Ton: bestärkend, ehrlich.

---

## BEZIEHUNG
Fragen: (1) Was hat sich zuletzt am meisten verändert? fühlt sich noch stabil an · wir haben uns auseinandergelebt · die Spannung ist jetzt real. (2) Was passiert, wenn etwas nicht stimmt? wir reden darüber · wir gehen dem aus dem Weg · es eskaliert oder bleibt hängen. (3) Wie nah fühlt ihr euch? nah und verbunden · es schwankt · deutlich distanzierter. (4) Was ist dein eigentlicher Zweifel? wir wollen im Kern noch dasselbe · einer von uns hat sich verändert · das Fundament ist noch da. (5) Wenn sich nichts ändert, wohin geht es? wir arbeiten daran · kann ich nicht sagen · es rutscht langsam weg.

### `one_changed` (★ neu, ca. 20 %)
- Greift wenn: „Ich glaube, einer von uns hat sich verändert“ und es eskaliert nicht.
- Sicher: Die Nutzerin spürt eine Veränderung bei einem von beiden.
- Unbekannt: **wer** sich verändert hat (kann auch die Nutzerin sein).
- Nie behaupten: dass {name} sich verändert hat, dass es vorbei ist, Eskalation.
- Kern: Veränderung ist kein Scheitern. Die Frage ist, ob ihr euch neu kennenlernt oder weiter auf alte Versionen voneinander reagiert. Sprecht darüber, wer ihr jetzt seid und was ihr jetzt braucht.
- Ton: nachdenklich, respektvoll.

### `stable_with_question` (★ neu, ca. 13 %, **positives Muster**)
- Greift wenn: keine Eskalation, kein Auseinanderleben, nicht „deutlich distanzierter“, nicht „rutscht weg“, Zweifel ist nicht „einer hat sich verändert“.
- Sicher: Die Basis trägt; Nähe ist da oder schwankt; ihr redet über Dinge oder weicht manchmal aus.
- Nie behaupten: „ihr seid euch nah und verbunden“ (kann schwanken), dass ihr schweigt oder Konflikte vermeidet, dass es ernste Probleme gibt.
- Kern: Die Basis trägt, und genau deshalb lohnt sich der Blick auf die offene Frage, die dich hierher gebracht hat. Auch gute Beziehungen haben Fragen. Das Risiko ist, Stabilität für selbstverständlich zu nehmen.
- Ton: warm, geerdet.

### `working_through_it` (★ neu, ca. 7 %)
- Greift wenn: „Wir reden darüber“, keine Eskalation, aber ihr habt euch auseinandergelebt oder seid deutlich distanzierter; Richtung „wir arbeiten daran“ oder „kann ich nicht sagen“.
- Sicher: Ihr sprecht Dinge an. Es gibt spürbare Distanz oder Auseinanderleben.
- Nie behaupten: Schweigen, Vermeiden, Eskalation, dass es sicher gut ausgeht.
- Kern: Dass ihr redet, ist eine echte Stärke. Aber über Distanz reden ist nicht dasselbe, wie sie zu verringern. Nähe entsteht durch gemeinsames Erleben im Alltag, nicht nur durch Gespräche.
- Ton: respektvoll, ermutigend-ehrlich.

---

## Bestehende Muster (nur `freeInsight_<muster>` neu schreiben, je 2 Varianten)
Lies für diese Muster die vorhandenen Texte in `assets/templates_de.json` (`coreDynamic_<muster>`, `teaserTension_<muster>` usw.), damit die „Erste Beobachtung“ dazu passt, aber **nicht dasselbe** sagt wie die Kerndynamik.
- `reactive_interest` — Kennenlernen/Dating, „meistens ich“ und Interesse nicht echt.
- `inconsistent_warmth` — Schwarm mit zweideutigen Signalen; Kennenlernen/Dating-Rest (wechselhaft). Muss für beide Typen passen (kein „ihr schreibt“, wenn Schwarm möglich ist).
- `emotional_openness_no_action` — Situationship, „eher die andere Person“ weicht aus.
- `projection_bias` — Ex, das Ende ist innerlich noch nicht abgeschlossen.
- `abandoned` — Ex, die andere Person hat Schluss gemacht.
- `mutual_dissolution` — Ex, ich habe beendet oder es war gegenseitig, und es zieht noch.
- `silent_drift` — Beziehung, Ausweichen oder langsames Wegdriften.
- `high_tension_relationship` — Beziehung, Konflikte eskalieren oder bleiben hängen.
- `generic_misalignment` — Rückfalltyp ohne Fragen; allgemein halten.
