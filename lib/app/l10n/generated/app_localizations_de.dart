// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Love Insight Scanner';

  @override
  String get homeTitle => 'Love Insight Scanner';

  @override
  String get homeWelcomeTitle =>
      'Starte mit einer Verbindung, die dir noch im Kopf bleibt.';

  @override
  String get homeIntro =>
      'Scanne eine Beziehungsdynamik, rufe spaetere Insights erneut auf und halte den naechsten Schritt emotional klar.';

  @override
  String get homePrimaryCardTitle => 'Erstelle einen neuen Beziehungs-Insight';

  @override
  String get homePrimaryCardBody =>
      'Nutze den naechsten Scan fuer einen Crush, eine Situationship, einen Ex oder eine Person mit gemischten Signalen.';

  @override
  String get homePrimaryCta => 'Neue Verbindung scannen';

  @override
  String get homeSettingsCta => 'Einstellungen oeffnen';

  @override
  String get homeRecentSectionTitle => 'Letzte Insights';

  @override
  String get homeRecentUnlockedLabel => 'Freigeschalteter Report';

  @override
  String get homeRecentLockedLabel => 'Gesperrter Teaser';

  @override
  String get homeHistoryEmptyTitle => 'Noch keine gespeicherten Verbindungen';

  @override
  String get homeHistoryEmptyBody =>
      'Deine letzten Beziehungs-Insights erscheinen hier, sobald du deinen ersten Scan abgeschlossen hast.';

  @override
  String get homeHistoryLoadingLabel => 'Letzte Insights werden geladen...';

  @override
  String get homeHistoryErrorTitle =>
      'Letzte Insights sind gerade nicht verfuegbar';

  @override
  String get homeHistoryErrorBody =>
      'Der Platzhalter-Zustand fuer die History konnte nicht vorbereitet werden. Oeffne die App-Oberflaeche erneut.';

  @override
  String get scanPlaceholderTitle => 'Neuer Scan';

  @override
  String get scanPlaceholderBody =>
      'Der Scan-Input-Flow wird im naechsten Block gebaut. Diese Route ist bereits verbunden, damit die Home-Navigation stabil bleibt.';

  @override
  String get scanScreenTitle => 'Neuer Scan';

  @override
  String get scanScreenIntro =>
      'Fuege die beiden beteiligten Personen hinzu und verfeinere die Verbindung danach mit ein paar optionalen Angaben.';

  @override
  String get scanYourNameLabel => 'Dein Name';

  @override
  String get scanOtherPersonLabel => 'Andere Person';

  @override
  String get scanYourBirthdayLabel => 'Dein Geburtstag (optional)';

  @override
  String get scanOtherBirthdayLabel =>
      'Geburtstag der anderen Person (optional)';

  @override
  String get scanRelationshipTypeLabel => 'Beziehungsstatus';

  @override
  String get scanConcernLabel => 'Was beschaeftigt dich gerade?';

  @override
  String get scanSettingQuestionsLabel => 'Verfeinere deine Verbindung';

  @override
  String get scanOptionalSelectionLabel => 'Falls relevant auswaehlen';

  @override
  String get crushContactFrequencyQuestion => 'Wie viel Kontakt gibt es?';

  @override
  String get crushContactFrequencyNone => 'keiner';

  @override
  String get crushContactFrequencyOccasional => 'gelegentlich';

  @override
  String get crushContactFrequencyRegular => 'regelmaessig';

  @override
  String get crushPersonReactionQuestion =>
      'Wie reagiert die Person wenn ihr euch begegnet?';

  @override
  String get crushPersonReactionNoReaction => 'kaum Reaktion';

  @override
  String get crushPersonReactionFriendlyNeutral => 'freundlich aber neutral';

  @override
  String get crushPersonReactionNoticeablyDifferent =>
      'spuerbar anders als mit anderen';

  @override
  String get crushSignalClarityQuestion => 'Hat die Person ein Signal gegeben?';

  @override
  String get crushSignalClarityNothing => 'nichts erkennbar';

  @override
  String get crushSignalClarityAmbiguous => 'mehrdeutig';

  @override
  String get crushSignalClarityClearlyPositive => 'eindeutig positiv';

  @override
  String get crushBlockadeTypeQuestion => 'Was blockiert dich gerade?';

  @override
  String get crushBlockadeTypeBarelyKnow => 'ich kenne die Person kaum';

  @override
  String get crushBlockadeTypeUnclearStanding =>
      'ich weiss nicht wie sie auf mich steht';

  @override
  String get crushBlockadeTypeSelfHesitation => 'ich traue mich nicht';

  @override
  String get crushSituationDirectionQuestion =>
      'Wie entwickelt sich die Situation gerade?';

  @override
  String get crushSituationDirectionNotMoving => 'gar nicht';

  @override
  String get crushSituationDirectionHardToRead => 'schwer einzuschaetzen';

  @override
  String get crushSituationDirectionSlowlyMoving => 'langsam in Bewegung';

  @override
  String get talkingStageContactInitiativeQuestion =>
      'Von wem geht der Kontakt meistens aus?';

  @override
  String get talkingStageContactInitiativeMostlyMe => 'meistens von mir';

  @override
  String get talkingStageContactInitiativeRoughlyEqual => 'ungefaehr gleich';

  @override
  String get talkingStageContactInitiativeMostlyThem =>
      'meistens von der anderen Person';

  @override
  String get talkingStageInterestQualityQuestion =>
      'Wie fuehlt sich das Interesse gerade an?';

  @override
  String get talkingStageInterestQualityReserved => 'zurueckhaltend';

  @override
  String get talkingStageInterestQualityHardToRead => 'schwer lesbar';

  @override
  String get talkingStageInterestQualityFeelsGenuine => 'echt';

  @override
  String get talkingStageContactConsistencyQuestion =>
      'Wie konstant ist der Kontakt?';

  @override
  String get talkingStageContactConsistencyKeepsBreaking =>
      'er bricht immer wieder ab';

  @override
  String get talkingStageContactConsistencyComesInWaves => 'er kommt in Wellen';

  @override
  String get talkingStageContactConsistencyStable => 'er ist stabil';

  @override
  String get talkingStageBlockadeQuestion =>
      'Was macht diese Dynamik gerade unklar?';

  @override
  String get talkingStageBlockadeTooLittleKnowledge =>
      'wir wissen noch zu wenig voneinander';

  @override
  String get talkingStageBlockadeOneKeepsDistance =>
      'eine Person haelt Distanz';

  @override
  String get talkingStageBlockadeUnclearIfMutual =>
      'ich weiss nicht ob es gegenseitig ist';

  @override
  String get talkingStageDirectionQuestion =>
      'Wohin entwickelt sich das gerade?';

  @override
  String get talkingStageDirectionStagnating => 'es stagniert';

  @override
  String get talkingStageDirectionHardToRead => 'schwer zu lesen';

  @override
  String get talkingStageDirectionMovingForward => 'es geht voran';

  @override
  String get situationshipClarityQuestion =>
      'Wie klar ist benannt was das zwischen euch ist?';

  @override
  String get situationshipClarityNeverSpoken =>
      'wir haben nie darueber gesprochen';

  @override
  String get situationshipClarityHintedNotNamed =>
      'es wurde angedeutet aber nie benannt';

  @override
  String get situationshipClarityBothKnow => 'wir wissen beide was es ist';

  @override
  String get situationshipCommitmentAvoidanceQuestion =>
      'Wer vermeidet Commitment mehr?';

  @override
  String get situationshipCommitmentAvoidanceThemMore =>
      'eher die andere Person';

  @override
  String get situationshipCommitmentAvoidanceBothAvoiding => 'wir beide';

  @override
  String get situationshipCommitmentAvoidanceMeMore => 'eher ich';

  @override
  String get situationshipEmotionalBalanceQuestion =>
      'Wer investiert emotional mehr?';

  @override
  String get situationshipEmotionalBalanceIInvestMore => 'ich investiere mehr';

  @override
  String get situationshipEmotionalBalanceRoughlyEqual => 'ungefaehr gleich';

  @override
  String get situationshipEmotionalBalanceTheyInvestMore =>
      'die andere Person investiert mehr';

  @override
  String get situationshipStayReasonQuestion =>
      'Warum bleibst du noch in dieser Dynamik?';

  @override
  String get situationshipStayReasonConnectionFeelsReal =>
      'weil sich die Verbindung echt anfuehlt';

  @override
  String get situationshipStayReasonFearOfLosingIt =>
      'weil ich Angst habe sie zu verlieren';

  @override
  String get situationshipStayReasonHopingItSelfResolves =>
      'weil ich hoffe dass es sich von selbst loest';

  @override
  String get situationshipDirectionQuestion =>
      'Wie bewegt sich diese Situationship gerade?';

  @override
  String get situationshipDirectionGoingInCircles => 'sie dreht sich im Kreis';

  @override
  String get situationshipDirectionHardToGrasp => 'sie ist schwer greifbar';

  @override
  String get situationshipDirectionSlowlyMoving => 'sie bewegt sich langsam';

  @override
  String get breakupInitiativeQuestion => 'Wer hat die Verbindung beendet?';

  @override
  String get breakupInitiativeIEndedIt => 'ich habe es beendet';

  @override
  String get breakupInitiativeMutual => 'es war beidseitig';

  @override
  String get breakupInitiativeTheyEndedIt => 'die andere Person hat es beendet';

  @override
  String get breakupContactQuestion => 'Wie viel Kontakt gibt es jetzt noch?';

  @override
  String get breakupContactNone => 'keinen';

  @override
  String get breakupContactSporadic => 'sporadisch';

  @override
  String get breakupContactRegular => 'regelmaessig';

  @override
  String get breakupUnresolvedQuestion => 'Was fuehlt sich noch ungeloest an?';

  @override
  String get breakupUnresolvedNothingReally => 'eigentlich nichts mehr';

  @override
  String get breakupUnresolvedFeelingsStillThere => 'die Gefuehle sind noch da';

  @override
  String get breakupUnresolvedConcreteConflict =>
      'es gibt einen konkreten Konflikt';

  @override
  String get breakupEmotionalStandQuestion => 'Wo stehst du emotional gerade?';

  @override
  String get breakupEmotionalStandMovingOn => 'ich bewege mich weiter';

  @override
  String get breakupEmotionalStandBackAndForth => 'hin und her';

  @override
  String get breakupEmotionalStandWantItBack => 'ich will es zurueck';

  @override
  String get breakupDirectionQuestion => 'Welche Richtung nimmt das gerade?';

  @override
  String get breakupDirectionBecomingClearer => 'es wird klarer';

  @override
  String get breakupDirectionStaysUnclear => 'es bleibt unklar';

  @override
  String get breakupDirectionPullingMeBack => 'es zieht mich wieder zurueck';

  @override
  String get relationshipChangeQuestion =>
      'Wie hat sich die Beziehung zuletzt veraendert?';

  @override
  String get relationshipChangeStable => 'sie wirkt stabil';

  @override
  String get relationshipChangeDriftedApart => 'wir sind auseinandergerutscht';

  @override
  String get relationshipChangeConcreteTensions =>
      'es gibt konkrete Spannungen';

  @override
  String get relationshipConflictStyleQuestion =>
      'Wie geht ihr mit Konflikten um?';

  @override
  String get relationshipConflictStyleWeAddressIt => 'wir sprechen es an';

  @override
  String get relationshipConflictStyleWeAvoidIt => 'wir vermeiden es eher';

  @override
  String get relationshipConflictStyleEscalatesOrLingers =>
      'es eskaliert oder zieht sich';

  @override
  String get relationshipEmotionalClosenessQuestion =>
      'Wie nah fuehlt ihr euch emotional?';

  @override
  String get relationshipEmotionalClosenessCloseAndConnected =>
      'nah und verbunden';

  @override
  String get relationshipEmotionalClosenessFluctuating => 'schwankend';

  @override
  String get relationshipEmotionalClosenessClearlyDistant => 'klar distanziert';

  @override
  String get relationshipDoubtQuestion =>
      'Was beschreibt deinen aktuellen Zweifel am besten?';

  @override
  String get relationshipDoubtSameDirection =>
      'wir wollen noch dieselbe Richtung';

  @override
  String get relationshipDoubtOneHasChanged =>
      'eine Person hat sich veraendert';

  @override
  String get relationshipDoubtFoundationHolding => 'das Fundament traegt noch';

  @override
  String get relationshipDirectionQuestion =>
      'Wohin entwickelt sich die Beziehung?';

  @override
  String get relationshipDirectionWorkingOnIt => 'wir arbeiten daran';

  @override
  String get relationshipDirectionHardToRead => 'schwer zu lesen';

  @override
  String get relationshipDirectionSlowlyDrifting => 'sie driftet langsam weg';

  @override
  String get scanSubmitLabel => 'Insight erstellen';

  @override
  String get scanRequiredNameError => 'Bitte gib einen Namen ein.';

  @override
  String get scanClearDateLabel => 'Entfernen';

  @override
  String get resultsScreenTitle => 'Dein Teaser';

  @override
  String get resultsDraftMissingTitle => 'Noch kein Teaser verfuegbar';

  @override
  String get resultsDraftMissingBody =>
      'Starte zuerst einen Scan, damit der aktuelle Teaser-Flow etwas anzeigen kann.';

  @override
  String get resultsHeadlineCardLabel => 'Aktuelle Verbindungslesart';

  @override
  String get resultsTensionCardTitle => 'Was angespannt wirkt';

  @override
  String get resultsPotentialCardTitle => 'Was weiter Zugkraft hat';

  @override
  String get resultsLockedPreviewTitle => 'Was sich als Naechstes freischaltet';

  @override
  String get resultsPreviewItemCoreDynamic =>
      'Kerndynamik und emotionales Muster';

  @override
  String get resultsPreviewItemHiddenImbalance =>
      'Verdeckte Schieflage und Vertrauensreibung';

  @override
  String get resultsPreviewItemTiming =>
      'Timing, Ausblick und konkrete Guidance';

  @override
  String get resultsUnlockCta => 'Vollstaendigen Insight freischalten';

  @override
  String get premiumReportTitle => 'Premium-Insight';

  @override
  String get premiumReportMissingTitle => 'Noch kein Premium-Report verfuegbar';

  @override
  String get premiumReportMissingBody =>
      'Schliesse zuerst den Unlock-Flow ab, damit der Premium-Report Inhalte anzeigen kann.';

  @override
  String get paywallTitle => 'Insight freischalten';

  @override
  String get paywallHeadline =>
      'Sieh, wo echte Anziehung endet und emotionale Schieflage beginnt.';

  @override
  String get paywallBody =>
      'Diese Huelle haelt den Paywall-Einstieg sauber, waehrend Billing in diesem Block bewusst ausserhalb des Scopes bleibt.';

  @override
  String paywallRelevanceText(Object personA, Object personB) {
    return 'Dieses Angebot ist fuer $personA und $personB vorbereitet.';
  }

  @override
  String get paywallSingleUnlockTitle => 'Einzelnen Insight freischalten';

  @override
  String get paywallSingleUnlockSubtitle =>
      'Passt, wenn du gerade nur diese eine Verbindung vertiefen willst.';

  @override
  String get paywallSingleUnlockLabel => 'Diesen Insight freischalten';

  @override
  String get paywallSubscriptionTitle => 'Unbegrenzte Beziehungs-Insights';

  @override
  String get paywallSubscriptionSubtitle =>
      'Besser, wenn du mehrere Verbindungen oder wiederkehrende Fragen scannen willst.';

  @override
  String get paywallSubscriptionPeriodLabel => 'pro Monat';

  @override
  String get paywallUnlimitedLabel => 'Unbegrenzte Insights erhalten';

  @override
  String get paywallRecommendedBadge => 'Empfohlen';

  @override
  String get paywallRestoreLabel => 'Kaeufe wiederherstellen';

  @override
  String get paywallRestoreInProgressLabel =>
      'Kaeufe werden wiederhergestellt...';

  @override
  String get relationshipTypeTalkingStage => 'Kennenlernphase';

  @override
  String get relationshipTypeSituationship => 'Situationship';

  @override
  String get relationshipTypeDating => 'Dating';

  @override
  String get relationshipTypeRelationship => 'Beziehung';

  @override
  String get relationshipTypeBreakupEx => 'Ex / Trennung';

  @override
  String get relationshipTypeCrush => 'Crush';

  @override
  String get relationshipTypeUndefined => 'Unklar';

  @override
  String get concernTrust => 'Vertrauen';

  @override
  String get concernMixedSignals => 'Gemischte Signale';

  @override
  String get concernFuturePotential => 'Zukunft';

  @override
  String get concernCommitment => 'Commitment';

  @override
  String get concernEmotionalDistance => 'Emotionale Distanz';

  @override
  String get concernReunion => 'Wiedersehen';

  @override
  String get concernRedFlags => 'Red Flags';

  @override
  String get concernGeneral => 'Allgemein';

  @override
  String get placeholderLabel => 'Platzhalter-Route';

  @override
  String get onboardingStepOne => 'Schritt 1 von 3';

  @override
  String get onboardingStepTwo => 'Schritt 2 von 3';

  @override
  String get onboardingStepThree => 'Schritt 3 von 3';

  @override
  String get onboardingIntroTitle =>
      'Beziehungsklarheit ohne unnoetigen Ballast.';

  @override
  String get onboardingIntroBody =>
      'Erhalte einen fokussierten Beziehungs-Insight, der persoenlich wirkt, emotional klar ist und sich spaeter leicht wieder aufrufen laesst.';

  @override
  String get onboardingIntroCardOneTitle => 'Personalisierte Verbindungs-Scans';

  @override
  String get onboardingIntroCardOneBody =>
      'Starte mit zwei Namen und erhalte einen klaren, gefuehrten Insight statt eines generischen Horoskop-Feeds.';

  @override
  String get onboardingIntroCardTwoTitle => 'Emotionale Klarheit zuerst';

  @override
  String get onboardingIntroCardTwoBody =>
      'Die App hilft dir, Anziehung, Spannung und gemischte Signale schneller zu erkennen, ohne endlosen Ballast.';

  @override
  String get onboardingIntroCardThreeTitle => 'Privat und leichtgewichtig';

  @override
  String get onboardingIntroCardThreeBody =>
      'Die fruehen MVP-Daten bleiben lokal auf dem Geraet, waehrend die Erfahrung schnell und fokussiert bleibt.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get disclaimerTitle => 'Unterhaltung und Selbstreflexion';

  @override
  String get disclaimerBody =>
      'Diese App dient der Unterhaltung und Selbstreflexion. Sie ersetzt keine professionelle psychologische, medizinische oder rechtliche Beratung.';

  @override
  String get disclaimerCheckboxLabel =>
      'Ich verstehe, dass diese App fuer Unterhaltung und Selbstreflexion gedacht ist.';

  @override
  String get disclaimerCheckboxHint =>
      'Du musst das akzeptieren, bevor du fortfaehrst.';

  @override
  String get acceptDisclaimerLabel => 'Akzeptieren und weiter';

  @override
  String get languageTitle => 'Sprache waehlen';

  @override
  String get languageBody =>
      'Waehle die Sprache, mit der du von Anfang an arbeiten willst. Spaeter kannst du sie in den Einstellungen erneut aendern.';

  @override
  String get languageGermanDescription =>
      'Verwende App-Oberflaeche und Copy auf Deutsch.';

  @override
  String get languageEnglishDescription =>
      'Verwende App-Oberflaeche und Copy auf Englisch.';

  @override
  String get languageContinueHint =>
      'Waehle eine Sprache, um das Onboarding abzuschliessen.';

  @override
  String get finishOnboardingLabel => 'Setup abschliessen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsBody =>
      'Die Sprachumschaltung ist in diesem Grundgeruest auf App-Ebene verbunden.';

  @override
  String get legalTitle => 'Rechtliches';

  @override
  String get legalBody =>
      'Rechtliches, Support und Restore bleiben in den spaeteren Bloecken vorerst einfache Platzhalter.';

  @override
  String get selectGerman => 'Deutsch';

  @override
  String get selectEnglish => 'English';
}
