import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class AttractionGlueGenerator {
  const AttractionGlueGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final strongGlue =
        profile.attractionBand.index >= SignalScoreBand.active.index &&
        profile.futurePullBand.index >= SignalScoreBand.active.index;

    return PremiumInsightSection(
      title: languageCode == 'de'
          ? 'Was euch zusammenzieht'
          : 'What pulls you together',
      body: languageCode == 'de'
          ? _deBody(relationshipType: relationshipType, strongGlue: strongGlue)
          : _enBody(relationshipType: relationshipType, strongGlue: strongGlue),
    );
  }

  RelationshipType _normalizedType(RelationshipType? relationshipType) {
    switch (relationshipType) {
      case RelationshipType.dating:
        return RelationshipType.talkingStage;
      case null:
        return RelationshipType.undefined;
      case final type:
        return type;
    }
  }

  String _deBody({
    required RelationshipType relationshipType,
    required bool strongGlue,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return strongGlue
            ? 'Was dich haelt ist nicht nur er. Es ist die Version von ihm die du in den Momenten siehst wo er anders wirkt als sonst. Diese Momente sind selten genug um besonders zu wirken - und haeufig genug um Hoffnung zu halten.'
            : 'Die Anziehung ist echt. Aber ein Teil davon kommt aus der Offenheit der Situation - daraus dass noch nichts entschieden ist. Offene Moeglichkeiten fuehlen sich oft staerker an als sie sind.';
      case RelationshipType.talkingStage:
        return strongGlue
            ? 'Was dich haelt ist nicht nur er - es ist der Kontrast. Die Momente wo er engaged war haben eine Erwartung gesetzt. Seitdem misst du die Gegenwart an diesem Standard.'
            : 'Die Verbindung fuehlt sich bedeutsam an weil du in sie investiert hast. Aber Investition erzeugt Bindung - auch wenn der Gegenwert nicht klar ist.';
      case RelationshipType.situationship:
        return strongGlue
            ? 'Was dich haelt ist nicht nur er. Es ist die Moeglichkeit. Solange nichts definiert ist, kann es noch werden was du dir vorstellst. Diese Offenheit ist der eigentliche Haken.'
            : 'Die Naehe die ihr habt fuehlt sich echt an - weil sie es ist. Aber echte Naehe und geklaerte Absicht sind zwei verschiedene Dinge. Das eine schliesst das andere nicht ein.';
      case RelationshipType.breakupEx:
        return strongGlue
            ? 'Was dich haelt ist nicht nur er. Es ist das unfertige Ende. Der Schmerz selbst haelt die Verbindung aktiv - nicht nur das was vorher war. Du haengst an dem was nie abgeschlossen wurde.'
            : 'Du haeltst an der Version von ihm fest die du am besten kanntest. Aber Menschen zeigen sich am Anfang anders als spaeter. Was du vermisst ist moeglicherweise eine Phase - nicht die Person.';
      case RelationshipType.relationship:
        return strongGlue
            ? 'Was euch noch zusammenhaelt ist nicht nur Liebe - es ist auch Geschichte. Gemeinsame Zeit erzeugt Bindung auch dann wenn die aktive Wahl fuereinander schwaecher geworden ist.'
            : 'Die Verbindung fuehlt sich vertraut an - weil sie es ist. Aber Vertrautheit und Naehe sind nicht dasselbe. Vertrautheit kann bleiben auch wenn echte Verbundenheit weniger wird.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return strongGlue
            ? 'Was dich haelt ist nicht nur die Person selbst, sondern auch die Vorstellung davon was daraus noch werden koennte. Genau diese offene Zukunft bindet emotional.'
            : 'Die Verbindung fuehlt sich bedeutungsvoll an, weil noch nichts entschieden ist. Offenheit kann emotional staerker wirken als echte Gegenseitigkeit.';
    }
  }

  String _enBody({
    required RelationshipType relationshipType,
    required bool strongGlue,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return strongGlue
            ? 'What keeps you hooked is not just him. It is the version of him you catch in those moments when he feels different from usual. Those moments are rare enough to feel special and frequent enough to keep hope alive.'
            : 'The attraction is real. But part of it comes from how open the situation still is, from the fact that nothing has been decided yet. Open possibilities often feel stronger than they are.';
      case RelationshipType.talkingStage:
        return strongGlue
            ? 'What keeps you hooked is not just him, it is the contrast. The moments when he was fully engaged set a standard. Since then, you have been measuring the present against it.'
            : 'The connection feels meaningful because you have invested in it. But investment creates attachment, even when the return is still unclear.';
      case RelationshipType.situationship:
        return strongGlue
            ? 'What keeps you hooked is not just him. It is the possibility. As long as nothing is defined, it can still become what you imagine. That openness is the real hook.'
            : 'The closeness you have feels real because it is. But real closeness and clarified intention are two different things. One does not guarantee the other.';
      case RelationshipType.breakupEx:
        return strongGlue
            ? 'What keeps you hooked is not just him. It is the unfinished ending. The pain itself is keeping the connection active, not only what existed before. You are attached to what never fully closed.'
            : 'You are holding onto the version of him you knew best. But people show up differently at the beginning than they do later. What you miss may be a phase, not the person.';
      case RelationshipType.relationship:
        return strongGlue
            ? 'What is still holding you together is not only love, it is also history. Shared time creates attachment even when the active choice for each other has weakened.'
            : 'The connection feels familiar because it is. But familiarity and closeness are not the same thing. Familiarity can stay even when real closeness fades.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return strongGlue
            ? 'What keeps you hooked is not just the person but the idea of what this could still become. That open future is doing part of the emotional work.'
            : 'The connection feels meaningful because nothing has been decided yet. Openness can feel more powerful than actual mutuality.';
    }
  }
}
