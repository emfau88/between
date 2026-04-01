import '../../scanner/domain/relationship_type.dart';
import 'locked_teaser_item.dart';
import 'signal_profile.dart';

class LockedTeaserItemsGenerator {
  const LockedTeaserItemsGenerator();

  List<LockedTeaserItem> generate({
    required SignalProfile profile,
    required String languageCode,
    required RelationshipType relationshipType,
  }) {
    final items = <LockedTeaserItem>[
      _coreDynamicItem(
        languageCode: languageCode,
        relationshipType: relationshipType,
      ),
    ];

    _addIfMissing(
      items,
      _relationshipSpecificItem(
        languageCode: languageCode,
        relationshipType: relationshipType,
      ),
    );
    _addIfMissing(items, _pressureItem(profile: profile, languageCode: languageCode));
    _addIfMissing(items, _outlookItem(profile: profile, languageCode: languageCode));

    if (profile.tension >= 70 && profile.imbalance >= 60) {
      _addIfMissing(items, _guidanceItem(languageCode: languageCode));
    }

    return items;
  }

  void _addIfMissing(List<LockedTeaserItem> items, LockedTeaserItem item) {
    if (items.any((existing) => existing.id == item.id)) {
      return;
    }

    items.add(item);
  }

  LockedTeaserItem _coreDynamicItem({
    required String languageCode,
    required RelationshipType relationshipType,
  }) {
    if (languageCode == 'de') {
      return LockedTeaserItem(
        id: 'core_dynamic',
        title: 'Was das hier wirklich antreibt',
        previewText: switch (relationshipType) {
          RelationshipType.crush =>
            'Hier liegt die tiefere Lesart dazu, ob du auf echte Gegenseitigkeit reagierst oder vor allem auf Hoffnung.',
          RelationshipType.talkingStage =>
            'Hier wird sichtbar, ob sich echtes Interesse aufbaut oder ob du gerade mehr hineinliest als schon traegt.',
          RelationshipType.situationship =>
            'Hier steckt die eigentliche Dynamik dahinter: was euch haelt und warum es trotzdem nicht klar wird.',
          RelationshipType.breakupEx =>
            'Hier zeigt sich, ob dich noch die Person haelt oder vor allem das, was nicht sauber zu Ende gegangen ist.',
          RelationshipType.relationship =>
            'Hier liegt die tiefere Lesart dazu, was eure Verbindung noch traegt und was sie im Stillen belastet.',
          _ =>
            'Hier wird sichtbar, was diese Situation emotional wirklich antreibt und warum sie dich nicht loslaesst.',
        },
        premiumTargetKey: 'core_dynamic',
      );
    }

    return LockedTeaserItem(
      id: 'core_dynamic',
      title: 'What is really driving this',
      previewText: switch (relationshipType) {
        RelationshipType.crush =>
          'This is the deeper read on whether you are reacting to something mutual or mostly to hope.',
        RelationshipType.talkingStage =>
          'This is where it becomes clearer whether real interest is building here or whether you are carrying more of it alone.',
        RelationshipType.situationship =>
          'This is the deeper pattern behind what keeps this close, but still keeps it unclear.',
        RelationshipType.breakupEx =>
          'This is the part that shows whether you are still attached to the person or mostly to the unfinished ending.',
        RelationshipType.relationship =>
          'This is the deeper read on what is still holding this together and what is quietly wearing it down.',
        _ =>
          'This is where you see what is really driving the situation and why it still has a grip on you.',
      },
      premiumTargetKey: 'core_dynamic',
    );
  }

