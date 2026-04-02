import 'app_language.dart';
import 'sub_pattern.dart';

typedef LanguagePool = Map<AppLanguage, List<String>>;

class DeterministicTemplateLibrary {
  const DeterministicTemplateLibrary._();

  static const Map<AppLanguage, List<String>> teaserHeadlines = {
    AppLanguage.de: [
      'Da ist Zug - aber der Verlauf ist nicht eindeutig.',
      'Etwas haelt diese Verbindung offen, ohne sie klar zu machen.',
      'Die Situation wirkt nah genug um zu ziehen - und offen genug um unsicher zu bleiben.',
    ],
    AppLanguage.en: [
      'There is pull here, but the direction is not clear.',
      'Something is keeping this open without making it clear.',
      'This feels close enough to pull and open enough to stay uncertain.',
    ],
  };

  static const Map<AppLanguage, List<String>> crushTeaserHeadlines = {
    AppLanguage.de: [
      'Da ist Interesse - aber es laeuft nach einem Rhythmus den du nicht kontrollierst.',
    ],
    AppLanguage.en: [
      'There is interest - but it runs on a rhythm you are not setting.',
    ],
  };

  static const Map<AppLanguage, List<String>> breakupTeaserHeadlines = {
    AppLanguage.de: [
      'Nach aussen ist es vorbei. In dir noch nicht.',
    ],
    AppLanguage.en: [
      'Outwardly it is over. Inside you it is not.',
    ],
  };

