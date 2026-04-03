import 'app_language.dart';
import 'sub_pattern.dart';

typedef LanguagePool = Map<AppLanguage, List<String>>;

class DeterministicTemplateLibrary {
  const DeterministicTemplateLibrary._();

  static const Map<AppLanguage, List<String>> teaserHeadlines = {
    AppLanguage.de: [
      'Da ist Zug - aber der Verlauf ist nicht eindeutig.',
      'Etwas hÃ¤lt diese Verbindung offen, ohne sie klar zu machen.',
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
      'Da ist Interesse - aber es lÃ¤uft nach einem Rhythmus den du nicht kontrollierst.',
    ],
    AppLanguage.en: [
      'There is interest - but it runs on a rhythm you are not setting.',
    ],
  };

  static const Map<AppLanguage, List<String>> breakupTeaserHeadlines = {
    AppLanguage.de: [
      'Nach auÃen ist es vorbei. In dir noch nicht.',
    ],
    AppLanguage.en: [
      'Outwardly it is over. Inside you it is not.',
    ],
  };

  static const Map<SubPattern, LanguagePool> teaserTensionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Diese Verbindung existiert noch fast nur in dir. Was von der anderen Person zurÃ¼ckkommt ist zu wenig, um daraus etwas zu lesen. Solange das so bleibt, bleibst du im Warten statt in etwas Echtem.',
        'Mal kommt etwas auf dich zu, dann wieder gar nichts. Genau dieses Auftauchen und Verschwinden gibt dir keinen Boden, auf dem du erkennen kannst, woran du bist.',
      ],
      AppLanguage.en: [
        'This mostly exists inside you right now. What comes back from the other person is too little to read clearly. As long as that stays true, you remain stuck in waiting instead of being in something real.',
        'At times something comes toward you, then nothing again. That exact pattern of appearing and disappearing gives you no ground to understand where you stand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du hÃ¤ltst den Kontakt eher am Laufen als die andere Person. Was von dort kommt ist meist Antwort, nicht eigener Schritt. Solange das so bleibt, fÃ¼hlt sich jeder Fortschritt grÃ¶Ãer an als er ist.',
        'Ihr schreibt miteinander, aber nicht aus demselben Antrieb. Eine Seite stößt an, die andere macht mit. Genau dadurch bleibt offen, ob hier wirklich etwas von selbst tragen würde.',
      ],
      AppLanguage.en: [
        'You are keeping this in motion more than the other person is. What comes from them is mostly response, not initiative. As long as that stays true, every small step feels bigger than it actually is.',
        'You are in contact, but not from the same impulse. One side starts it, the other joins in. That is exactly why it stays unclear whether this would carry on its own.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Zwischen euch ist Nähe da, aber niemand sagt klar, was sie bedeuten soll. Genau dadurch kann es sich echt anfühlen, ohne irgendwohin zu führen. Du bleibst in etwas drin, das nie ganz bei dir ankommt.',
        'Ihr seid euch nah, aber an dem Punkt an dem man etwas benennen mÃ¼sste, weicht die andere Person aus. So bleibt alles offen genug, um Hoffnung zu halten, und offen genug, um nichts entscheiden zu mÃ¼ssen.',
      ],
      AppLanguage.en: [
        'There is closeness between you, but nobody says clearly what it is supposed to mean. That is exactly how it can feel real without actually going anywhere. You stay inside something that never fully arrives for you.',
        'You are close, but at the point where it would have to be named, the other person pulls away. That keeps it open enough to sustain hope and open enough to avoid any real decision.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Nach außen ist es vorbei, aber in dir nicht. Du gehst noch durch was gesagt wurde, was hätte anders laufen können und an welchem Punkt es gekippt ist. Genau deshalb zieht es weiter, obwohl zwischen euch nichts Neues mehr passiert.',
        'Die Trennung ist passiert, aber dein Kopf ist noch nicht an derselben Stelle. Was in dir weiterlÃ¤uft ist stÃ¤rker als das, was zwischen euch noch real existiert.',
      ],
      AppLanguage.en: [
        'Outwardly it is over, but inside you it is not. You are still going over what was said, what could have gone differently, and the point where it broke. That is why it still pulls even though nothing new is happening between you.',
        'The breakup happened, but your mind is not in the same place yet. What keeps running inside you is stronger than what still exists between you in reality.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Ihr verliert euch nicht laut, sondern leise. Schwierige Themen werden eher umgangen als geklÃ¤rt, und genau dadurch wÃ¤chst Abstand ohne einen offenen Bruch. Wenn das so bleibt, wird das Schweigen wichtiger als die NÃ¤he.',
        'Nach auÃen wirkt es ruhig, aber innen bleibt zu viel liegen. Was nicht besprochen wird, verschwindet nicht. Es setzt sich zwischen euch fest.',
      ],
      AppLanguage.en: [
        'You are not losing each other loudly, but quietly. Difficult things are being worked around instead of resolved, and that is exactly how distance grows without an open break. If that continues, silence starts carrying more weight than closeness.',
        'From the outside it can look calm, but too much is left sitting underneath. What is not discussed does not disappear. It settles in between you.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Eine Seite richtet sich bereits stÃ¤rker nach dem aus was hier passiert als die andere. Genau dadurch fÃ¼hlt sich dieselbe Sache fÃ¼r euch nicht gleich an. Wenn das so bleibt, wÃ¤chst auf einer Seite Bindung und auf der anderen nur Spielraum.',
        'Ihr seid nicht an derselben Stelle, auch wenn es von außen noch offen wirkt. Eine Person wartet schon auf mehr, während die andere noch nicht dieselbe Konsequenz daraus zieht.',
      ],
      AppLanguage.en: [
        'One side is already organizing itself around this more than the other. That is exactly why the same thing does not feel equal to both of you. If that continues, attachment grows on one side while freedom stays on the other.',
        'You are not in the same place, even if it still looks open from the outside. One person is already waiting for more while the other is not drawing the same consequence from it.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Nach au?en ist es vorbei. Aber in dir l?uft noch etwas ? nicht weil du nicht loslassen kannst, sondern weil ein Ende das dir auferlegt wurde anders verarbeitet wird als eines das du selbst gew?hlt hast.',
        'Die andere Person hat entschieden. Du tr?gst das Ergebnis. Solange das Ende innerlich nicht geschlossen ist, bleibt es aktiver als alles was zwischen euch noch real existiert.',
      ],
      AppLanguage.en: [
        'Outwardly it is over. But something is still running inside you ? not because you cannot let go, but because an ending imposed on you is processed differently than one you chose yourself.',
        'The other person decided. You are carrying the result. As long as the ending has not closed internally, it stays more active than anything that still exists between you in reality.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Die Entscheidung war deine ? oder eure. Aber Entscheidungen die man selbst trifft k?nnen trotzdem offen bleiben. Was dich besch?ftigt ist nicht die Person so wie sie heute ist, sondern der Zweifel ob das Ende das richtige war.',
        'Du hast Schluss gemacht, aber der Abschluss fehlt noch. Was weiterl?uft ist nicht Sehnsucht nach der Person ? es ist Unsicherheit dar?ber ob du das Richtige getan hast.',
      ],
      AppLanguage.en: [
        'The decision was yours ? or both of yours. But decisions you make yourself can still stay open. What occupies you is not the person as they are today but the doubt about whether the ending was right.',
        'You ended it, but closure is still missing. What keeps running is not longing for the person ? it is uncertainty about whether you did the right thing.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Zwischen euch ist kein stiller Abstand ? es gibt aktive Reibung. Konflikte die sich wiederholen zeigen nicht dass ihr nicht zusammenpasst. Sie zeigen dass etwas Wichtiges noch nicht direkt angesprochen wurde.',
        'Ihr streitet, aber es l?st sich nicht wirklich. Was immer wieder ausbricht ist kein Kommunikationsproblem ? es ist ein Thema das tiefer liegt als die einzelnen Streitpunkte.',
      ],
      AppLanguage.en: [
        'There is no quiet distance between you ? there is active friction. Conflicts that repeat do not show that you are incompatible. They show that something important has not been addressed directly yet.',
        'You argue, but it does not really resolve. What keeps breaking through is not a communication problem ? it is a topic that sits deeper than the individual arguments.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> teaserPotentialTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Wenn hier überhaupt etwas entsteht, dann nicht durch weiteres Nachdenken, sondern durch mehr echte Berührung mit der Realität. Mehr Kontakt würde mehr zeigen als jede weitere Deutung.',
        'Das Potenzial liegt hier nicht in einem großen Zeichen, sondern darin, ob aus Distanz erst Wiederholung werden kann. Mehr Oberfläche würde schneller zeigen, woran du bist.',
      ],
      AppLanguage.en: [
        'If anything develops here, it will not come from more overthinking but from more contact with reality. More contact would reveal more than any further interpretation.',
        'The potential here is not in one big sign but in whether distance first turns into repetition. More surface would show faster where you actually stand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Weiter geht es hier nur, wenn nicht weiter nur du anschiebst. Entscheidend ist nicht was geantwortet wird, sondern ob von der anderen Seite eigener Zug entsteht.',
        'Was hier Potenzial hat, zeigt sich nicht in einzelnen Antworten, sondern daran, ob die andere Person selbst beginnt. Erst dann verÃ¤ndert sich wirklich etwas.',
      ],
      AppLanguage.en: [
        'This only moves if you stop being the only one pushing it forward. What matters is not what gets answered but whether pull starts coming from the other side on its own.',
        'Whatever potential exists here does not show in isolated replies but in whether the other person starts things themselves. That is when something actually changes.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Das Potenzial ist da, aber es wartet auf einen Moment der Benennung. Sobald einer von euch ausspricht, was lÃ¤ngst im Raum steht, verÃ¤ndert sich die Lage sofort.',
        'Was hier mÃ¶glich ist bleibt gebunden, solange NÃ¤he nicht in Absicht Ã¼bersetzt wird. Erst wenn jemand benennt, was das sein soll, wird daraus mehr oder weniger.',
      ],
      AppLanguage.en: [
        'The potential is there, but it is waiting for a moment of naming. The moment one of you says what has already been hanging in the air, the situation shifts immediately.',
        'What is possible here stays trapped as long as closeness is not translated into intention. Only once someone names what this is does it become more or less than it is now.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Das Potenzial liegt hier nicht in einer RÃ¼ckkehr, sondern darin, ob du den offenen Teil sauberer von der Person trennen kannst. Entlastung kommt eher aus Verarbeitung als aus WiederannÃ¤herung.',
        'Was hier weiterführt ist nicht mehr Rückblick, sondern ein klarerer innerer Schnitt. Solange der ausbleibt, bleibt auch das Ende größer als es heute noch ist.',
      ],
      AppLanguage.en: [
        'The potential here is not in getting them back but in separating the open part more cleanly from the person. Relief is more likely to come from processing than from return.',
        'What moves this forward is not more replaying but a clearer internal cut. As long as that is missing, the ending stays bigger than it actually is today.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Etwas Ã¤ndert sich hier nur, wenn Schweigen nicht weiter als Schonung gelesen wird. Mehr Alltag wird das nicht drehen; es braucht ein klares Aussprechen.',
        'Das Potenzial liegt noch da, aber nur wenn einer von euch benennt, was sich bereits verändert hat. Ohne diesen Schritt trägt Gewohnheit mehr als echte Nähe.',
      ],
      AppLanguage.en: [
        'Something only changes here if silence stops being read as protection. More daily routine will not turn this around; it takes naming what is already there.',
        'The potential is still there, but only if one of you says what has already changed. Without that step, habit carries more than closeness does.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Wenn hier etwas tragfÃ¤hig werden soll, reicht Offenheit nicht. Es braucht einen Moment, in dem Verhalten und Erwartung endlich zusammenfallen.',
        'Das Potenzial liegt nicht in weiterem Schweben, sondern darin, dass eine Seite zeigt, ob sie wirklich mitgeht. Erst dann wird aus Hoffnung etwas Belastbares.',
      ],
      AppLanguage.en: [
        'If this is going to become something solid, openness is not enough. It needs a moment where behavior and expectation finally line up.',
        'The potential here is not in staying suspended longer but in one side showing whether they are truly stepping forward too. That is when hope turns into something sturdier.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Was hier weiterf?hrt ist nicht mehr Kontakt zur anderen Person, sondern ein innerer Abschluss der unabh?ngig davon funktioniert ob du je eine Erkl?rung bekommst.',
        'Das Potenzial liegt nicht in einer R?ckkehr. Es liegt darin ob du lernst das Ende als Ende zu lesen ? nicht als Aussage ?ber deinen Wert.',
      ],
      AppLanguage.en: [
        'What moves this forward is no longer contact with the other person but an internal closure that works regardless of whether you ever get an explanation.',
        'The potential is not in a return. It is in whether you learn to read the ending as an ending ? not as a statement about your worth.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Was hier weiterf?hrt ist nicht mehr Nachdenken ?ber die Entscheidung, sondern die Bereitschaft mit ihr zu leben ohne sie st?ndig neu zu bewerten.',
        'Das Potenzial liegt darin ob aus einer Entscheidung eine Haltung werden kann. Zweifel brauchen irgendwann eine Grenze ? nicht weil die Antwort gefunden wurde, sondern weil sie nicht mehr gesucht wird.',
      ],
      AppLanguage.en: [
        'What moves this forward is no longer thinking about the decision but the willingness to live with it without constantly re-evaluating it.',
        'The potential lies in whether a decision can become a position. Doubt needs a limit at some point ? not because the answer was found, but because it is no longer being searched for.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Etwas ?ndert sich hier nur wenn das Kernthema direkt benannt wird ? nicht der letzte Streit, sondern was ihn immer wieder ausl?st.',
        'Das Potenzial liegt noch da. Aber es zeigt sich nicht durch weniger Konflikte, sondern durch andere ? solche die etwas bewegen statt sich zu wiederholen.',
      ],
      AppLanguage.en: [
        'Something only changes here if the core topic is named directly ? not the last argument, but what keeps triggering it.',
        'The potential is still there. But it does not show through fewer conflicts but through different ones ? ones that move something instead of repeating.',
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
        'Ob Antworten hier schon das Maximum sind - oder ob echte Initiative noch fehlen wÃ¼rde.',
        'Was passiert, wenn diese Verbindung nicht weiter von einer Seite getragen wird.',
      ],
      AppLanguage.en: [
        'Whether replies are already the maximum here or whether real initiative is still missing.',
        'What happens if this connection stops being carried by one side.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Was die Nicht-Benennung hier schÃ¼tzt - und fÃ¼r wen sie gerade funktioniert.',
        'Ob diese Offenheit noch Potenzial ist oder bereits die Form dieser Verbindung.',
      ],
      AppLanguage.en: [
        'What the lack of naming is protecting here and who it is currently working for.',
        'Whether this openness is still potential or already the final shape of the connection.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Ob du an der Person hÃ¤ngst - oder an dem Teil der nie sauber abgeschlossen wurde.',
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
        'Ob diese Ruhe noch Stabilität ist - oder nur vermiedene Klärung.',
      ],
      AppLanguage.en: [
        'What neither of you is saying out loud and what keeps drifting because of it.',
        'Whether this calm is still stability or only avoided clarity.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Was hier wirklich unausgeglichen bleibt - und wer den Preis dafür trägt.',
        'Ob die Offenheit noch Entwicklung ist oder nur fehlende Entscheidung.',
      ],
      AppLanguage.en: [
        'What here is still uneven and who is paying for it.',
        'Whether the openness is still development or only the absence of decision.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Ob was dich festh?lt die Person ist ? oder die Frage die ihr Gehen hinterlassen hat.',
        'Was das Ende ?ber dich aussagt ? und was es tats?chlich nicht aussagt.',
      ],
      AppLanguage.en: [
        'Whether what holds you is the person ? or the question their leaving created.',
        'What the ending says about you ? and what it actually does not.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Ob dein Zweifel ein Signal zur R?ckkehr ist ? oder der normale Preis einer Entscheidung die etwas bedeutet hat.',
        'Was der Unterschied ist zwischen Reue und Schmerz ? und warum das hier wichtig ist.',
      ],
      AppLanguage.en: [
        'Whether your doubt is a signal to return ? or the normal price of a decision that meant something.',
        'What the difference is between regret and pain ? and why that matters here.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Was unter euren Konflikten liegt ? und warum es sich nie an dem entz?ndet worum es wirklich geht.',
        'Ob eure Konflikte etwas bewegen oder nur dasselbe wiederholen.',
      ],
      AppLanguage.en: [
        'What lies beneath your conflicts ? and why it never ignites around what it is actually about.',
        'Whether your conflicts move something or only repeat the same thing.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> coreDynamicTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Die andere Person bestimmt durch ihr Verhalten, wann überhaupt etwas zwischen euch stattfindet. Du passt dich diesem Wechsel aus Nähe und Rückzug längst mit an. Das ist keine gemeinsame Bewegung, sondern ein Takt, den nur eine Seite setzt.',
        'Mal kommt etwas von der anderen Person, dann wieder nichts. Du reagierst darauf und hoffst, dass sich daraus ein Muster ergibt. Genau so entsteht hier keine Gegenseitigkeit, sondern ein Ablauf, an dem du dich ausrichtest.',
      ],
      AppLanguage.en: [
        'The other person is setting the pace of when anything happens between you. You are already adjusting yourself around that alternation between closeness and withdrawal. This is not shared movement; it is a rhythm being set by one side.',
        'Sometimes something comes from the other person, then nothing again. You respond to that and hope it forms a pattern. That is exactly how this turns into something you adjust to instead of something both of you shape together.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du hältst den Kontakt eher am Laufen als die andere Person. Von dort kommt meist Reaktion, aber selten ein eigener Schritt. Dadurch trägst du die Bewegung, während die andere Seite nur mitgeht, wenn du sie auslöst.',
        'Die andere Person antwortet, wenn du etwas öffnest, aber sie baut es kaum selbst auf. So entsteht kein gleichmäßiger Einsatz, sondern eine Sache, die von deinem Anschieben lebt.',
      ],
      AppLanguage.en: [
        'You are keeping the contact going more than the other person is. What comes from them is usually response, but rarely a move of their own. That means you are carrying the motion while the other side joins in only when you trigger it.',
        'The other person replies when you open something, but they hardly build it on their own. That is how this becomes something driven by your push rather than by equal effort.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Zwischen euch passiert etwas Reales, aber es läuft zu Bedingungen, die offen bleiben. Die andere Person nimmt Nähe an, ohne festzulegen, worauf sie hinauslaufen soll. Dadurch trägst du das Warten, während für die andere Seite alles beweglich bleibt.',
        'Ihr seid euch nah, aber niemand zieht eine klare Linie darum. Genau das gibt der anderen Person den Vorteil der Offenheit, während du die Unsicherheit mittragen musst.',
      ],
      AppLanguage.en: [
        'Something real is happening between you, but it is running on terms that stay open. The other person accepts closeness without deciding what it is supposed to lead to. That leaves you carrying the waiting while everything stays flexible for them.',
        'You are close, but nobody draws a clear line around it. That is exactly what gives the other person the advantage of openness while you absorb the uncertainty.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Die Trennung ist passiert, aber in dir ist sie noch nicht zu Ende. Du gehst weiter durch, was war, was hätte anders laufen können und wo es gekippt ist. So bleibt etwas aktiv, auch wenn zwischen euch kaum noch etwas geschieht.',
        'Nach außen ist es vorbei, aber innen läuft es weiter. Nicht neuer Kontakt hält das offen, sondern dass du innerlich noch an einem Ende arbeitest, das für dich nie sauber geschlossen wurde.',
      ],
      AppLanguage.en: [
        'The breakup happened, but inside you it has not ended yet. You keep going over what was, what could have gone differently, and where it broke. That is how something stays active even when very little is still happening between you.',
        'Outwardly it is over, but internally it keeps moving. What keeps this open is not new contact but the fact that you are still working on an ending that never closed cleanly for you.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Euer Alltag läuft weiter, aber ihr steuert die Beziehung nicht mehr gemeinsam. Schwierige Punkte werden eher umgangen als geklärt. So wächst Abstand still, ohne dass jemand offen stoppt.',
        'Ihr funktioniert noch miteinander, aber nicht mehr mit derselben Aufmerksamkeit. Was euch jetzt führt ist nicht gemeinsame Entscheidung, sondern das, was ihr beide liegen lasst.',
      ],
      AppLanguage.en: [
        'Your daily life keeps going, but you are no longer steering the relationship together. Difficult points get worked around more than resolved. That is how distance grows quietly without anyone openly stopping it.',
        'You still function together, but not with the same level of attention. What shapes this now is not shared choice but whatever both of you keep leaving untouched.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Eine Seite trägt hier schon mehr als die andere. Sie wartet mehr, denkt mehr darüber nach und richtet sich stärker danach aus. Genau so entsteht kein gemeinsamer Stand, sondern eine Sache mit ungleich verteiltem Gewicht.',
        'Ihr seid nicht an derselben Stelle, auch wenn es nach außen noch offen wirkt. Eine Person zieht innerlich schon mehr Konsequenzen, während die andere beweglicher bleibt.',
      ],
      AppLanguage.en: [
        'One side is already carrying more here than the other. They are waiting more, thinking about it more, and organizing themselves around it more. That is how this stops being shared and starts carrying uneven weight.',
        'You are not in the same place, even if it still looks open from the outside. One person is already drawing more inner consequences from it while the other stays freer to move.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Die andere Person hat eine Entscheidung getroffen ? und du tr?gst die Konsequenzen davon. Nicht weil du etwas falsch gemacht hast, sondern weil du derjenige bist der zur?ckgeblieben ist. Was das besonders schwer macht: Du hast keinen Einfluss auf das Ende gehabt, aber du tr?gst es alleine.',
        'Das hier l?uft nicht mehr zwischen euch ? es l?uft in dir. Die andere Person hat ihren Stand gefunden oder sucht ihn nicht mehr. Was du gerade durchlebst ist ein Ende das dir auferlegt wurde, nicht eines das du gew?hlt hast. Genau das macht es schwerer loszulassen.',
      ],
      AppLanguage.en: [
        'The other person made a decision ? and you are carrying the consequences of it. Not because you did something wrong, but because you are the one who was left behind. What makes this particularly hard: you had no influence over the ending, but you are carrying it alone.',
        'This is no longer running between you ? it is running inside you. The other person has found their position or is no longer looking for one. What you are living through right now is an ending that was imposed on you, not one you chose. That is exactly what makes it harder to let go.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Du hast eine Entscheidung getroffen ? oder ihr beide habt sie getroffen. Aber Entscheidungen die man selbst trifft k?nnen trotzdem wehtun, manchmal sogar mehr. Was jetzt l?uft ist nicht Zweifel an der Person, sondern Zweifel an dem Schritt. Und dieser Zweifel ist nicht dasselbe wie ein Fehler.',
        'Das Ende war deine Wahl oder eure gemeinsame. Aber jetzt fragst du dich ob es die richtige war. Genau das ist der Mechanismus: Eine Entscheidung die sich richtig angef?hlt hat kann im Nachhinein trotzdem offen bleiben ? nicht weil sie falsch war, sondern weil Enden selten sauber sind.',
      ],
      AppLanguage.en: [
        'You made a decision ? or you both did. But decisions you make yourself can still hurt, sometimes even more. What is running now is not doubt about the person but doubt about the step. And that doubt is not the same as having made a mistake.',
        'The ending was your choice or a shared one. But now you are asking yourself whether it was the right one. That is exactly the mechanism: a decision that felt right can still stay open afterwards ? not because it was wrong, but because endings are rarely clean.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Zwischen euch gibt es keinen stillen Abstand ? es gibt aktive Reibung. Konflikte l?sen sich nicht, sie wiederholen sich oder eskalieren. Das bedeutet dass etwas Grundlegendes zwischen euch ungekl?rt ist, und der Alltag bringt es immer wieder an die Oberfl?che.',
        'Ihr funktioniert noch miteinander, aber nicht reibungslos. Was zwischen euch liegt ist nicht Schweigen, sondern etwas das immer wieder ausbricht. Genau das ist das Signal: Wiederholende Konflikte zeigen nicht dass ihr schlecht miteinander auskommt ? sie zeigen dass etwas Wichtiges noch nicht wirklich gel?st wurde.',
      ],
      AppLanguage.en: [
        'There is no quiet distance between you ? there is active friction. Conflicts do not resolve; they repeat or escalate. That means something fundamental between you is unresolved, and daily life keeps bringing it back to the surface.',
        'You are still functioning together, but not smoothly. What lies between you is not silence but something that keeps breaking through. That is exactly the signal: repeating conflicts do not show that you are bad together ? they show that something important has not actually been resolved yet.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> attractionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Was dich hält ist nicht nur die andere Person. Es sind die Momente, in denen plötzlich mehr wirkt als sonst. Gerade weil diese Momente selten genug sind, fühlen sie sich besonders an - und häufig genug, um Hoffnung nicht sterben zu lassen.',
        'Du hängst nicht an einem klaren Verlauf, sondern an den Ausnahmen darin. Weil es zwischendurch persönlicher wirkt, kannst du dir weiter vorstellen, dass da doch mehr ist.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person. It is those moments when something suddenly feels more personal than usual. Because those moments are rare enough to feel special and frequent enough to keep hope alive.',
        'You are not attached to a clear progression but to the exceptions inside it. Because it feels more personal at times, you can keep imagining that there is more there after all.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Was dich hält ist nicht nur die andere Person, sondern auch das, was frühere Nähe in dir ausgelöst hat. Du misst den jetzigen Stand immer wieder an Momenten, die einmal mehr versprochen haben. Genau dieser Kontrast hält dich länger drin, als die Gegenwart es alleine könnte.',
        'Du bist nicht nur an die Person gebunden, sondern auch an das Gefühl, dass es schon weiter war. Eigene Investition macht es schwerer loszulassen, selbst wenn von der anderen Seite nichts Gleichwertiges nachkommt.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person but also what earlier closeness set off in you. You keep measuring the present against moments that once seemed to promise more. That contrast keeps you in it longer than the present could on its own.',
        'You are attached not only to the person but also to the feeling that this had already moved further. Your own investment makes it harder to step back even when nothing equal is coming from the other side.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Was dich hält ist nicht nur die andere Person. Es ist die Möglichkeit. Solange niemand benennt, was das hier ist, kann es noch werden, was du dir vorstellst. Genau diese Offenheit ist der eigentliche Haken.',
        'Du bleibst nicht nur wegen der Nähe, sondern weil aus ihr noch etwas anderes werden könnte. Solange das offen bleibt, ist Hoffnung stärker als das, was tatsächlich feststeht.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person. It is the possibility. As long as nobody names what this is, it can still become what you imagine. That openness is the real hook.',
        'You are not staying only because of the closeness, but because it could still turn into something else. As long as that remains open, hope is stronger than what has actually been established.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Was dich hält ist nicht nur die Person. Es ist das, was nie sauber zu Ende gegangen ist. Gerade weil das Ende nicht innerlich abgeschlossen wurde, bleibt es aktiver als vieles von dem, was zwischen euch heute noch real ist.',
        'Du hängst nicht nur an dem Menschen, sondern auch an der Stelle, an der es offen geblieben ist. Dieses unfertige Ende zieht stärker nach als die gegenwärtige Realität.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the person. It is what never came to a clean end. Because the ending was never internally closed, it stays more active than much of what is still real between you today.',
        'You are attached not only to the person but also to the point where it stayed open. That unfinished ending pulls harder than the present reality does.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Was euch noch hält ist nicht nur Nähe, sondern auch Geschichte. Vieles fühlt sich vertraut an, weil ihr lange ineinander gelebt habt. Genau das kann etwas weitertragen, auch wenn die aktive Wahl füreinander leiser geworden ist.',
        'Ihr bleibt nicht nur wegen dem, was heute zwischen euch ist, sondern auch wegen dem, was ihr schon aufgebaut habt. Vertrautheit kann etwas länger zusammenhalten als echte Bewegung.',
      ],
      AppLanguage.en: [
        'What is still holding you together is not only closeness but also history. A lot feels familiar because you have lived into each other for a long time. That can keep something going even when the active choice for each other has become quieter.',
        'You are not staying only because of what is between you now but also because of what you have already built. Familiarity can hold something together longer than real movement can.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Was dich hält ist nicht nur die andere Person, sondern auch das, was du noch daraus machen könntest. Solange nichts sauber feststeht, bleibt Raum für die günstigere Version. Genau dieser Raum bindet stärker als die Fakten.',
        'Du hängst nicht nur an dem, was hier ist, sondern an dem, was es noch werden könnte. Unentschiedene Sachen wirken emotional oft größer, weil sie nicht gegen die Realität verlieren müssen.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the other person but also what you could still make of this. As long as nothing is clearly fixed, there is room for the more hopeful version. That space holds more strongly than the facts do.',
        'You are attached not only to what this is but also to what it could still become. Undecided situations often feel emotionally bigger because they do not yet have to lose against reality.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Was dich h?lt ist nicht nur die Person. Es ist das Gef?hl dass du nicht genug warst ? oder nicht das Richtige zum richtigen Zeitpunkt. Dieses Gef?hl ist st?rker als die Erinnerung an das was gut war, weil es eine offene Frage hinterl?sst die du nicht selbst beantworten kannst.',
        'Du h?ngst nicht nur an dem Menschen, sondern an der Frage die sein Gehen hinterlassen hat. Warum nicht ich. Warum nicht genug. Solange diese Frage offen bleibt, bleibt auch die Person gr??er als sie heute noch ist.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not only the person. It is the feeling that you were not enough ? or not the right thing at the right time. That feeling is stronger than the memory of what was good, because it leaves an open question you cannot answer yourself.',
        'You are attached not only to the person but to the question their leaving created. Why not me. Why not enough. As long as that question stays open, the person stays larger than they really are today.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Was dich h?lt ist nicht die Person so wie sie heute ist ? es ist die Version von euch die es h?tte geben k?nnen wenn es anders gelaufen w?re. Du h?ngst an einer M?glichkeit die du selbst geschlossen hast, und genau das macht den Zweifel so hartn?ckig.',
        'Du bleibst nicht wegen dem was war, sondern wegen dem was du aufgegeben hast. Eigene Entscheidungen die wehtun sind schwerer loszulassen als Dinge die einem passieren ? weil sie das Gef?hl hinterlassen dass man es h?tte anders machen k?nnen.',
      ],
      AppLanguage.en: [
        'What keeps you attached is not the person as they are today ? it is the version of you two that could have existed if things had gone differently. You are attached to a possibility you closed yourself, and that is exactly what makes the doubt so persistent.',
        'You are not staying because of what was, but because of what you gave up. Your own decisions that hurt are harder to release than things that happen to you ? because they leave the feeling that you could have done it differently.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Was euch zusammenh?lt ist nicht nur Zuneigung ? es ist auch die Intensit?t. Starke Konflikte und starke Verbindung kommen oft aus derselben Quelle. Genau das macht es so schwer zu wissen ob das hier etwas ist das sich lohnt zu reparieren oder etwas das sich ersch?pft hat.',
        'Ihr bleibt nicht trotz der Reibung zusammen ? teilweise auch wegen ihr. Intensit?t kann sich wie Verbindung anf?hlen, auch wenn sie eigentlich Ersch?pfung produziert. Das ist keine Schw?che, das ist ein Muster das viele Paare kennen.',
      ],
      AppLanguage.en: [
        'What holds you together is not only affection ? it is also the intensity. Strong conflict and strong connection often come from the same source. That is exactly what makes it so hard to know whether this is something worth repairing or something that has exhausted itself.',
        'You are not staying together despite the friction ? partly because of it. Intensity can feel like connection even when it is actually producing exhaustion. That is not a weakness; it is a pattern many couples know.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> frictionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Immer dann, wenn du glaubst etwas greifen zu können, verschwindet es wieder. Die andere Person gibt kurz etwas frei und zieht sich dann zurück. Genau dieses Muster hält dich im Deuten statt im Wissen.',
        'Es kommt etwas von der anderen Person, du reagierst darauf, dann bricht es wieder ab. Das ist nicht nur unklar, sondern ein Ablauf, der dich jedes Mal neu lesen lässt statt endlich zu verstehen.',
      ],
      AppLanguage.en: [
        'Each time you think you can finally grasp something, it disappears again. The other person opens something briefly and then pulls back. That is exactly what keeps you in interpretation instead of knowledge.',
        'Something comes from the other person, you respond to it, and then it drops again. That is not just unclear; it is a pattern that keeps making you read again instead of finally understand.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Jedes Mal wenn du mehr gibst, muss von der anderen Seite nicht automatisch mehr kommen. Stattdessen bleibt es oft bei Antwort auf deinen Einsatz. Genau so verändert sich wenig, obwohl viel in Bewegung wirkt.',
        'Du machst einen Schritt, die andere Person reagiert darauf, aber sie baut kaum selbst weiter. Das klingt nach Beteiligung, lässt den eigentlichen Einsatz aber weiter bei dir.',
      ],
      AppLanguage.en: [
        'Each time you give more, the other side does not automatically give more too. Instead, it often stays at a response to your effort. That is how little changes even while a lot seems to be moving.',
        'You take a step, the other person reacts to it, but they hardly build further on their own. That can sound like involvement while leaving the real effort with you.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Jedes Mal wenn Klarheit möglich wäre, wird sie verschoben. Das ist kein Zufall. Nicht-Benennung hat eine Funktion - sie hält die Situation offen für denjenigen der weniger festlegen will.',
        'An dem Punkt, an dem man sagen müsste was das hier ist, weicht die andere Person aus oder verlangsamt alles wieder. So bleibt für sie alles offen, während du in derselben Unklarheit weiterhaust.',
      ],
      AppLanguage.en: [
        'Every time clarity becomes possible, it gets postponed. That is not random. Not naming it has a function: it keeps the situation open for the person who wants less commitment.',
        'At the point where this would have to be named, the other person either backs away or slows everything down again. That keeps things open for them while leaving you in the same uncertainty.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Du prüfst innerlich ob ein anderes Verhalten damals etwas geändert hätte. Diese Frage hält das Ende offen - weil sie impliziert dass es noch nicht endgültig ist. Aber die Antwort darauf ändert das Ergebnis nicht mehr.',
        'Du gehst innerlich immer wieder durch dasselbe Ende - nicht weil du Antworten findest, sondern weil du das Ende noch nicht als endgültig akzeptiert hast. Genau das hält die Frage offen, obwohl sie sich längst nicht mehr beantworten lässt.',
      ],
      AppLanguage.en: [
        'You keep internally testing whether different behavior back then would have changed things. That question keeps the ending open because it implies it is not final yet. But the answer no longer changes the outcome.',
        'You keep internally testing whether different behavior back then would have changed things. That question keeps the ending open because it implies it is not final yet. But the answer no longer changes the outcome.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Schwierige Punkte werden nicht wirklich gelöst, sondern stehen gelassen. Das hält den Frieden kurzfristig, baut aber länger Distanz auf. Genau deshalb fühlt es sich ruhig an und gleichzeitig leerer.',
        'Wenn etwas nicht passt, wird eher ausgewichen als durchgegangen. So bleibt nach jedem Thema ein Rest zwischen euch stehen, der mit der Zeit normaler wirkt als er sein sollte.',
      ],
      AppLanguage.en: [
        'Difficult points are not really resolved; they are left sitting there. That protects the peace in the short term but builds distance over time. That is why it can feel calm and emptier at the same time.',
        'When something is off, it gets avoided more than worked through. That leaves a residue after each issue, and over time that residue starts to feel more normal than it should.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Ihr zieht nicht dieselbe Konsequenz aus dem, was hier passiert. Eine Seite liest schon mehr hinein, während die andere beweglicher bleibt. Genau dadurch entsteht Reibung, auch ohne offenen Konflikt.',
        'Es wirkt offen, aber ihr benutzt diese Offenheit nicht gleich. Für eine Person bedeutet sie Hoffnung, für die andere nur Aufschub. Daraus entsteht das eigentliche Problem.',
      ],
      AppLanguage.en: [
        'You are not drawing the same consequence from what is happening here. One side is already reading more into it while the other remains freer to move. That is exactly how friction appears even without open conflict.',
        'It looks open, but you are not using that openness in the same way. For one person it means hope; for the other it means delay. That is where the real problem starts.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Die Reibung liegt nicht mehr zwischen euch ? sie liegt in dir. Du gehst innerlich durch was h?tte anders sein k?nnen, was du h?ttest sagen oder tun sollen. Aber diese Fragen haben keine Antworten die etwas ?ndern. Sie halten nur das Ende offen.',
        'Du suchst nach dem Moment der alles erkl?rt. Dem Satz, der Entscheidung, dem Tag an dem es gekippt ist. Aber Enden haben selten einen einzigen Grund. Was du als Erkl?rung suchst ist meistens Kontrolle ?ber etwas das du nicht kontrollieren konntest.',
      ],
      AppLanguage.en: [
        'The friction is no longer between you ? it is inside you. You keep going through what could have been different, what you should have said or done. But those questions have no answers that change anything. They only keep the ending open.',
        'You are looking for the moment that explains everything. The sentence, the decision, the day it tipped. But endings rarely have a single reason. What you are searching for as explanation is usually control over something you could not control.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Die Reibung entsteht nicht durch das was die andere Person getan hat, sondern durch das was du selbst entschieden hast. Zweifel an eigenen Entscheidungen sind schwerer aufzul?sen als Zweifel an anderen ? weil du der Einzige bist der sie beantworten m?sste.',
        'Du fragst dich ob du zu fr?h aufgegeben hast. Ob mehr Zeit, mehr Geduld, ein anderes Gespr?ch etwas ver?ndert h?tte. Diese Frage h?lt dich fest ? nicht weil sie eine Antwort hat, sondern weil sie keine hat.',
      ],
      AppLanguage.en: [
        'The friction does not come from what the other person did but from what you yourself decided. Doubt about your own decisions is harder to dissolve than doubt about others ? because you are the only one who would have to answer it.',
        'You are wondering whether you gave up too soon. Whether more time, more patience, a different conversation would have changed something. That question holds you ? not because it has an answer, but because it does not.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Konflikte bei euch l?sen sich nicht wirklich ? sie werden unterbrochen. Eine Vers?hnung f?hlt sich gut an, aber das eigentliche Thema bleibt liegen. Beim n?chsten Ausl?ser kommt es wieder. Das ist kein Zeichen dass ihr schlecht kommuniziert, sondern dass etwas Grundlegendes noch nicht angesprochen wurde.',
        'Was immer wieder bricht ist kein Zufall. Wiederholende Konflikte haben meistens ein Kernthema das nie direkt benannt wird. Stattdessen entz?ndet es sich an Kleinigkeiten. Die eigentliche Reibung liegt tiefer als das was beim letzten Streit gesagt wurde.',
      ],
      AppLanguage.en: [
        'Conflicts between you do not really resolve ? they get interrupted. A reconciliation feels good, but the actual issue stays sitting there. At the next trigger it comes back. That is not a sign that you communicate badly; it is a sign that something fundamental has not been addressed yet.',
        'Whatever keeps breaking is not random. Repeating conflicts usually have a core theme that is never named directly. Instead it ignites over small things. The real friction sits deeper than what was said in the last argument.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> imbalanceTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Du beobachtest, interpretierst und wartest — die andere Person tut das nicht. Sie gibt etwas frei wenn es ihr passt und zieht sich zurück ohne zu erklären warum. Das bedeutet: Du trägst die emotionale Arbeit dieser Verbindung fast alleine, während für die andere Seite nichts auf dem Spiel steht.',
        'Einer von euch hat diese Verbindung zu etwas gemacht das Aufmerksamkeit kostet. Der andere nicht. Solange das so bleibt, wächst die Schieflage still weiter — nicht weil jemand böswillig ist, sondern weil Unklarheit immer der Seite nützt die weniger will.',
      ],
      AppLanguage.en: [
        'You are the one watching, interpreting, and waiting. The other person is not doing that. They open something when it suits them and pull back without explanation. That means you are carrying the emotional work of this connection almost alone while nothing is at stake for them.',
        'One of you has turned this into something that costs attention. The other has not. As long as that stays true, the imbalance keeps growing quietly — not because anyone is acting badly, but because uncertainty always benefits the side that wants less.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du bist derjenige der Kontakt hält, öffnet und am Laufen lässt. Von der anderen Seite kommt Reaktion — aber kaum eigener Antrieb. Das hat einen Preis: Du investierst in etwas das sich nur bewegt wenn du es bewegst. Hörst du auf anzuschieben, zeigt sich was wirklich da ist.',
        'Initiative liegt fast ausschließlich bei dir. Das bedeutet nicht dass die andere Person desinteressiert ist — aber es bedeutet dass du gerade mehr in diese Verbindung einzahlst als zurückkommt. Diese Schieflage ist unsichtbar solange du sie durch eigenen Einsatz ausgleichst.',
      ],
      AppLanguage.en: [
        'You are the one keeping contact alive, opening things up, and keeping it moving. What comes from the other side is reaction — but almost no drive of their own. That has a cost: you are investing in something that only moves when you move it. If you stop pushing, you will see what is actually there.',
        'Initiative sits almost entirely with you. That does not mean the other person is uninterested — but it does mean you are currently putting more into this connection than is coming back. That imbalance stays invisible as long as you keep compensating for it through your own effort.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Die Unsicherheit darüber was das hier ist trägst du. Die andere Person nicht — für sie bleibt alles offen und beweglich, ohne dass sie dafür einen Preis zahlt. Du hältst etwas aufrecht das für dich Kosten hat und für die andere Seite nur Vorteile bringt solange nichts benannt wird.',
        'Nähe ohne Benennung funktioniert unterschiedlich für euch beide. Für dich bedeutet sie Fragen, Warten und emotionale Investition ohne Gewissheit. Für die andere Person bedeutet sie Verbindung ohne Verpflichtung. Diese Asymmetrie ist kein Zufall — sie ist die Struktur in der ihr gerade lebt.',
      ],
      AppLanguage.en: [
        'You are the one carrying the uncertainty about what this is. The other person is not — for them everything stays open and flexible without any cost. You are sustaining something that has a price for you and only brings advantages for the other side as long as nothing is named.',
        'Closeness without naming works differently for each of you. For you it means questions, waiting, and emotional investment without certainty. For the other person it means connection without commitment. That asymmetry is not accidental — it is the structure you are currently living inside.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Die Verarbeitung dieses Endes liegt fast ausschließlich bei dir. Die andere Person hat ihren Abschluss bereits gefunden oder sucht ihn nicht mehr. Du trägst den offenen Rest — die Fragen, die Wiederholungen im Kopf, den Schmerz — während für die andere Seite dieses Kapitel längst weitergeblättert ist.',
        'Was von dieser Verbindung noch aktiv ist lebt hauptsächlich in dir. Das bedeutet nicht dass das was ihr hattet nicht real war — aber es bedeutet dass du gerade alleine weitermachst was zwischen euch eigentlich zu zweit war. Diese Einsamkeit im Nachhinein ist die eigentliche Schieflage.',
      ],
      AppLanguage.en: [
        'The processing of this ending sits almost entirely with you. The other person has already found their closure or is no longer looking for it. You are carrying the open remainder — the questions, the replaying, the pain — while for them this chapter has long since moved on.',
        'What is still active from this connection lives mainly inside you. That does not mean what you had was not real — but it does mean you are currently continuing alone what was once shared between two people. That loneliness after the fact is the real imbalance.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Einer von euch bemerkt was sich verändert hat — der andere weniger oder nicht. Derjenige der es bemerkt trägt mehr: mehr Sorge, mehr Anpassung, mehr stille Arbeit daran die Beziehung zusammenzuhalten. Das ist keine faire Verteilung, auch wenn niemand das offen ausspricht.',
        'Beziehungsarbeit ist gerade ungleich verteilt. Wer mehr investiert damit es ruhig bleibt, zahlt einen Preis den die andere Seite nicht sieht. Dieser unsichtbare Einsatz erschöpft — nicht durch Streit, sondern durch das dauerhafte Auffangen von dem was nicht angesprochen wird.',
      ],
      AppLanguage.en: [
        'One of you is noticing what has changed — the other less so or not at all. The one who notices carries more: more worry, more adjusting, more quiet work to hold the relationship together. That is not a fair distribution even if nobody says it out loud.',
        'Relationship work is currently unevenly distributed. Whoever is investing more to keep things calm is paying a price the other side does not see. That invisible effort is exhausting — not through fighting, but through the constant absorbing of what is not being addressed.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Eine Seite hat aus dem was hier passiert bereits mehr gemacht als die andere. Sie denkt mehr darüber nach, richtet sich stärker danach aus und trägt mehr Unsicherheit. Das ist die eigentliche Schieflage — nicht was gesagt oder nicht gesagt wurde, sondern wer wie viel investiert hat ohne dass das je ausgeglichen wurde.',
        'Wer mehr will trägt automatisch mehr. In dieser Situation gilt das gerade für dich. Du hast mehr von dir gegeben als zurückgekommen ist — und solange das nicht angesprochen wird, bleibt diese Ungleichheit der stille Rahmen in dem ihr euch bewegt.',
      ],
      AppLanguage.en: [
        'One side has already made more of what is happening here than the other. They think about it more, organize themselves around it more, and carry more uncertainty. That is the real imbalance — not what was or was not said, but who has invested how much without that ever being matched.',
        'Whoever wants more automatically carries more. In this situation that is currently you. You have given more of yourself than has come back — and as long as that goes unaddressed, that inequality stays the quiet frame around everything you are doing together.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Du tr?gst dieses Ende alleine. Die andere Person hat eine Entscheidung getroffen und lebt mit ihr weiter ? du tr?gst die Konsequenzen ohne sie mitentschieden zu haben. Das ist eine reale Asymmetrie, keine Einbildung. Und sie macht Verarbeitung schwerer als wenn ihr beide am selben Punkt w?rt.',
        'Die emotionale Last liegt vollst?ndig bei dir. Nicht weil du schw?cher bist, sondern weil du derjenige bist der zur?ckgeblieben ist. Das Ende hat eine Seite mehr gekostet als die andere. Dieser Unterschied ist real und er darf benannt werden.',
      ],
      AppLanguage.en: [
        'You are carrying this ending alone. The other person made a decision and is living with it ? you are carrying the consequences without having had a say in it. That is a real asymmetry, not an imagined one. And it makes processing harder than if you were both at the same point.',
        'The emotional weight sits entirely with you. Not because you are weaker, but because you are the one who was left. The ending cost one side more than the other. That difference is real and it is allowed to be named.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Du hast eine Entscheidung getroffen ? aber die emotionale Last danach ist gr??er als erwartet. Wer mehr gehofft hatte oder mehr investiert hatte tr?gt mehr, auch wenn die Entscheidung die eigene war. Das ist kein Widerspruch ? es ist der normale Preis f?r ein Ende das etwas bedeutet hat.',
        'Selbst getroffene Entscheidungen k?nnen eine Seite mehr kosten als die andere. Du tr?gst gerade nicht nur das Ende, sondern auch den Zweifel ob es richtig war. Das ist eine doppelte Last die oft ?bersehen wird wenn man selbst Schluss gemacht hat.',
      ],
      AppLanguage.en: [
        'You made a decision ? but the emotional weight afterwards is larger than expected. Whoever had hoped more or invested more carries more, even when the decision was their own. That is not a contradiction ? it is the normal price of an ending that meant something.',
        'Even self-made decisions can cost one side more than the other. Right now you are carrying not only the ending but also the doubt about whether it was right. That is a double weight that is often overlooked when you were the one who ended it.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Wiederholende Konflikte verteilen sich selten gleich. Einer tr?gt mehr Frustration, einer gibt mehr nach, einer zieht sich ?fter zur?ck. Diese Asymmetrie ist oft der eigentliche Kern des Problems ? nicht die einzelnen Streitpunkte, sondern wer wie viel von sich gibt um den Frieden wiederherzustellen.',
        'Die Last liegt bei demjenigen der nach Konflikten mehr repariert, mehr erkl?rt, mehr auf den anderen zugeht. Wenn das immer dieselbe Person ist, entsteht mit der Zeit Ersch?pfung ? nicht durch einen einzelnen Streit, sondern durch das Muster.',
      ],
      AppLanguage.en: [
        'Repeating conflicts rarely distribute evenly. One person carries more frustration, one gives in more, one withdraws more often. That asymmetry is often the real core of the problem ? not the individual arguments, but who gives how much of themselves to restore peace.',
        'The weight sits with whoever repairs more after conflicts, explains more, makes more moves toward the other person. When that is always the same person, exhaustion builds over time ? not from a single argument, but from the pattern.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> timingTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Wenn das Verhalten so ungleichmäßig bleibt, bleibt auch dein Stand in einigen Wochen noch offen.',
        'Ohne einen klaren Moment von Eindeutigkeit läuft diese Situation eher weiter als dass sie sich selbst klärt.',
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
        'Wenn Benennung weiter ausbleibt, bleibt diese Verbindung genau in dem Zwischenzustand in dem sie jetzt schon lebt. Das ist kein vorübergehender Zustand — es ist die Standardform dieser Verbindung solange niemand etwas daran ändert. Für dich bedeutet das: mehr Warten, mehr Interpretieren, mehr Investition ohne Gewissheit worauf sie hinausläuft.',
        'Diese Verbindung kann lange so weiterlaufen. Aber nicht weil sie sich entwickelt — sondern weil Offenheit für die andere Person keinen Nachteil hat. Was sich nicht von selbst klärt wird mit der Zeit normaler. Und je normaler es wird, desto unwahrscheinlicher wird der Moment in dem jemand es benennt.',
      ],
      AppLanguage.en: [
        'If naming keeps being avoided, this connection stays in the same in-between state it is already living in. That is not a temporary condition — it is the default form of this connection as long as nobody changes anything. For you that means more waiting, more interpreting, more investment without knowing what it is leading to.',
        'This connection can continue like this for a long time. But not because it is developing — because openness has no downside for the other person. What does not clarify itself becomes more normal over time. And the more normal it becomes, the less likely the moment where someone names it.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Ohne aktive Verarbeitung bleibt die Bindung innerlich aktiv, auch wenn nach außen nichts mehr passiert. Das bedeutet nicht dass du schwach bist — es bedeutet dass ein Ende das nie sauber geschlossen wurde weiterläuft wie ein Prozess dem niemand gesagt hat dass er aufhören soll. Mit der Zeit wird das nicht automatisch weniger. Es wird nur vertrauter.',
        'Die Intensität kann nachlassen, aber ohne Verarbeitung dauert der Rest länger als nötig. Was du gerade durchmachst ist nicht Trauer um die Person — es ist Trauer um ein Ende das sich nie wie ein Ende angefühlt hat. Dieser Unterschied ist wichtig weil er zeigt wo die eigentliche Arbeit liegt.',
      ],
      AppLanguage.en: [
        'Without active processing the bond stays internally active even if nothing is happening externally anymore. That does not mean you are weak — it means an ending that never closed cleanly keeps running like a process nobody told to stop. Over time that does not automatically become less. It just becomes more familiar.',
        'The intensity can ease, but without processing the remainder lasts longer than it has to. What you are going through right now is not grief for the person — it is grief for an ending that never felt like an ending. That distinction matters because it shows where the real work is.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Wenn Schweigen weiter Konflikte ersetzt, driftet die Beziehung nicht durch Streit sondern durch unterlassene Entscheidung. In einem Jahr sieht das nicht nach einer Krise aus — es sieht nach dem normalen Stand einer Beziehung aus die sich nie wirklich entschieden hat weiterzumachen. Das ist die eigentliche Gefahr des stillen Driftens.',
        'Die Beziehung kann so weiterlaufen, aber ohne mehr Klarheit wird sie eher stabil bleiben als lebendig werden. Stabilität und Nähe sind nicht dasselbe. Was ihr gerade habt ist das erste — die Frage ist ob das auf Dauer reicht.',
      ],
      AppLanguage.en: [
        'If silence keeps replacing conflict, the relationship drifts not through fighting but through avoided decisions. In a year that does not look like a crisis — it looks like the normal state of a relationship that never quite decided to keep going. That is the real danger of quiet drifting.',
        'The relationship can continue like this, but without more clarity it is more likely to stay stable than to become alive. Stability and closeness are not the same thing. What you have right now is the first — the question is whether that is enough over time.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Wenn Verhalten und Richtung weiter auseinanderlaufen, bleibt diese Situation offen ohne wirklich voranzugehen.',
        'Ohne sichtbare Veränderung in Initiative oder Klarheit bleibt hier eher Schwebezustand als Entwicklung.',
      ],
      AppLanguage.en: [
        'If behavior and direction keep drifting apart, this situation stays open without truly moving forward.',
        'Without a visible change in initiative or clarity this is more likely to remain suspended than to develop.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Ohne aktive Verarbeitung bleibt das Ende innerlich gr??er als es nach au?en wirkt. Der Zeitpunkt an dem es leichter wird kommt nicht automatisch ? er entsteht durch bewusste Arbeit an dem was offen geblieben ist. Wer darauf wartet dass die Zeit es erledigt wartet meistens l?nger als n?tig.',
        'Was jetzt passiert wenn nichts sich ?ndert: Das hier wird vertrauter, aber nicht kleiner. Du gew?hnst dich an das Gewicht ? das ist nicht dasselbe wie es loszulassen. Echter Fortschritt sieht anders aus als Gew?hnung.',
      ],
      AppLanguage.en: [
        'Without active processing the ending stays internally larger than it looks from the outside. The point where it gets lighter does not come automatically ? it comes through deliberate work on what stayed open. Whoever waits for time to handle it usually waits longer than necessary.',
        'What happens now if nothing changes: this becomes more familiar, but not smaller. You get used to the weight ? that is not the same as releasing it. Real progress looks different from habituation.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Zweifel an eigenen Entscheidungen l?sen sich nicht durch Warten. Sie brauchen entweder einen klaren inneren Schnitt oder eine bewusste Entscheidung das Ende als richtig anzunehmen ? auch ohne Gewissheit. Solange das ausbleibt, dreht sich der Zweifel weiter.',
        'Was passiert wenn der Zweifel bleibt: Er wird mit der Zeit nicht logischer, er wird nur vertrauter. Das Fenster in dem eine R?ckkehr m?glich w?re schlie?t sich ? und zur?ck bleibt die Frage ob es das war. Diese Frage braucht eine Antwort die du dir selbst gibst, nicht eine die von au?en kommt.',
      ],
      AppLanguage.en: [
        'Doubt about your own decisions does not resolve through waiting. It needs either a clear internal cut or a deliberate choice to accept the ending as right ? even without certainty. As long as that is missing, the doubt keeps circling.',
        'What happens if the doubt stays: it does not become more logical over time, it just becomes more familiar. The window where return might be possible closes ? and what remains is the question of whether that was it. That question needs an answer you give yourself, not one that comes from outside.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Wenn das Kernthema weiter nicht direkt benannt wird, werden die Konflikte nicht seltener ? sie werden normaler. Beide Seiten gew?hnen sich an das Muster. Und je normaler es wird, desto schwerer wird es den eigentlichen Grund anzusprechen.',
        'Diese Beziehung hat noch Energie ? aber sie flie?t gerade in Konflikte statt in Verbindung. Was passiert wenn sich das nicht ?ndert: Die Ersch?pfung w?chst schneller als die N?he. Irgendwann ist die Frage nicht mehr wie ihr den letzten Streit l?st, sondern ob ihr noch wollt.',
      ],
      AppLanguage.en: [
        'If the core issue keeps not being named directly, conflicts do not become less frequent ? they become more normal. Both sides get used to the pattern. And the more normal it becomes, the harder it gets to address the actual reason.',
        'This relationship still has energy ? but right now it is flowing into conflict instead of connection. What happens if that does not change: exhaustion grows faster than closeness. At some point the question is no longer how you resolve the last argument but whether you still want to.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> contradictionTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Es wirkt offen. Aber offen ist nicht dasselbe wie getragen.',
        'Es fühlt sich persönlich an. Aber persönlich ist nicht automatisch verbindlich.',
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
        'Es fühlt sich nach Nähe an. Aber Nähe ist noch keine Absicht.',
        'Dauer wirkt stark. Aber Dauer ist kein Beweis für Absicht.',
      ],
      AppLanguage.en: [
        'It feels like closeness, but closeness without naming stays on open terms.',
        'Duration can feel strong, but duration is not proof of intention.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Es fühlt sich an wie Sehnsucht. Aber was dich festhält ist nicht die Person — es ist das Ende das nie sauber geschlossen wurde.',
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
        'Es fühlt sich stabil an. Aber stabil und lebendig sind nicht dasselbe.',
      ],
      AppLanguage.en: [
        'There may be no open fighting, but no fighting is not the same as no problem.',
        'It feels stable, but stable and alive are not the same thing.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Es wirkt vielversprechend. Aber Offenheit ist noch keine Gegenseitigkeit.',
        'Es fühlt sich intensiv an. Aber Intensität ist noch keine Richtung.',
      ],
      AppLanguage.en: [
        'It looks promising, but openness is not mutuality yet.',
        'It feels intense, but intensity is not direction yet.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Es f?hlt sich an wie dein Versagen. Aber ein Ende das jemand anderes entschieden hat sagt nichts dar?ber aus was du wert bist.',
        'Es f?hlt sich an wie Sehnsucht nach der Person. Aber was dich wirklich festh?lt ist die Frage die ihr Gehen hinterlassen hat.',
      ],
      AppLanguage.en: [
        'It feels like your failure. But an ending someone else decided says nothing about what you are worth.',
        'It feels like longing for the person. But what is really holding you is the question their leaving created.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Es f?hlt sich an wie ein Fehler. Aber Zweifel nach einer Entscheidung sind kein Beweis dass die Entscheidung falsch war.',
        'Es f?hlt sich an wie Sehnsucht nach der Person. Aber meistens ist es Sehnsucht nach der M?glichkeit ? nicht nach dem was wirklich war.',
      ],
      AppLanguage.en: [
        'It feels like a mistake. But doubt after a decision is not proof that the decision was wrong.',
        'It feels like longing for the person. But most of the time it is longing for the possibility ? not for what actually was.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Es f?hlt sich an wie Kommunikationsproblem. Aber meistens ist es ein Thema das noch nie direkt benannt wurde.',
        'Es f?hlt sich intensiv an. Aber Intensit?t ist nicht dasselbe wie Verbindung ? manchmal ist sie das Gegenteil.',
      ],
      AppLanguage.en: [
        'It feels like a communication problem. But most of the time it is a topic that has never been named directly.',
        'It feels intense. But intensity is not the same as connection ? sometimes it is the opposite.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> guidanceTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Du liest die Momente in denen mehr kommt als Beweis dafür dass da etwas ist. Aber Ausnahmen sind kein Muster. Was du als Interesse deutest ist wahrscheinlich einfach die natürliche Schwankung von jemandem der noch nicht entschieden hat ob er wirklich investieren will. Das Gefühl dass da etwas ist kann stimmen — aber es sagt dir nichts darüber ob die andere Person bereit ist daraus etwas zu machen.',
        'Du wartest darauf dass mehr Kontakt automatisch mehr Klarheit bringt. Das wird nicht passieren. Mehr Oberfläche zeigt dir nicht ob jemand wirklich will — es zeigt dir nur ob jemand verfügbar ist. Verfügbarkeit und Absicht sind nicht dasselbe, und gerade verwechselst du beides.',
      ],
      AppLanguage.en: [
        'You are reading the moments when more comes through as proof that something is there. But exceptions are not a pattern. What you are interpreting as interest is probably just the natural fluctuation of someone who has not yet decided whether they want to invest. The feeling that something is there may be accurate — but it tells you nothing about whether the other person is ready to do anything with it.',
        'You are waiting for more contact to automatically bring more clarity. That will not happen. More surface does not show you whether someone truly wants this — it only shows you whether someone is available. Availability and intention are not the same thing, and right now you are confusing the two.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Du deutest Antworten als Interesse. Aber jemand der antwortet hat noch nicht entschieden ob er will — er hat nur entschieden dass er nicht abbricht. Das ist ein wichtiger Unterschied. Solange die Initiative fast ausschließlich bei dir liegt, weißt du nicht was da ist. Du weißt nur was du aufgebaut hast.',
        'Du misst den Stand dieser Verbindung daran wie viel ihr euch schreibt. Aber Quantität zeigt dir nicht die Richtung. Die eigentliche Frage ist nicht wie viel Kontakt da ist, sondern von wem er ausgeht. Erst wenn du nicht mehr der Einzige bist der anschiebst, siehst du was diese Verbindung von sich aus trägt.',
      ],
      AppLanguage.en: [
        'You are reading replies as interest. But someone who replies has not yet decided whether they want this — they have only decided not to stop. That is an important difference. As long as initiative sits almost entirely with you, you do not know what is there. You only know what you have built.',
        'You are measuring the level of this connection by how much you are in contact. But quantity does not show you direction. The real question is not how much contact there is but where it comes from. Only once you are no longer the only one pushing will you see what this connection carries on its own.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Du liest die Nähe die zwischen euch da ist als Vorstufe zu etwas Eindeutigem. Aber Nähe ohne Benennung ist keine Vorstufe — sie ist eine eigene stabile Form. Für die andere Person muss aus dieser Nähe nichts werden. Sie funktioniert für sie genau so wie sie ist. Was du als "noch nicht angekommen" erlebst ist für die andere Seite möglicherweise bereits das Ziel.',
        'Du glaubst dass mehr Zeit automatisch mehr Klarheit bringt. Aber diese Verbindung besteht schon eine Weile und hat sich nicht von selbst geklärt. Dauer ist kein Beweis dafür dass etwas auf Klarheit zusteuert — manchmal ist Dauer genau das Gegenteil: der Beweis dass jemand kein Interesse daran hat etwas zu benennen.',
      ],
      AppLanguage.en: [
        'You are reading the closeness between you as a precursor to something more defined. But closeness without naming is not a precursor — it is a stable form of its own. For the other person, nothing has to come from this closeness. It works for them exactly as it is. What you experience as something that has not arrived yet may already be the destination for the other side.',
        'You believe that more time will automatically bring more clarity. But this connection has already existed for a while and has not clarified itself. Duration is not proof that something is moving toward definition — sometimes duration is exactly the opposite: proof that someone has no interest in naming anything.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Du denkst du hängst an der Person. Aber was dich wirklich festhält ist das unfertige Ende — die Fragen die offen geblieben sind, die Momente die du immer wieder durchgehst, die Version von euch die es nie ganz gegeben hat. Die Person ist der Ankerpunkt für etwas das in dir selbst noch nicht abgeschlossen ist. Solange du das nicht trennst, bleibt sie größer als sie heute noch ist.',
        'Du versuchst durch weiteres Nachdenken zu verstehen was schiefgelaufen ist. Aber dieses Verstehen wird dir keinen Abschluss geben — es hält das Ende nur länger offen. Was du suchst ist keine Erklärung. Was du brauchst ist ein innerer Schnitt, der unabhängig davon funktioniert ob du je eine Antwort bekommst.',
      ],
      AppLanguage.en: [
        'You think you are attached to the person. But what is really holding you is the unfinished ending — the questions that stayed open, the moments you keep replaying, the version of you two that never fully existed. The person is the anchor point for something inside you that has not closed yet. As long as you do not separate those two things, they stay larger than they really are today.',
        'You are trying to understand what went wrong by thinking about it more. But that understanding will not give you closure — it only keeps the ending open longer. What you are looking for is not an explanation. What you need is an internal cut that works regardless of whether you ever get an answer.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Du liest das Ausbleiben von Streit als Zeichen dass es euch gut geht. Aber Schweigen über schwierige Dinge ist kein Zeichen von Stabilität — es ist ein Zeichen dass schwierige Dinge nicht mehr ausgesprochen werden. Was du als Ruhe erlebst ist möglicherweise bereits Distanz die sich als Normalzustand etabliert hat.',
        'Du denkst dass ihr euch wieder annähern werdet wenn der richtige Moment kommt. Aber dieser Moment kommt nicht von alleine. Was zwischen euch liegt wird nicht kleiner wenn ihr es liegen lasst — es wird normaler. Und je normaler es wird, desto schwerer wird es anzusprechen.',
      ],
      AppLanguage.en: [
        'You are reading the absence of conflict as a sign that things are fine. But silence about difficult things is not a sign of stability — it is a sign that difficult things are no longer being spoken. What you experience as calm may already be distance that has established itself as the new normal.',
        'You think you will reconnect when the right moment comes. But that moment does not arrive on its own. What sits between you does not get smaller when you leave it there — it becomes more normal. And the more normal it becomes, the harder it gets to bring up.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Du liest die Offenheit dieser Situation als Zeichen dass noch alles möglich ist. Aber Offenheit bedeutet nicht Potenzial — sie bedeutet dass noch keine Entscheidung gefallen ist. Und solange keine Entscheidung fällt, trägst du die Kosten dieser Offenheit während die andere Seite ihre Optionen behält.',
        'Du wartest darauf dass sich die Situation von selbst klärt. Aber unentschiedene Situationen klären sich nicht — sie verfestigen sich. Was heute noch offen wirkt wird in einigen Wochen einfach der Stand sein an dem ihr euch eingependelt habt. Ohne aktive Veränderung ist Schwebezustand kein Übergang sondern das Ergebnis.',
      ],
      AppLanguage.en: [
        'You are reading the openness of this situation as a sign that everything is still possible. But openness does not mean potential — it means no decision has been made yet. And as long as no decision is made, you are carrying the cost of that openness while the other side keeps their options.',
        'You are waiting for the situation to clarify itself. But undecided situations do not clarify — they solidify. What looks open today will in a few weeks simply be the level you have settled into. Without active change, being suspended is not a transition — it is the result.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Du versuchst zu verstehen warum du nicht gereicht hast. Aber das ist die falsche Frage ? weil sie davon ausgeht dass das Ende etwas ?ber deinen Wert aussagt. Die andere Person hat eine Entscheidung getroffen die mit ihrer eigenen Situation zu tun hatte. Diese Entscheidung r?ckwirkend als Urteil ?ber dich zu lesen h?lt dich fest ohne dir etwas zu geben.',
        'Du wartest auf eine Erkl?rung die das Ende sinnvoll macht. Aber diese Erkl?rung wird wahrscheinlich nicht kommen ? und selbst wenn sie k?me w?rde sie nichts schlie?en. Was du brauchst ist kein Verst?ndnis des Endes, sondern ein Leben das ohne diese Antwort funktioniert.',
      ],
      AppLanguage.en: [
        'You are trying to understand why you were not enough. But that is the wrong question ? because it assumes the ending says something about your worth. The other person made a decision that had to do with their own situation. Reading that decision retroactively as a verdict about you keeps you stuck without giving you anything.',
        'You are waiting for an explanation that makes the ending make sense. But that explanation probably will not come ? and even if it did, it would not close anything. What you need is not understanding of the ending but a life that works without that answer.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Du liest den Zweifel als Beweis dass die Entscheidung falsch war. Aber Zweifel nach einem Ende sind normal ? sie sind kein Signal dass du zur?ck solltest. Sie sind ein Signal dass Enden selten sauber sind, auch wenn sie richtig sind. Der Unterschied zwischen "ich bereue es" und "es tut weh" ist wichtig und du verwechselst gerade beides.',
        'Du denkst wenn du nur genug nachdenkst findest du die Antwort ob es richtig war. Aber diese Antwort gibt es nicht ? zumindest nicht in der Form die du suchst. Was du wirklich entscheiden musst ist nicht ob die Entscheidung richtig war, sondern ob du bereit bist mit ihr weiterzuleben.',
      ],
      AppLanguage.en: [
        'You are reading the doubt as proof that the decision was wrong. But doubt after an ending is normal ? it is not a signal that you should go back. It is a signal that endings are rarely clean, even when they are right. The difference between regret and pain is important and right now you are confusing the two.',
        'You think that if you think about it enough you will find the answer to whether it was right. But that answer does not exist ? at least not in the form you are looking for. What you actually have to decide is not whether the decision was right but whether you are ready to keep living with it.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Du liest die Konflikte als Zeichen dass ihr nicht kompatibel seid. Aber Konflikte allein sagen das nicht. Was sie sagen ist dass etwas Wichtiges noch nicht direkt angesprochen wurde. Die eigentliche Frage ist nicht ob ihr streitet, sondern ob eure Konflikte etwas bewegen oder nur dasselbe wiederholen.',
        'Du denkst das Problem ist wie ihr miteinander redet. Aber meistens ist das nicht der Kern. Wiederholende Konflikte entstehen fast immer aus einem Thema das tiefer liegt als die einzelnen Streitpunkte. Solange dieses Thema nicht direkt benannt wird ?ndert sich an der Kommunikation selbst wenig.',
      ],
      AppLanguage.en: [
        'You are reading the conflicts as a sign that you are incompatible. But conflict alone does not say that. What it says is that something important has not been addressed directly yet. The real question is not whether you fight but whether your conflicts move something or only repeat the same thing.',
        'You think the problem is how you talk to each other. But most of the time that is not the core. Repeating conflicts almost always come from a topic that sits deeper than the individual arguments. As long as that topic is not named directly, the communication itself changes little.',
      ],
    },

  };

  static const Map<SubPattern, LanguagePool> summaryTemplates = {
    SubPattern.inconsistent_warmth: {
      AppLanguage.de: [
        'Entscheidend ist hier nicht ob da etwas ist, sondern ob das Verhalten der anderen Person deutlich genug wird, um darauf etwas aufzubauen. Solange das nicht passiert, trägst du mehr Hoffnung als Gewissheit.',
        'Die offene Frage ist nicht, ob du etwas spüren kannst. Die offene Frage ist, ob von der anderen Seite genug kommt, damit daraus wirklich etwas werden kann.',
      ],
      AppLanguage.en: [
        'What matters here is not whether something is there, but whether the other person becomes clear enough in their behavior for anything to be built on it. Until that happens, you are carrying more hope than certainty.',
        'The open question is not whether you can feel something. The open question is whether enough comes from the other side for this to become something real.',
      ],
    },
    SubPattern.reactive_interest: {
      AppLanguage.de: [
        'Diese Sache zeigt erst dann ihren wirklichen Stand, wenn du sie nicht weiter allein anschiebst. Was dann übrig bleibt ist näher an der Wahrheit als alles, was auf Reaktion aufgebaut ist.',
        'Entscheidend ist hier nicht wie viel geschrieben wird, sondern wer von sich aus kommt. Erst daran zeigt sich, ob das hier wirklich auf zwei Seiten steht.',
      ],
      AppLanguage.en: [
        'This only shows its real level once you stop carrying it alone. What remains after that is closer to the truth than anything built on reaction.',
        'What matters here is not how much is being written but who comes forward on their own. That is what reveals whether this is really standing on two sides.',
      ],
    },
    SubPattern.emotional_openness_no_action: {
      AppLanguage.de: [
        'Solange niemand benennt, was das hier ist, bleibt es genau das: Nahe genug, um dich zu halten, offen genug, um nichts entscheiden zu müssen. Erst Benennung trennt Hoffnung von Realität.',
        'Die Schlüsselfrage ist nicht, ob zwischen euch etwas da ist. Die Schlüsselfrage ist, ob die andere Person bereit ist, daraus etwas Eindeutiges zu machen.',
      ],
      AppLanguage.en: [
        'As long as nobody names what this is, it stays exactly that: close enough to hold you, open enough to avoid a decision. Naming is what separates hope from reality.',
        'The key question is not whether something exists between you. The key question is whether the other person is willing to make it into something definite.',
      ],
    },
    SubPattern.projection_bias: {
      AppLanguage.de: [
        'Der entscheidende Teil liegt nicht mehr zwischen euch, sondern in dem, was in dir noch weiterläuft. Solange das Ende innerlich nicht sauber schließt, bleibt auch die Person größer als sie heute noch ist.',
        'Was jetzt gelöst werden muss ist nicht dieselbe Beziehung wie früher, sondern der offene Rest davon. Genau daran hängst du mehr als an der gegenwärtigen Realität.',
      ],
      AppLanguage.en: [
        'The decisive part is no longer between you, but in what is still running inside you. As long as the ending does not close cleanly internally, the person stays larger than they really are today.',
        'What now has to be resolved is not the same relationship as before but the unfinished residue of it. That is what you are more attached to than the present reality.',
      ],
    },
    SubPattern.silent_drift: {
      AppLanguage.de: [
        'Diese Beziehung ist nicht vorbei - aber sie läuft nicht mehr von selbst. Was sie jetzt braucht ist eine bewusste Entscheidung füreinander, nicht noch mehr Routine.',
        'Solange schwierige Dinge unausgesprochen bleiben, trägt euch eher Gewohnheit als Nähe. Entscheidend ist nicht Ruhe, sondern ob ihr wieder ehrlich aufeinander zugeht.',
      ],
      AppLanguage.en: [
        'This relationship is not over, but it is no longer running on its own. What it needs now is a deliberate choice for each other, not more routine.',
        'As long as difficult things stay unspoken, habit carries more of this than closeness does. What matters is not calm but whether you move toward each other honestly again.',
      ],
    },
    SubPattern.generic_misalignment: {
      AppLanguage.de: [
        'Solange eine Seite mehr wartet, mehr denkt und mehr daraus macht als die andere, bleibt das hier ungleich. Entscheidend ist nicht Intensität, sondern ob die andere Seite dieselbe Konsequenz zieht.',
        'Was hier fehlt ist nicht noch mehr Offenheit, sondern ein Verhalten, das eindeutig genug wird. Erst dann zeigt sich, ob ihr wirklich am selben Punkt steht.',
      ],
      AppLanguage.en: [
        'As long as one side waits more, thinks more, and makes more of this than the other, it stays uneven. What matters is not intensity but whether the other side draws the same consequence from it.',
        'What is missing here is not more openness but behavior that becomes clear enough. Only then does it become visible whether you are actually standing in the same place.',
      ],
    },

    SubPattern.abandoned: {
      AppLanguage.de: [
        'Was jetzt gel?st werden muss liegt nicht zwischen euch ? es liegt in dir. Nicht weil du schuld bist, sondern weil du derjenige bist der weiterarbeiten muss. Das Ende war nicht deine Wahl. Aber wie du damit weiterlebst ist es.',
        'Die offene Frage ist nicht ob die andere Person zur?ckkommt. Die offene Frage ist wann du aufh?rst dein Wohlbefinden davon abh?ngig zu machen. Das ist der einzige Teil dieser Situation den du wirklich kontrollieren kannst.',
      ],
      AppLanguage.en: [
        'What now has to be resolved does not lie between you ? it lies inside you. Not because you are at fault, but because you are the one who has to keep working. The ending was not your choice. But how you live with it is.',
        'The open question is not whether the other person comes back. The open question is when you stop making your wellbeing dependent on that. That is the only part of this situation you can actually control.',
      ],
    },
    SubPattern.mutual_dissolution: {
      AppLanguage.de: [
        'Du hast eine Entscheidung getroffen. Jetzt kommt der schwerere Teil: mit ihr zu leben ohne sie st?ndig neu zu bewerten. Zweifel sind kein Auftrag zur R?ckkehr ? sie sind der normale Preis f?r eine Entscheidung die etwas bedeutet hat.',
        'Die Schl?sselfrage ist nicht ob die Entscheidung richtig war. Die Schl?sselfrage ist ob du bereit bist ihr zu vertrauen ? auch ohne die Gewissheit die du dir w?nschst. Irgendwann muss aus einer Entscheidung eine Haltung werden.',
      ],
      AppLanguage.en: [
        'You made a decision. Now comes the harder part: living with it without constantly re-evaluating it. Doubt is not an instruction to return ? it is the normal price of a decision that meant something.',
        'The key question is not whether the decision was right. The key question is whether you are ready to trust it ? even without the certainty you wish you had. At some point a decision has to become a position.',
      ],
    },
    SubPattern.high_tension_relationship: {
      AppLanguage.de: [
        'Diese Beziehung ist nicht vorbei ? aber sie braucht mehr als guten Willen. Was sie braucht ist ein direktes Gespr?ch ?ber das Thema das unter den Konflikten liegt. Nicht ?ber den letzten Streit, sondern ?ber das was ihn immer wieder ausl?st.',
        'Entscheidend ist nicht ob ihr euch liebt oder ob ihr gut zusammenpasst. Entscheidend ist ob ihr bereit seid das Kernthema anzusprechen ? auch wenn es unbequem ist. Ohne diesen Schritt bleibt alles andere Symptombehandlung.',
      ],
      AppLanguage.en: [
        'This relationship is not over ? but it needs more than goodwill. What it needs is a direct conversation about the topic that lies beneath the conflicts. Not about the last argument, but about what keeps triggering it.',
        'What matters is not whether you love each other or whether you are well matched. What matters is whether you are willing to address the core topic ? even when it is uncomfortable. Without that step everything else is treating symptoms.',
      ],
    },

  };
}
