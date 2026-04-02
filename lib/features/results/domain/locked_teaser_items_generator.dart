import '../../scanner/domain/relationship_type.dart';
import 'locked_teaser_item.dart';
import 'signal_profile.dart';
import 'text/app_language.dart';

class LockedTeaserItemsGenerator {
  const LockedTeaserItemsGenerator();

  List<LockedTeaserItem> generate({
    required SignalProfile profile,
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    final normalizedType = _normalizedType(relationshipType);
    final items = <LockedTeaserItem>[
      _coreDynamicItem(
        language: language,
        relationshipType: normalizedType,
      ),
    ];

    _addIfMissing(
      items,
      _relationshipSpecificItem(
        language: language,
        relationshipType: normalizedType,
      ),
    );
    _addIfMissing(
      items,
      _pressureItem(language: language, relationshipType: normalizedType),
    );
    _addIfMissing(
      items,
      _outlookItem(language: language, relationshipType: normalizedType),
    );

    if (profile.tension >= 70 && profile.imbalance >= 60) {
      _addIfMissing(
        items,
        _guidanceItem(
          language: language,
          relationshipType: normalizedType,
        ),
      );
    }

    return items;
  }

  RelationshipType _normalizedType(RelationshipType relationshipType) {
    if (relationshipType == RelationshipType.dating) {
      return RelationshipType.talkingStage;
    }

    return relationshipType;
  }

  void _addIfMissing(List<LockedTeaserItem> items, LockedTeaserItem item) {
    if (items.any((existing) => existing.id == item.id)) {
      return;
    }

    items.add(item);
  }

  LockedTeaserItem _coreDynamicItem({
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    if (language == AppLanguage.de) {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Ob dein Gegenueber dich anders behandelt als andere - oder ob du das hineinliest',
          previewText:
              'Hier wird aufgeloest, ob das Verhalten dir gegenueber wirklich aus dem Muster faellt - oder ob gerade Hoffnung aus kleinen Unterschieden mehr macht als da ist.',
          premiumTargetKey: 'core_dynamic',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Ob dieses Niveau an Investition bereits das Maximum ist',
          previewText:
              'Hier zeigt sich, ob du auf spaeteren Einsatz hoffst - obwohl das aktuelle Niveau vielleicht schon alles ist was die Person geben will.',
          premiumTargetKey: 'core_dynamic',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Wer mehr verlieren wuerde wenn ihr es benennt',
          previewText:
              'Hier wird sichtbar, fuer wen Klarheit wirklich ein Risiko waere - und wer vom Zwischenzustand staerker profitiert.',
          premiumTargetKey: 'core_dynamic',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Ob du an der Person haengst - oder an dem was nie abgeschlossen wurde',
          previewText:
              'Hier trennt sich, ob die Bindung noch an der Person haengt oder an dem offenen Ende das in dir weiterlaeuft.',
          premiumTargetKey: 'core_dynamic',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Welcher von euch sich mehr veraendert hat',
          previewText:
              'Hier wird klarer, ob ihr euch gemeinsam verschoben habt oder ob einer von euch laenger schon in einer anderen Beziehung lebt als der andere.',
          premiumTargetKey: 'core_dynamic',
        ),
        _ => const LockedTeaserItem(
          id: 'core_dynamic',
          title: 'Was hier offen bleibt obwohl es wie Fortschritt wirkt',
          previewText:
              'Hier zeigt sich, ob die Situation wirklich Richtung aufbaut oder nur offen bleibt weil niemand sie klar fuehrt.',
          premiumTargetKey: 'core_dynamic',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Whether the person treats you differently from others - or whether you are reading that in',
        previewText:
            'This shows whether the behavior toward you really stands out from the pattern - or whether hope is turning small differences into more than they are.',
        premiumTargetKey: 'core_dynamic',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Whether this current level of investment is already the maximum',
        previewText:
            'This shows whether you are waiting for more effort later even though the current level may already be all the person intends to give.',
        premiumTargetKey: 'core_dynamic',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Who would lose more if you actually named this',
        previewText:
            'This reveals for whom clarity would really be a risk - and who benefits more from keeping it in-between.',
        premiumTargetKey: 'core_dynamic',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Whether you are attached to the person - or to what never got finished',
        previewText:
            'This separates whether the bond still centers on the person or on the unfinished ending still running inside you.',
        premiumTargetKey: 'core_dynamic',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Which of you has changed more',
        previewText:
            'This makes it clearer whether you shifted together or whether one of you has been living in a different relationship for longer than the other realizes.',
        premiumTargetKey: 'core_dynamic',
      ),
      _ => const LockedTeaserItem(
        id: 'core_dynamic',
        title: 'What stays unresolved here even though it looks like progress',
        previewText:
            'This shows whether the situation is actually building direction or simply staying open because nobody is clearly leading it.',
        premiumTargetKey: 'core_dynamic',
      ),
    };
  }

  LockedTeaserItem _relationshipSpecificItem({
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    if (language == AppLanguage.de) {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'mutuality',
          title: 'Was passiert wenn du aufhoerst den ersten Schritt zu machen',
          previewText:
              'Hier wird sichtbar, ob ueberhaupt etwas von der anderen Seite zurueckkommt wenn du den Kontakt nicht mehr innerlich oder aeusserlich anschiebst.',
          premiumTargetKey: 'attraction_glue',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'signal_pattern',
          title: 'Was passiert wenn du eine Woche lang nicht initiierst',
          previewText:
              'Hier liegt die fehlende Wahrheit: ob diese Sache ohne deinen Einsatz ueberhaupt eigenen Zug entwickelt oder einfach still faellt.',
          premiumTargetKey: 'attraction_glue',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'naming_pattern',
          title: 'Was die Person vermeidet wenn Klarheit vermieden wird',
          previewText:
              'Hier zeigt sich, welche konkrete Festlegung gerade umgangen wird - und welchen Vorteil das Dazwischen weiterhin gibt.',
          premiumTargetKey: 'friction',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'unfinished_ending',
          title: 'Was am Ende offen geblieben ist - und ob das geschlossen werden kann',
          previewText:
              'Hier wird sichtbar, ob es ein echter offener Punkt ist oder ob dein Kopf versucht eine Rueckkehr zur Loesung fuer etwas zu machen das anders verarbeitet werden muss.',
          premiumTargetKey: 'friction',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'stability_shift',
          title: 'Was ihr beide nicht ansprecht - und warum',
          previewText:
              'Hier zeigt sich, welches Thema laenger schon zwischen euch steht und warum es immer wieder ausgespart wird obwohl genau dort der Druck sitzt.',
          premiumTargetKey: 'friction',
        ),
        _ => const LockedTeaserItem(
          id: 'emotional_pattern',
          title: 'Was dir hier wie Hoffnung vorkommt obwohl es Stillstand ist',
          previewText:
              'Hier wird klarer, welcher Teil sich nach Potenzial anfuehlt obwohl er vielleicht nur offene Entscheidungslosigkeit ist.',
          premiumTargetKey: 'attraction_glue',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'mutuality',
        title: 'What happens if you stop making the first move',
        previewText:
            'This shows whether anything actually comes back from the other side once you stop pushing contact internally or externally.',
        premiumTargetKey: 'attraction_glue',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'signal_pattern',
        title: 'What happens if you do not initiate for a week',
        previewText:
            'This points to the missing truth: whether this develops any pull of its own without your effort or simply goes quiet.',
        premiumTargetKey: 'attraction_glue',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'naming_pattern',
        title: 'What the person is avoiding when clarity keeps getting avoided',
        previewText:
            'This shows which concrete commitment is being avoided right now and what benefit the in-between still keeps providing.',
        premiumTargetKey: 'friction',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'unfinished_ending',
        title: 'What the ending left open - and whether it can actually be closed',
        previewText:
            'This shows whether there is a truly open point here or whether your mind is turning return into a solution for something that needs a different kind of processing.',
        premiumTargetKey: 'friction',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'stability_shift',
        title: 'What neither of you is saying out loud - and why',
        previewText:
            'This shows which issue has been sitting between you for longer and why it keeps being avoided even though that is where the pressure really sits.',
        premiumTargetKey: 'friction',
      ),
      _ => const LockedTeaserItem(
        id: 'emotional_pattern',
        title: 'What feels like hope here even though it may be standstill',
        previewText:
            'This clarifies which part feels like potential even though it may just be open-ended indecision.',
        premiumTargetKey: 'attraction_glue',
      ),
    };
  }

  LockedTeaserItem _pressureItem({
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    if (language == AppLanguage.de) {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Wer hier mehr investiert - und was das bedeutet',
          previewText:
              'Hier wird sichtbar, wer die eigentliche emotionale Arbeit traegt - und warum genau diese Schieflage den Kontakt fuer dich groesser macht als fuer dein Gegenueber.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Ob du Antworten als Interesse liest - oder ob es das ist',
          previewText:
              'Hier trennt sich, ob du echtes Investieren siehst oder vor allem Reaktion auf deine Initiative als Interesse deutest.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Ob du bleibst weil du hoffst oder weil du weisst',
          previewText:
              'Hier wird klarer, ob dich reale Gegenseitigkeit haelt - oder ob du auf eine Version wartest die bisher nur moeglich, aber nicht bestaetigt ist.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Ob eine Rueckkehr das loesen wuerde was dich gerade haelt',
          previewText:
              'Hier zeigt sich, ob du wirklich ihn zurueckwillst - oder ob du vor allem ein Gefuehl von unvollstaendiger Geschichte beenden moechtest.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Ob die Beziehung noch aktiv gewaehlt wird oder laeuft weil sie laeuft',
          previewText:
              'Hier wird sichtbar, ob ihr beide noch bewusst investiert oder ob Gewohnheit bereits mehr traegt als echte Entscheidung fuereinander.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        _ => const LockedTeaserItem(
          id: 'hidden_imbalance',
          title: 'Wer hier den emotionalen Preis bereits zahlt',
          previewText:
              'Hier zeigt sich, wer mehr wartet, mehr interpretiert und mehr Risiko traegt waehrend die andere Seite beweglicher bleibt.',
          premiumTargetKey: 'hidden_imbalance',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Who is investing more here - and what that means',
        previewText:
            'This shows who is carrying the real emotional work here and why that imbalance makes the contact feel bigger to you than it does to the other person.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Whether you are reading replies as interest - or whether they really are',
        previewText:
            'This separates real investment from simple reaction to your initiative.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Whether you stay because you hope - or because you know',
        previewText:
            'This clarifies whether real mutuality is keeping you here or whether you are waiting on a version that is still only possible, not confirmed.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Whether getting back together would solve what is holding you now',
        previewText:
            'This shows whether you truly want the person back or whether you mostly want an unfinished story to stop feeling unfinished.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Whether the relationship is still being actively chosen - or just continuing',
        previewText:
            'This shows whether both of you are still deliberately investing or whether habit is now carrying more than actual choice.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      _ => const LockedTeaserItem(
        id: 'hidden_imbalance',
        title: 'Who is already paying the emotional cost here',
        previewText:
            'This shows who is waiting more, interpreting more, and carrying more risk while the other side stays freer to move.',
        premiumTargetKey: 'hidden_imbalance',
      ),
    };
  }

  LockedTeaserItem _outlookItem({
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    if (language == AppLanguage.de) {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'timing',
          title: 'Ob dieses Verhalten ein Muster ist das die Person mit mehreren zeigt',
          previewText:
              'Hier wird sichtbar, ob du auf etwas reagierst das wirklich zwischen euch entsteht - oder auf ein Verhalten das auch anderswo gleich aussehen wuerde.',
          premiumTargetKey: 'timing_outlook',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'timing',
          title: 'Warum der Rhythmus sich nie stabilisiert',
          previewText:
              'Hier zeigt sich, welcher Mechanismus den Kontakt immer wieder auf ein Niveau zurueckzieht das offen genug bleibt und trotzdem nie sicher wird.',
          premiumTargetKey: 'timing_outlook',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'timing',
          title: 'Was sich aendert wenn du aufhoerst auf Initiative von der anderen Seite zu warten',
          previewText:
              'Hier wird deutlich, ob ueberhaupt eigener Zug uebrig bleibt sobald du den Zwischenzustand nicht mehr mittraegst.',
          premiumTargetKey: 'timing_outlook',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'timing',
          title: 'Was du anders machen wuerdest - und ob das an der Grundkonstellation etwas aendert',
          previewText:
              'Hier wird klarer, ob dein Rueckblick auf echte Einflussstellen zeigt oder ob du Verantwortung fuer etwas uebernimmst das strukturell gar nicht bei dir lag.',
          premiumTargetKey: 'timing_outlook',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'timing',
          title: 'Was passiert wenn das naechste schwierige Gespraech wieder nicht gefuehrt wird',
          previewText:
              'Hier zeigt sich, wie sich das Muster weiterentwickelt wenn Schweigen erneut den Platz einer Entscheidung einnimmt.',
          premiumTargetKey: 'timing_outlook',
        ),
        _ => const LockedTeaserItem(
          id: 'timing',
          title: 'Was passiert wenn niemand den naechsten klaren Schritt macht',
          previewText:
              'Hier wird sichtbar, ob die Situation dann still kippt, offen bleibt oder sich einfach im selben Muster wiederholt.',
          premiumTargetKey: 'timing_outlook',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'timing',
        title: 'Whether this behavior is a pattern the person shows with other people too',
        previewText:
            'This shows whether you are reacting to something that is truly emerging between you or to a pattern that would look similar elsewhere too.',
        premiumTargetKey: 'timing_outlook',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'timing',
        title: 'Why the rhythm never stabilizes',
        previewText:
            'This shows the mechanism that keeps pulling contact back to a level that stays open enough but never becomes secure.',
        premiumTargetKey: 'timing_outlook',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'timing',
        title: 'What changes if you stop waiting for initiative from the other side',
        previewText:
            'This makes it clear whether any pull of its own remains once you stop helping to carry the in-between.',
        premiumTargetKey: 'timing_outlook',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'timing',
        title: 'What you would do differently - and whether that changes the underlying setup',
        previewText:
            'This clarifies whether your hindsight points to real leverage or whether you are taking responsibility for something structural that was never actually yours to fix.',
        premiumTargetKey: 'timing_outlook',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'timing',
        title: 'What happens if the next difficult conversation is avoided again',
        previewText:
            'This shows how the pattern keeps developing if silence once again takes the place of a real decision.',
        premiumTargetKey: 'timing_outlook',
      ),
      _ => const LockedTeaserItem(
        id: 'timing',
        title: 'What happens if nobody makes the next clear move',
        previewText:
            'This shows whether the situation then quietly slips, stays open, or simply repeats the same pattern again.',
        premiumTargetKey: 'timing_outlook',
      ),
    };
  }

  LockedTeaserItem _guidanceItem({
    required AppLanguage language,
    required RelationshipType relationshipType,
  }) {
    if (language == AppLanguage.de) {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was du gerade als Gegenseitigkeit schuetzt obwohl es Hoffnung sein koennte',
          previewText:
              'Hier wird klar, welchen inneren Vorteil dir das Warten noch gibt - und warum genau das dich laenger in dieser Schleife haelt.',
          premiumTargetKey: 'guidance',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was du erlaubst solange du immer wieder weitermachst',
          previewText:
              'Hier zeigt sich, welche Botschaft dein Durchhalten sendet - auch dann, wenn du sie nie offen so sagen wuerdest.',
          premiumTargetKey: 'guidance',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was du ueber diese Naehe glaubst obwohl sie nie geklaert wurde',
          previewText:
              'Hier wird die Fehlinterpretation sichtbar die dich in dieser Naehe haelt obwohl ihre Richtung weiter offen bleibt.',
          premiumTargetKey: 'guidance',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was du noch verarbeitest obwohl du es fuer Liebe haeltst',
          previewText:
              'Hier wird klarer, welcher Teil aus Schmerz, Unterbrechung oder offenem Ende kommt - nicht aus der Person selbst.',
          premiumTargetKey: 'guidance',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was ihr mit Schweigen schuetzt obwohl es euch weiter voneinander entfernt',
          previewText:
              'Hier wird deutlich, welche Illusion von Stabilitaet gerade bewahrt wird und was euch das bereits kostet.',
          premiumTargetKey: 'guidance',
        ),
        _ => const LockedTeaserItem(
          id: 'guidance',
          title: 'Was du hier mit Potenzial verwechselst',
          previewText:
              'Hier wird sichtbar, welche Deutung dich noch festhaelt obwohl das Muster selbst laengst deutlicher ist als die Hoffnung darauf.',
          premiumTargetKey: 'guidance',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'guidance',
        title: 'What you are protecting as mutuality even though it may be hope',
        previewText:
            'This makes it clear which inner payoff the waiting is still giving you and why that keeps you in the loop longer.',
        premiumTargetKey: 'guidance',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'guidance',
        title: 'What you keep allowing as long as you keep carrying this forward',
        previewText:
            'This shows the message your persistence is sending, even if you would never say it that directly.',
        premiumTargetKey: 'guidance',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'guidance',
        title: 'What you believe this closeness means even though it was never clarified',
        previewText:
            'This makes the misreading visible that keeps you attached to the closeness while its direction stays open.',
        premiumTargetKey: 'guidance',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'guidance',
        title: 'What you are still processing even though you are calling it love',
        previewText:
            'This shows which part is coming from pain, interruption, or an unfinished ending rather than from the person himself.',
        premiumTargetKey: 'guidance',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'guidance',
        title: 'What your silence is protecting even though it keeps pushing you further apart',
        previewText:
            'This makes it clearer which illusion of stability is being preserved right now and what it is already costing both of you.',
        premiumTargetKey: 'guidance',
      ),
      _ => const LockedTeaserItem(
        id: 'guidance',
        title: 'What you are confusing with potential here',
        previewText:
            'This shows which interpretation is still keeping you hooked even though the pattern itself is already clearer than the hope around it.',
        premiumTargetKey: 'guidance',
      ),
    };
  }
}