  static const Map<SubPattern, LanguagePool> teaserTensionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Diese Verbindung existiert noch fast nur in dir. Was von der anderen Person zurueckkommt ist zu wenig, um daraus etwas zu lesen. Solange das so bleibt, bleibst du im Warten statt in etwas Echtem.',
        'Mal kommt etwas auf dich zu, dann wieder gar nichts. Genau dieses Auftauchen und Verschwinden gibt dir keinen Boden, auf dem du erkennen kannst, woran du bist.',
      ],
      AppLanguage.en: [
        'This mostly exists inside you right now. What comes back from the other person is too little to read clearly. As long as that stays true, you remain stuck in waiting instead of being in something real.',
        'At times something comes toward you, then nothing again. That exact pattern of appearing and disappearing gives you no ground to understand where you stand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du haeltst den Kontakt eher am Laufen als die andere Person. Was von dort kommt ist meist Antwort, nicht eigener Schritt. Solange das so bleibt, fuehlt sich jeder Fortschritt groesser an als er ist.',
        'Ihr schreibt miteinander, aber nicht aus demselben Antrieb. Eine Seite stoesst an, die andere macht mit. Genau dadurch bleibt offen, ob hier wirklich etwas von selbst tragen wuerde.',
      ],
      AppLanguage.en: [
        'You are keeping this in motion more than the other person is. What comes from them is mostly response, not initiative. As long as that stays true, every small step feels bigger than it actually is.',
        'You are in contact, but not from the same impulse. One side starts it, the other joins in. That is exactly why it stays unclear whether this would carry on its own.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Zwischen euch ist Naehe da, aber niemand sagt klar, was sie bedeuten soll. Genau dadurch kann es sich echt anfuehlen, ohne irgendwohin zu fuehren. Du bleibst in etwas drin, das nie ganz bei dir ankommt.',
        'Ihr seid euch nah, aber an dem Punkt an dem man etwas benennen muesste, weicht die andere Person aus. So bleibt alles offen genug, um Hoffnung zu halten, und offen genug, um nichts entscheiden zu muessen.',
      ],
      AppLanguage.en: [
        'There is closeness between you, but nobody says clearly what it is supposed to mean. That is exactly how it can feel real without actually going anywhere. You stay inside something that never fully arrives for you.',
        'You are close, but at the point where it would have to be named, the other person pulls away. That keeps it open enough to sustain hope and open enough to avoid any real decision.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Nach aussen ist es vorbei, aber in dir nicht. Du gehst noch durch was gesagt wurde, was haette anders laufen koennen und an welchem Punkt es gekippt ist. Genau deshalb zieht es weiter, obwohl zwischen euch nichts Neues mehr passiert.',
        'Die Trennung ist passiert, aber dein Kopf ist noch nicht an derselben Stelle. Was in dir weiterlaeuft ist staerker als das, was zwischen euch noch real existiert.',
      ],
      AppLanguage.en: [
        'Outwardly it is over, but inside you it is not. You are still going over what was said, what could have gone differently, and the point where it broke. That is why it still pulls even though nothing new is happening between you.',
        'The breakup happened, but your mind is not in the same place yet. What keeps running inside you is stronger than what still exists between you in reality.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Ihr verliert euch nicht laut, sondern leise. Schwierige Themen werden eher umgangen als geklaert, und genau dadurch waechst Abstand ohne einen offenen Bruch. Wenn das so bleibt, wird das Schweigen wichtiger als die Naehe.',
        'Nach aussen wirkt es ruhig, aber innen bleibt zu viel liegen. Was nicht besprochen wird, verschwindet nicht. Es setzt sich zwischen euch fest.',
      ],
      AppLanguage.en: [
        'You are not losing each other loudly, but quietly. Difficult things are being worked around instead of resolved, and that is exactly how distance grows without an open break. If that continues, silence starts carrying more weight than closeness.',
        'From the outside it can look calm, but too much is left sitting underneath. What is not discussed does not disappear. It settles in between you.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Eine Seite richtet sich bereits staerker nach dem aus was hier passiert als die andere. Genau dadurch fuehlt sich dieselbe Sache fuer euch nicht gleich an. Wenn das so bleibt, waechst auf einer Seite Bindung und auf der anderen nur Spielraum.',
        'Ihr seid nicht an derselben Stelle, auch wenn es von aussen noch offen wirkt. Eine Person wartet schon auf mehr, waehrend die andere noch nicht dieselbe Konsequenz daraus zieht.',
      ],
      AppLanguage.en: [
        'One side is already organizing itself around this more than the other. That is exactly why the same thing does not feel equal to both of you. If that continues, attachment grows on one side while freedom stays on the other.',
        'You are not in the same place, even if it still looks open from the outside. One person is already waiting for more while the other is not drawing the same consequence from it.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> teaserPotentialTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Wenn hier ueberhaupt etwas entsteht, dann nicht durch weiteres Nachdenken, sondern durch mehr echte Beruehrung mit der Realitaet. Mehr Kontakt wuerde mehr zeigen als jede weitere Deutung.',
        'Das Potenzial liegt hier nicht in einem grossen Zeichen, sondern darin, ob aus Distanz erst Wiederholung werden kann. Mehr Oberflaeche wuerde schneller zeigen, woran du bist.',
      ],
      AppLanguage.en: [
        'If anything develops here, it will not come from more overthinking but from more contact with reality. More contact would reveal more than any further interpretation.',
        'The potential here is not in one big sign but in whether distance first turns into repetition. More surface would show faster where you actually stand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Weiter geht es hier nur, wenn nicht weiter nur du anschiebst. Entscheidend ist nicht was geantwortet wird, sondern ob von der anderen Seite eigener Zug entsteht.',
        'Was hier Potenzial hat, zeigt sich nicht in einzelnen Antworten, sondern daran, ob die andere Person selbst beginnt. Erst dann veraendert sich wirklich etwas.',
      ],
      AppLanguage.en: [
        'This only moves if you stop being the only one pushing it forward. What matters is not what gets answered but whether pull starts coming from the other side on its own.',
        'Whatever potential exists here does not show in isolated replies but in whether the other person starts things themselves. That is when something actually changes.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Das Potenzial ist da, aber es wartet auf einen Moment der Benennung. Sobald einer von euch ausspricht, was laengst im Raum steht, veraendert sich die Lage sofort.',
        'Was hier moeglich ist bleibt gebunden, solange Naehe nicht in Absicht uebersetzt wird. Erst wenn jemand benennt, was das sein soll, wird daraus mehr oder weniger.',
      ],
      AppLanguage.en: [
        'The potential is there, but it is waiting for a moment of naming. The moment one of you says what has already been hanging in the air, the situation shifts immediately.',
        'What is possible here stays trapped as long as closeness is not translated into intention. Only once someone names what this is does it become more or less than it is now.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Das Potenzial liegt hier nicht in einer Rueckkehr, sondern darin, ob du den offenen Teil sauberer von der Person trennen kannst. Entlastung kommt eher aus Verarbeitung als aus Wiederannaeherung.',
        'Was hier weiterfuehrt ist nicht mehr Rueckblick, sondern ein klarerer innerer Schnitt. Solange der ausbleibt, bleibt auch das Ende groesser als es heute noch ist.',
      ],
      AppLanguage.en: [
        'The potential here is not in getting them back but in separating the open part more cleanly from the person. Relief is more likely to come from processing than from return.',
        'What moves this forward is not more replaying but a clearer internal cut. As long as that is missing, the ending stays bigger than it actually is today.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Etwas aendert sich hier nur, wenn Schweigen nicht weiter als Schonung gelesen wird. Mehr Alltag wird das nicht drehen; es braucht ein klares Aussprechen.',
        'Das Potenzial liegt noch da, aber nur wenn einer von euch benennt, was sich bereits veraendert hat. Ohne diesen Schritt traegt Gewohnheit mehr als echte Naehe.',
      ],
      AppLanguage.en: [
        'Something only changes here if silence stops being read as protection. More daily routine will not turn this around; it takes naming what is already there.',
        'The potential is still there, but only if one of you says what has already changed. Without that step, habit carries more than closeness does.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Wenn hier etwas tragfaehig werden soll, reicht Offenheit nicht. Es braucht einen Moment, in dem Verhalten und Erwartung endlich zusammenfallen.',
        'Das Potenzial liegt nicht in weiterem Schweben, sondern darin, dass eine Seite zeigt, ob sie wirklich mitgeht. Erst dann wird aus Hoffnung etwas Belastbares.',
      ],
      AppLanguage.en: [
        'If this is going to become something solid, openness is not enough. It needs a moment where behavior and expectation finally line up.',
        'The potential here is not in staying suspended longer but in one side showing whether they are truly stepping forward too. That is when hope turns into something sturdier.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> teaserLockedHookTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Ob diese Signale wirklich auf dich gerichtet sind - oder nur offen genug wirken um Hoffnung zu halten.',
        'Was an diesem Verhalten wirklich Gegenseitigkeit ist - und was nur Spielraum bleibt.',
      ],
      AppLanguage.en: [
        'Whether these signals are really directed at you or only open enough to keep hope alive.',
        'What in this behavior is mutuality and what is only leftover openness.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Ob Antworten hier schon das Maximum sind - oder ob echte Initiative noch fehlen wuerde.',
        'Was passiert, wenn diese Verbindung nicht weiter von einer Seite getragen wird.',
      ],
      AppLanguage.en: [
        'Whether replies are already the maximum here or whether real initiative is still missing.',
        'What happens if this connection stops being carried by one side.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Was die Nicht-Benennung hier schuetzt - und fuer wen sie gerade funktioniert.',
        'Ob diese Offenheit noch Potenzial ist oder bereits die Form dieser Verbindung.',
      ],
      AppLanguage.en: [
        'What the lack of naming is protecting here and who it is currently working for.',
        'Whether this openness is still potential or already the final shape of the connection.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Ob du an der Person haengst - oder an dem Teil der nie sauber abgeschlossen wurde.',
        'Was hier noch aktiv ist - und ob es wirklich zwischen euch liegt.',
      ],
      AppLanguage.en: [
        'Whether you are attached to the person or to the part that never fully closed.',
        'What is still active here and whether it really still exists between you.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Was ihr beide nicht ansprecht - und was genau dadurch weiter driftet.',
        'Ob diese Ruhe noch Stabilitaet ist - oder nur vermiedene Klaerung.',
      ],
      AppLanguage.en: [
        'What neither of you is saying out loud and what keeps drifting because of it.',
        'Whether this calm is still stability or only avoided clarity.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Was hier wirklich unausgeglichen bleibt - und wer den Preis dafuer traegt.',
        'Ob die Offenheit noch Entwicklung ist oder nur fehlende Entscheidung.',
      ],
      AppLanguage.en: [
        'What here is still uneven and who is paying for it.',
        'Whether the openness is still development or only the absence of decision.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> coreDynamicTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Die andere Person bestimmt durch ihr Verhalten, wann ueberhaupt etwas zwischen euch stattfindet. Du passt dich diesem Wechsel aus Naehe und Rueckzug laengst mit an. Das ist keine gemeinsame Bewegung, sondern ein Takt, den nur eine Seite setzt.',
        'Mal kommt etwas von der anderen Person, dann wieder nichts. Du reagierst darauf und hoffst, dass sich daraus ein Muster ergibt. Genau so entsteht hier keine Gegenseitigkeit, sondern ein Ablauf, an dem du dich ausrichtest.',
      ],
      AppLanguage.en: [
        'The other person is setting the pace of when anything happens between you. You are already adjusting yourself around that alternation between closeness and withdrawal. This is not shared movement; it is a rhythm being set by one side.',
        'Sometimes something comes from the other person, then nothing again. You respond to that and hope it forms a pattern. That is exactly how this turns into something you adjust to instead of something both of you shape together.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du haeltst den Kontakt eher am Laufen als die andere Person. Von dort kommt meist Reaktion, aber selten ein eigener Schritt. Dadurch traegst du die Bewegung, waehrend die andere Seite nur mitgeht, wenn du sie ausloest.',
        'Die andere Person antwortet, wenn du etwas oeffnest, aber sie baut es kaum selbst auf. So entsteht kein gleichmaessiger Einsatz, sondern eine Sache, die von deinem Anschieben lebt.',
      ],
      AppLanguage.en: [
        'You are keeping the contact going more than the other person is. What comes from them is usually response, but rarely a move of their own. That means you are carrying the motion while the other side joins in only when you trigger it.',
        'The other person replies when you open something, but they hardly build it on their own. That is how this becomes something driven by your push rather than by equal effort.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Zwischen euch passiert etwas Reales, aber es laeuft zu Bedingungen, die offen bleiben. Die andere Person nimmt Naehe an, ohne festzulegen, worauf sie hinauslaufen soll. Dadurch traegst du das Warten, waehrend fuer die andere Seite alles beweglich bleibt.',
        'Ihr seid euch nah, aber niemand zieht eine klare Linie darum. Genau das gibt der anderen Person den Vorteil der Offenheit, waehrend du die Unsicherheit mittragen musst.',
      ],
      AppLanguage.en: [
        'Something real is happening between you, but it is running on terms that stay open. The other person accepts closeness without deciding what it is supposed to lead to. That leaves you carrying the waiting while everything stays flexible for them.',
        'You are close, but nobody draws a clear line around it. That is exactly what gives the other person the advantage of openness while you absorb the uncertainty.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Die Trennung ist passiert, aber in dir ist sie noch nicht zu Ende. Du gehst weiter durch, was war, was haette anders laufen koennen und wo es gekippt ist. So bleibt etwas aktiv, auch wenn zwischen euch kaum noch etwas geschieht.',
        'Nach aussen ist es vorbei, aber innen laeuft es weiter. Nicht neuer Kontakt haelt das offen, sondern dass du innerlich noch an einem Ende arbeitest, das fuer dich nie sauber geschlossen wurde.',
      ],
      AppLanguage.en: [
        'The breakup happened, but inside you it has not ended yet. You keep going over what was, what could have gone differently, and where it broke. That is how something stays active even when very little is still happening between you.',
        'Outwardly it is over, but internally it keeps moving. What keeps this open is not new contact but the fact that you are still working on an ending that never closed cleanly for you.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Euer Alltag laeuft weiter, aber ihr steuert die Beziehung nicht mehr gemeinsam. Schwierige Punkte werden eher umgangen als geklaert. So waechst Abstand still, ohne dass jemand offen stoppt.',
        'Ihr funktioniert noch miteinander, aber nicht mehr mit derselben Aufmerksamkeit. Was euch jetzt fuehrt ist nicht gemeinsame Entscheidung, sondern das, was ihr beide liegen lasst.',
      ],
      AppLanguage.en: [
        'Your daily life keeps going, but you are no longer steering the relationship together. Difficult points get worked around more than resolved. That is how distance grows quietly without anyone openly stopping it.',
        'You still function together, but not with the same level of attention. What shapes this now is not shared choice but whatever both of you keep leaving untouched.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Eine Seite traegt hier schon mehr als die andere. Sie wartet mehr, denkt mehr darueber nach und richtet sich staerker danach aus. Genau so entsteht kein gemeinsamer Stand, sondern eine Sache mit ungleich verteiltem Gewicht.',
        'Ihr seid nicht an derselben Stelle, auch wenn es nach aussen noch offen wirkt. Eine Person zieht innerlich schon mehr Konsequenzen, waehrend die andere beweglicher bleibt.',
      ],
      AppLanguage.en: [
        'One side is already carrying more here than the other. They are waiting more, thinking about it more, and organizing themselves around it more. That is how this stops being shared and starts carrying uneven weight.',
        'You are not in the same place, even if it still looks open from the outside. One person is already drawing more inner consequences from it while the other stays freer to move.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> attractionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Was dich haelt ist nicht nur die andere Person. Es sind die Momente, in denen ploetzlich mehr wirkt als sonst. Gerade weil diese Momente selten genug sind, fuehlen sie sich besonders an - und haeufig genug, um Hoffnung nicht sterben zu lassen.',
        'Du haengst nicht an einem klaren Verlauf, sondern an den Ausnahmen darin. Weil es zwischendurch persoenlicher wirkt, kannst du dir weiter vorstellen, dass da doch mehr ist.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person. It is those moments when something suddenly feels more personal than usual. Because those moments are rare enough to feel special and frequent enough to keep hope alive.',
        'You are not attached to a clear progression but to the exceptions inside it. Because it feels more personal at times, you can keep imagining that there is more there after all.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Was dich haelt ist nicht nur die andere Person, sondern auch das, was fruehere Naehe in dir ausgeloest hat. Du misst den jetzigen Stand immer wieder an Momenten, die einmal mehr versprochen haben. Genau dieser Kontrast haelt dich laenger drin, als die Gegenwart es alleine koennte.',
        'Du bist nicht nur an die Person gebunden, sondern auch an das Gefuehl, dass es schon weiter war. Eigene Investition macht es schwerer loszulassen, selbst wenn von der anderen Seite nichts Gleichwertiges nachkommt.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person but also what earlier closeness set off in you. You keep measuring the present against moments that once seemed to promise more. That contrast keeps you in it longer than the present could on its own.',
        'You are attached not only to the person but also to the feeling that this had already moved further. Your own investment makes it harder to step back even when nothing equal is coming from the other side.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Was dich haelt ist nicht nur die andere Person. Es ist die Moeglichkeit. Solange niemand benennt, was das hier ist, kann es noch werden, was du dir vorstellst. Genau diese Offenheit ist der eigentliche Haken.',
        'Du bleibst nicht nur wegen der Naehe, sondern weil aus ihr noch etwas anderes werden koennte. Solange das offen bleibt, ist Hoffnung staerker als das, was tatsaechlich feststeht.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person. It is the possibility. As long as nobody names what this is, it can still become what you imagine. That openness is the real hook.',
        'You are not staying only because of the closeness, but because it could still turn into something else. As long as that remains open, hope is stronger than what has actually been established.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Was dich haelt ist nicht nur die Person. Es ist das, was nie sauber zu Ende gegangen ist. Gerade weil das Ende nicht innerlich abgeschlossen wurde, bleibt es aktiver als vieles von dem, was zwischen euch heute noch real ist.',
        'Du haengst nicht nur an dem Menschen, sondern auch an der Stelle, an der es offen geblieben ist. Dieses unfertige Ende zieht staerker nach als die gegenwaertige Realitaet.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the person. It is what never came to a clean end. Because the ending was never internally closed, it stays more active than much of what is still real between you today.',
        'You are attached not only to the person but also to the point where it stayed open. That unfinished ending pulls harder than the present reality does.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Was euch noch haelt ist nicht nur Naehe, sondern auch Geschichte. Vieles fuehlt sich vertraut an, weil ihr lange ineinander gelebt habt. Genau das kann etwas weitertragen, auch wenn die aktive Wahl fuereinander leiser geworden ist.',
        'Ihr bleibt nicht nur wegen dem, was heute zwischen euch ist, sondern auch wegen dem, was ihr schon aufgebaut habt. Vertrautheit kann etwas laenger zusammenhalten als echte Bewegung.',
      ],
      AppLanguage.en: [
        'What is still holding you together is not only closeness but also history. A lot feels familiar because you have lived into each other for a long time. That can keep something going even when the active choice for each other has become quieter.',
        'You are not staying only because of what is between you now but also because of what you have already built. Familiarity can hold something together longer than real movement can.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Was dich haelt ist nicht nur die andere Person, sondern auch das, was du noch daraus machen koenntest. Solange nichts sauber feststeht, bleibt Raum fuer die guenstigere Version. Genau dieser Raum bindet staerker als die Fakten.',
        'Du haengst nicht nur an dem, was hier ist, sondern an dem, was es noch werden koennte. Unentschiedene Sachen wirken emotional oft groesser, weil sie nicht gegen die Realitaet verlieren muessen.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person but also what you could still make of this. As long as nothing is clearly fixed, there is room for the more hopeful version. That space holds more strongly than the facts do.',
        'You are attached not only to what this is but also to what it could still become. Undecided situations often feel emotionally bigger because they do not yet have to lose against reality.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> frictionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Immer dann, wenn du glaubst etwas greifen zu koennen, verschwindet es wieder. Die andere Person gibt kurz etwas frei und zieht sich dann zurueck. Genau dieses Muster haelt dich im Deuten statt im Wissen.',
        'Es kommt etwas von der anderen Person, du reagierst darauf, dann bricht es wieder ab. Das ist nicht nur unklar, sondern ein Ablauf, der dich jedes Mal neu lesen laesst statt endlich zu verstehen.',
      ],
      AppLanguage.en: [
        'Each time you think you can finally grasp something, it disappears again. The other person opens something briefly and then pulls back. That is exactly what keeps you in interpretation instead of knowledge.',
        'Something comes from the other person, you respond to it, and then it drops again. That is not just unclear; it is a pattern that keeps making you read again instead of finally understand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Jedes Mal wenn du mehr gibst, muss von der anderen Seite nicht automatisch mehr kommen. Stattdessen bleibt es oft bei Antwort auf deinen Einsatz. Genau so veraendert sich wenig, obwohl viel in Bewegung wirkt.',
        'Du machst einen Schritt, die andere Person reagiert darauf, aber sie baut kaum selbst weiter. Das klingt nach Beteiligung, laesst den eigentlichen Einsatz aber weiter bei dir.',
      ],
      AppLanguage.en: [
        'Each time you give more, the other side does not automatically give more too. Instead, it often stays at a response to your effort. That is how little changes even while a lot seems to be moving.',
        'You take a step, the other person reacts to it, but they hardly build further on their own. That can sound like involvement while leaving the real effort with you.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Jedes Mal wenn Klarheit moeglich waere, wird sie verschoben. Das ist kein Zufall. Nicht-Benennung hat eine Funktion - sie haelt die Situation offen fuer denjenigen der weniger festlegen will.',
        'An dem Punkt, an dem man sagen muesste was das hier ist, weicht die andere Person aus oder verlangsamt alles wieder. So bleibt fuer sie alles offen, waehrend du in derselben Unklarheit weiterhaust.',
      ],
      AppLanguage.en: [
        'Every time clarity becomes possible, it gets postponed. That is not random. Not naming it has a function: it keeps the situation open for the person who wants less commitment.',
        'At the point where this would have to be named, the other person either backs away or slows everything down again. That keeps things open for them while leaving you in the same uncertainty.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Du pruefst innerlich ob ein anderes Verhalten damals etwas geaendert haette. Diese Frage haelt das Ende offen - weil sie impliziert dass es noch nicht endgueltig ist. Aber die Antwort darauf aendert das Ergebnis nicht mehr.',
        'Du pruefst innerlich ob ein anderes Verhalten damals etwas geaendert haette. Diese Frage haelt das Ende offen - weil sie impliziert dass es noch nicht endgueltig ist. Aber die Antwort darauf aendert das Ergebnis nicht mehr.',
      ],
      AppLanguage.en: [
        'You keep internally testing whether different behavior back then would have changed things. That question keeps the ending open because it implies it is not final yet. But the answer no longer changes the outcome.',
        'You keep internally testing whether different behavior back then would have changed things. That question keeps the ending open because it implies it is not final yet. But the answer no longer changes the outcome.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Schwierige Punkte werden nicht wirklich geloest, sondern stehen gelassen. Das haelt den Frieden kurzfristig, baut aber laenger Distanz auf. Genau deshalb fuehlt es sich ruhig an und gleichzeitig leerer.',
        'Wenn etwas nicht passt, wird eher ausgewichen als durchgegangen. So bleibt nach jedem Thema ein Rest zwischen euch stehen, der mit der Zeit normaler wirkt als er sein sollte.',
      ],
      AppLanguage.en: [
        'Difficult points are not really resolved; they are left sitting there. That protects the peace in the short term but builds distance over time. That is why it can feel calm and emptier at the same time.',
        'When something is off, it gets avoided more than worked through. That leaves a residue after each issue, and over time that residue starts to feel more normal than it should.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Ihr zieht nicht dieselbe Konsequenz aus dem, was hier passiert. Eine Seite liest schon mehr hinein, waehrend die andere beweglicher bleibt. Genau dadurch entsteht Reibung, auch ohne offenen Konflikt.',
        'Es wirkt offen, aber ihr benutzt diese Offenheit nicht gleich. Fuer eine Person bedeutet sie Hoffnung, fuer die andere nur Aufschub. Daraus entsteht das eigentliche Problem.',
      ],
      AppLanguage.en: [
        'You are not drawing the same consequence from what is happening here. One side is already reading more into it while the other remains freer to move. That is exactly how friction appears even without open conflict.',
        'It looks open, but you are not using that openness in the same way. For one person it means hope; for the other it means delay. That is where the real problem starts.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> imbalanceTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Die emotionale Kostenlast liegt eher bei der Seite die beobachtet, interpretiert und wartet.',
        'Mehr Aufmerksamkeit scheint hier auf einer Seite zu liegen als auf der anderen.',
      ],
      AppLanguage.en: [
        'The emotional cost seems to sit more with the side that watches, interprets, and waits.',
        'More attention appears to be concentrated on one side than the other.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Mehr emotionale Arbeit liegt bei der Seite die anstoesst und offen haelt.',
        'Die Schieflage entsteht dort wo Initiative und Geduld nicht gleich verteilt sind.',
      ],
      AppLanguage.en: [
        'More emotional work is sitting with the side that initiates and keeps things open.',
        'The imbalance appears where initiative and patience are not distributed evenly.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Die hoeheren Kosten traegt eher die Seite die Unsicherheit aushalten muss.',
        'Mehr Risiko liegt bei der Seite die bei Benennung mehr verlieren wuerde.',
      ],
      AppLanguage.en: [
        'The higher cost is being carried by the side that has to absorb the uncertainty.',
        'More risk sits with the side that would lose more if this were named directly.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Die Restbindung scheint staerker auf deiner Seite zu liegen.',
        'Mehr Verarbeitung und mehr offener Schmerz liegen eher auf einer Seite als auf beiden.',
      ],
      AppLanguage.en: [
        'The residual attachment appears stronger on your side.',
        'More processing and more open pain seem to be concentrated on one side rather than both.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Mehr Beziehungsarbeit scheint gerade auf einer Seite zu liegen als auf der anderen.',
        'Die Last verschiebt sich dorthin wo Probleme noch bemerkt, aber nicht gemeinsam getragen werden.',
      ],
      AppLanguage.en: [
        'More relationship work appears to be sitting on one side than the other.',
        'The load shifts toward the side that still notices the problems without carrying them jointly.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Mehr Unsicherheit scheint eine Seite bereits staerker zu beschaeftigen.',
        'Die Kosten sind nicht gleich verteilt, auch wenn das nach aussen noch ruhig wirkt.',
      ],
      AppLanguage.en: [
        'More uncertainty already seems to be occupying one side more strongly.',
        'The costs are not evenly distributed even if it still looks calm from the outside.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> timingTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Wenn das Verhalten so ungleichmaessig bleibt, bleibt auch dein Stand in einigen Wochen noch offen.',
        'Ohne einen klaren Moment von Eindeutigkeit laeuft diese Situation eher weiter als dass sie sich selbst klaert.',
      ],
      AppLanguage.en: [
        'If the behavior stays this uneven, your position will still be open in a few weeks.',
        'Without a clear moment of definition this situation is more likely to continue than to resolve itself.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Wenn Initiative weiter ungleich verteilt bleibt, wird irgendwann sichtbar dass dieses Niveau bereits das aktuelle Maximum ist.',
        'Ohne einen Rhythmuswechsel kann diese Sache offen bleiben oder leise auslaufen, aber sie wird nicht klarer.',
      ],
      AppLanguage.en: [
        'If initiative keeps staying unevenly distributed, it eventually becomes visible that this level is already the current maximum.',
        'Without a change in rhythm this can stay open or fade quietly, but it does not become clearer.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Wenn Benennung weiter ausbleibt, bleibt diese Verbindung genau in dem Zwischenzustand in dem sie jetzt schon lebt.',
        'Diese Verbindung kann lange weiterlaufen, aber ohne Benennung klaert sie sich nicht von selbst.',
      ],
      AppLanguage.en: [
        'If naming keeps being avoided, this connection stays in the same in-between state it is already living in.',
        'This connection can continue for a long time, but without naming it does not clarify itself.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Ohne aktive Verarbeitung bleibt die Bindung innerlich aktiv, auch wenn nach aussen nichts mehr passiert.',
        'Die Intensitaet kann nachlassen, aber ohne Verarbeitung dauert der Rest laenger als noetig.',
      ],
      AppLanguage.en: [
        'Without active processing the bond stays internally active even if nothing is happening externally anymore.',
        'The intensity can ease, but without processing the remainder lasts longer than it has to.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Wenn Schweigen weiter Konflikte ersetzt, driftet die Beziehung nicht durch Streit sondern durch unterlassene Entscheidung.',
        'Die Beziehung kann so weiterlaufen, aber ohne mehr Klarheit wird sie eher stabil bleiben als lebendig werden.',
      ],
      AppLanguage.en: [
        'If silence keeps replacing conflict, the relationship drifts not through fighting but through avoided decisions.',
        'The relationship can continue like this, but without more clarity it is more likely to stay stable than to become alive.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Wenn Verhalten und Richtung weiter auseinanderlaufen, bleibt diese Situation offen ohne wirklich voranzugehen.',
        'Ohne sichtbare Veraenderung in Initiative oder Klarheit bleibt hier eher Schwebezustand als Entwicklung.',
      ],
      AppLanguage.en: [
        'If behavior and direction keep drifting apart, this situation stays open without truly moving forward.',
        'Without a visible change in initiative or clarity this is more likely to remain suspended than to develop.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> contradictionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Es wirkt offen. Aber offen ist nicht dasselbe wie getragen.',
        'Es fuehlt sich persoenlich an. Aber persoenlich ist nicht automatisch verbindlich.',
      ],
      AppLanguage.en: [
        'It looks open, but open is not the same as supported.',
        'It feels personal, but personal is not automatically committed.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Kontakt ist da. Aber Kontakt ist nicht dasselbe wie Richtung.',
        'Antworten sehen nach Interesse aus. Aber Antworten sind nicht dasselbe wie Initiative.',
      ],
      AppLanguage.en: [
        'Contact exists, but contact is not the same as direction.',
        'Replies can look like interest, but replies are not the same as initiative.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Es fuehlt sich nach Naehe an. Aber Naehe ohne Benennung bleibt auf offenen Bedingungen.',
        'Dauer wirkt stark. Aber Dauer ist kein Beweis fuer Absicht.',
      ],
      AppLanguage.en: [
        'It feels like closeness, but closeness without naming stays on open terms.',
        'Duration can feel strong, but duration is not proof of intention.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Es fuehlt sich an wie Bindung an die Person. Aber aktiv bleibt vor allem das unfertige Ende.',
        'Zeit vergeht. Aber Zeit allein verarbeitet nichts.',
      ],
      AppLanguage.en: [
        'It can feel like attachment to the person, but what stays active is mostly the unfinished ending.',
        'Time passes, but time alone does not process anything.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Es gibt vielleicht keinen offenen Streit. Aber fehlender Streit ist nicht dasselbe wie fehlendes Problem.',
        'Es fuehlt sich stabil an. Aber stabil und lebendig sind nicht dasselbe.',
      ],
      AppLanguage.en: [
        'There may be no open fighting, but no fighting is not the same as no problem.',
        'It feels stable, but stable and alive are not the same thing.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Es wirkt vielversprechend. Aber Offenheit ist noch keine Gegenseitigkeit.',
        'Es fuehlt sich intensiv an. Aber Intensitaet ist noch keine Richtung.',
      ],
      AppLanguage.en: [
        'It looks promising, but openness is not mutuality yet.',
        'It feels intense, but intensity is not direction yet.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> guidanceTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Was dich festhaelt ist die Deutung kleiner Unterschiede als belastbare Aussage.',
        'Du bleibst eher an Momenten haengen als an einem klaren Muster.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is reading small differences as reliable evidence.',
        'You are staying attached more to moments than to a clear pattern.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Was dich festhaelt ist die Gleichsetzung von Rueckmeldung und Investition.',
        'Du schuetzt gerade einen Rhythmus der dir Offenheit signalisiert ohne Richtung zu geben.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is treating response as investment.',
        'You are currently protecting a rhythm that signals openness without giving direction.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Was dich festhaelt ist die Hoffnung dass echte Naehe irgendwann automatisch klare Absicht nachzieht.',
        'Du liest Offenheit noch als Vorstufe zu Klarheit statt als moegliche Endform.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is the hope that real closeness will eventually produce clear intention on its own.',
        'You are still reading openness as a stage before clarity rather than as a possible final form.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Was dich festhaelt ist nicht nur die Person, sondern die fehlende innere Schliessung.',
        'Du versuchst noch Sinn aus einem Ende zu ziehen das emotional nicht sauber verarbeitet wurde.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is not only the person but the missing internal closure.',
        'You are still trying to extract meaning from an ending that has not been processed cleanly.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Was euch festhaelt ist die Deutung von Schweigen als Schonung der Beziehung.',
        'Ihr schuetzt gerade Ruhe staerker als Klarheit.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is reading silence as protection of the relationship.',
        'You are currently protecting calm more than clarity.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Was dich festhaelt ist die Deutung von Offenheit als spaetere Gewissheit.',
        'Du liest noch Potenzial in etwas das bisher vor allem unentschieden bleibt.',
      ],
      AppLanguage.en: [
        'What keeps you stuck is reading openness as future certainty.',
        'You are still reading potential into something that mostly remains undecided.',
      ],
    },
  };

  static const Map<SubPattern, LanguagePool> summaryTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Entscheidend ist hier nicht ob da etwas ist, sondern ob das Verhalten der anderen Person deutlich genug wird, um darauf etwas aufzubauen. Solange das nicht passiert, traegst du mehr Hoffnung als Gewissheit.',
        'Die offene Frage ist nicht, ob du etwas spueren kannst. Die offene Frage ist, ob von der anderen Seite genug kommt, damit daraus wirklich etwas werden kann.',
      ],
      AppLanguage.en: [
        'What matters here is not whether something is there, but whether the other person becomes clear enough in their behavior for anything to be built on it. Until that happens, you are carrying more hope than certainty.',
        'The open question is not whether you can feel something. The open question is whether enough comes from the other side for this to become something real.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Diese Sache zeigt erst dann ihren wirklichen Stand, wenn du sie nicht weiter allein anschiebst. Was dann uebrig bleibt ist naeher an der Wahrheit als alles, was auf Reaktion aufgebaut ist.',
        'Entscheidend ist hier nicht wie viel geschrieben wird, sondern wer von sich aus kommt. Erst daran zeigt sich, ob das hier wirklich auf zwei Seiten steht.',
      ],
      AppLanguage.en: [
        'This only shows its real level once you stop carrying it alone. What remains after that is closer to the truth than anything built on reaction.',
        'What matters here is not how much is being written but who comes forward on their own. That is what reveals whether this is really standing on two sides.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Solange niemand benennt, was das hier ist, bleibt es genau das: Nahe genug, um dich zu halten, offen genug, um nichts entscheiden zu muessen. Erst Benennung trennt Hoffnung von Realitaet.',
        'Die Schluesselfrage ist nicht, ob zwischen euch etwas da ist. Die Schluesselfrage ist, ob die andere Person bereit ist, daraus etwas Eindeutiges zu machen.',
      ],
      AppLanguage.en: [
        'As long as nobody names what this is, it stays exactly that: close enough to hold you, open enough to avoid a decision. Naming is what separates hope from reality.',
        'The key question is not whether something exists between you. The key question is whether the other person is willing to make it into something definite.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Der entscheidende Teil liegt nicht mehr zwischen euch, sondern in dem, was in dir noch weiterlaeuft. Solange das Ende innerlich nicht sauber schliesst, bleibt auch die Person groesser als sie heute noch ist.',
        'Was jetzt geloest werden muss ist nicht dieselbe Beziehung wie frueher, sondern der offene Rest davon. Genau daran haengst du mehr als an der gegenwaertigen Realitaet.',
      ],
      AppLanguage.en: [
        'The decisive part is no longer between you, but in what is still running inside you. As long as the ending does not close cleanly internally, the person stays larger than they really are today.',
        'What now has to be resolved is not the same relationship as before but the unfinished residue of it. That is what you are more attached to than the present reality.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Diese Beziehung ist nicht vorbei - aber sie laeuft nicht mehr von selbst. Was sie jetzt braucht ist eine bewusste Entscheidung fuereinander, nicht noch mehr Routine.',
        'Solange schwierige Dinge unausgesprochen bleiben, traegt euch eher Gewohnheit als Naehe. Entscheidend ist nicht Ruhe, sondern ob ihr wieder ehrlich aufeinander zugeht.',
      ],
      AppLanguage.en: [
        'This relationship is not over, but it is no longer running on its own. What it needs now is a deliberate choice for each other, not more routine.',
        'As long as difficult things stay unspoken, habit carries more of this than closeness does. What matters is not calm but whether you move toward each other honestly again.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Solange eine Seite mehr wartet, mehr denkt und mehr daraus macht als die andere, bleibt das hier ungleich. Entscheidend ist nicht Intensitaet, sondern ob die andere Seite dieselbe Konsequenz zieht.',
        'Was hier fehlt ist nicht noch mehr Offenheit, sondern ein Verhalten, das eindeutig genug wird. Erst dann zeigt sich, ob ihr wirklich am selben Punkt steht.',
      ],
      AppLanguage.en: [
        'As long as one side waits more, thinks more, and makes more of this than the other, it stays uneven. What matters is not intensity but whether the other side draws the same consequence from it.',
        'What is missing here is not more openness but behavior that becomes clear enough. Only then does it become visible whether you are actually standing in the same place.',
      ],
    },
  };
}