  LockedTeaserItem _relationshipSpecificItem({
    required String languageCode,
    required RelationshipType relationshipType,
  }) {
    if (languageCode == 'de') {
      return switch (relationshipType) {
        RelationshipType.crush => const LockedTeaserItem(
          id: 'mutuality',
          title: 'Ob da wirklich etwas zurueckkommt',
          previewText:
              'Hier zeigt sich, ob diese Anziehung schon auf beiden Seiten wirkt oder ob du gerade vor allem auf kleine Signale reagierst.',
          premiumTargetKey: 'attraction_glue',
        ),
        RelationshipType.talkingStage => const LockedTeaserItem(
          id: 'signal_pattern',
          title: 'Wie belastbar die Signale wirklich sind',
          previewText:
              'Hier wird klarer, welche Signale tragen und ab welchem Punkt weiteres Warten dich eher festhaelt als weiterbringt.',
          premiumTargetKey: 'friction',
        ),
        RelationshipType.situationship => const LockedTeaserItem(
          id: 'naming_pattern',
          title: 'Warum es unklar bleibt',
          previewText:
              'Hier steckt die Lesart dazu, was dieses Dazwischen stabilisiert und warum die Klarheit trotzdem ausbleibt.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        RelationshipType.breakupEx => const LockedTeaserItem(
          id: 'unfinished_ending',
          title: 'Was nach dem Ende offen geblieben ist',
          previewText:
              'Hier wird sichtbar, ob noch Gefuehle nachziehen, ein Konflikt offen ist oder ob gerade nur die Trennung nachhallt.',
          premiumTargetKey: 'friction',
        ),
        RelationshipType.relationship => const LockedTeaserItem(
          id: 'stability_shift',
          title: 'Was sich wirklich verschoben hat',
          previewText:
              'Hier liegt die Lesart dazu, ob ihr noch in dieselbe Richtung schaut oder ob etwas laenger schon auseinanderdriftet.',
          premiumTargetKey: 'hidden_imbalance',
        ),
        _ => const LockedTeaserItem(
          id: 'emotional_pattern',
          title: 'Was das mit dir macht',
          previewText:
              'Hier wird deutlicher, warum dich diese Situation emotional bindet und was dich darin festhaelt.',
          premiumTargetKey: 'core_dynamic',
        ),
      };
    }

    return switch (relationshipType) {
      RelationshipType.crush => const LockedTeaserItem(
        id: 'mutuality',
        title: 'Whether anything is really coming back',
        previewText:
            'This is where it becomes clearer whether the pull is mutual already or whether you are reacting mostly to small signs.',
        premiumTargetKey: 'attraction_glue',
      ),
      RelationshipType.talkingStage => const LockedTeaserItem(
        id: 'signal_pattern',
        title: 'How solid the signals really are',
        previewText:
            'This shows which signals are real and where waiting starts keeping you stuck more than it helps.',
        premiumTargetKey: 'friction',
      ),
      RelationshipType.situationship => const LockedTeaserItem(
        id: 'naming_pattern',
        title: 'Why this keeps staying unclear',
        previewText:
            'This is the read on what keeps this in-between dynamic stable and why clarity still does not happen.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      RelationshipType.breakupEx => const LockedTeaserItem(
        id: 'unfinished_ending',
        title: 'What the ending left open',
        previewText:
            'This is where you see whether feelings are still active, conflict is still open, or the ending is still echoing.',
        premiumTargetKey: 'friction',
      ),
      RelationshipType.relationship => const LockedTeaserItem(
        id: 'stability_shift',
        title: 'What has actually shifted',
        previewText:
            'This is the read on whether you are still moving in the same direction or whether something has been drifting for longer.',
        premiumTargetKey: 'hidden_imbalance',
      ),
      _ => const LockedTeaserItem(
        id: 'emotional_pattern',
        title: 'What this is doing to you',
        previewText:
            'This makes it clearer why this situation has such a hold on you and what keeps pulling you back in.',
        premiumTargetKey: 'core_dynamic',
      ),
    };
  }

  LockedTeaserItem _pressureItem({
    required SignalProfile profile,
    required String languageCode,
  }) {
    if (profile.imbalance >= 60) {
      return languageCode == 'de'
          ? const LockedTeaserItem(
              id: 'hidden_imbalance',
              title: 'Wo das Gewicht gerade falsch liegt',
              previewText:
                  'Hier steckt die tiefere Lesart dazu, wer mehr traegt, mehr wartet oder emotional mehr verliert als die andere Seite.',
              premiumTargetKey: 'hidden_imbalance',
            )
          : const LockedTeaserItem(
              id: 'hidden_imbalance',
              title: 'Where the balance is off',
              previewText:
                  'This is the deeper read on who is carrying more, waiting more, or losing more emotionally right now.',
              premiumTargetKey: 'hidden_imbalance',
            );
    }

    if (profile.trustFriction >= 60 || profile.tension >= 65) {
      return languageCode == 'de'
          ? const LockedTeaserItem(
              id: 'friction_pattern',
              title: 'Was das hier stoert',
              previewText:
                  'Hier wird klarer, was euch bremst, verunsichert oder immer wieder in dieselbe Reibung zurueckschiebt.',
              premiumTargetKey: 'friction',
            )
          : const LockedTeaserItem(
              id: 'friction_pattern',
              title: 'What keeps throwing this off',
              previewText:
                  'This shows what keeps slowing things down, creating doubt, or pulling the situation back into friction.',
              premiumTargetKey: 'friction',
            );
    }

    return languageCode == 'de'
        ? const LockedTeaserItem(
            id: 'attraction_glue',
            title: 'Was euch weiter zieht',
            previewText:
                'Hier liegt die Lesart dazu, warum sich das noch offen anfuehlt und was euch trotz allem weiter zueinander zieht.',
            premiumTargetKey: 'attraction_glue',
          )
        : const LockedTeaserItem(
            id: 'attraction_glue',
            title: 'What still pulls here',
            previewText:
                'This is the read on why it still feels open and what keeps pulling you back toward each other.',
            premiumTargetKey: 'attraction_glue',
          );
  }

  LockedTeaserItem _outlookItem({
    required SignalProfile profile,
    required String languageCode,
  }) {
    if (profile.futurePull >= 70) {
      return languageCode == 'de'
          ? const LockedTeaserItem(
              id: 'next_step',
              title: 'Woran es als Naechstes haengt',
              previewText:
                  'Hier wird sichtbar, was diese Situation nach vorne bringen koennte und was sie stattdessen wieder festhalten duerfte.',
              premiumTargetKey: 'timing_outlook',
            )
          : const LockedTeaserItem(
              id: 'next_step',
              title: 'What the next step depends on',
              previewText:
                  'This is where you see what could move things forward next and what is more likely to keep them stuck.',
              premiumTargetKey: 'timing_outlook',
            );
    }

    return languageCode == 'de'
        ? const LockedTeaserItem(
            id: 'timing',
            title: 'Warum der Moment gerade nicht klar ist',
            previewText:
                'Hier liegt die Lesart dazu, ob sich etwas noch entwickeln kann oder ob das Timing dir gerade nur Hoffnung offenhaelt.',
            premiumTargetKey: 'timing_outlook',
          )
        : const LockedTeaserItem(
            id: 'timing',
            title: 'Why the timing is not clear yet',
            previewText:
                'This is the read on whether something can still develop here or whether timing is just keeping hope open.',
            premiumTargetKey: 'timing_outlook',
          );
  }

  LockedTeaserItem _guidanceItem({required String languageCode}) {
    return languageCode == 'de'
        ? const LockedTeaserItem(
            id: 'guidance',
            title: 'Was du daraus jetzt machen kannst',
            previewText:
                'Hier wird es konkret: worauf du achten solltest, wo du klarer werden musst und was dich sonst in der Schleife haelt.',
            premiumTargetKey: 'guidance',
          )
        : const LockedTeaserItem(
            id: 'guidance',
            title: 'What you can do with this now',
            previewText:
                'This is where it turns practical: what to watch, where to get clearer, and what will keep you looping otherwise.',
            premiumTargetKey: 'guidance',
          );
  }
}
