// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Love Insight Scanner';

  @override
  String get homeTitle => 'Love Insight Scanner';

  @override
  String get homeWelcomeTitle =>
      'Start with one connection that is still on your mind.';

  @override
  String get homeIntro =>
      'Scan a relationship dynamic, revisit past insights, and keep the next step emotionally clear.';

  @override
  String get homePrimaryCardTitle => 'Create a new relationship insight';

  @override
  String get homePrimaryCardBody =>
      'Use the next scan to check a crush, a situationship, an ex, or someone whose signals still feel mixed.';

  @override
  String get homePrimaryCta => 'Scan a new connection';

  @override
  String get homeSettingsCta => 'Open settings';

  @override
  String get homeRecentSectionTitle => 'Recent insights';

  @override
  String get homeRecentUnlockedLabel => 'Unlocked report';

  @override
  String get homeRecentLockedLabel => 'Locked teaser';

  @override
  String get homeHistoryEmptyTitle => 'No saved connections yet';

  @override
  String get homeHistoryEmptyBody =>
      'Your recent relationship insights will appear here after you complete your first scan.';

  @override
  String get homeHistoryLoadingLabel => 'Loading your recent insights...';

  @override
  String get homeHistoryErrorTitle => 'Recent insights are unavailable';

  @override
  String get homeHistoryErrorBody =>
      'The placeholder history state could not be prepared. Try reopening the app shell.';

  @override
  String get scanPlaceholderTitle => 'New scan';

  @override
  String get scanPlaceholderBody =>
      'The scan input flow will be built in the next block. This route is already wired so home navigation stays stable.';

  @override
  String get scanScreenTitle => 'New scan';

  @override
  String get scanScreenIntro =>
      'Add the two people involved, then refine the connection with a few optional details.';

  @override
  String get scanYourNameLabel => 'Your name';

  @override
  String get scanOtherPersonLabel => 'Other person';

  @override
  String get scanYourBirthdayLabel => 'Your birthday (optional)';

  @override
  String get scanOtherBirthdayLabel => 'Other person\'s birthday (optional)';

  @override
  String get scanRelationshipTypeLabel => 'Relationship status';

  @override
  String get scanConcernLabel => 'What is on your mind right now?';

  @override
  String get scanSettingQuestionsLabel => 'Refine your connection';

  @override
  String get scanOptionalSelectionLabel => 'Select if relevant';

  @override
  String get crushContactFrequencyQuestion => 'How much contact is there?';

  @override
  String get crushContactFrequencyNone => 'None';

  @override
  String get crushContactFrequencyOccasional => 'Occasional';

  @override
  String get crushContactFrequencyRegular => 'Regular';

  @override
  String get crushPersonReactionQuestion =>
      'How does the person react when you meet?';

  @override
  String get crushPersonReactionNoReaction => 'Barely any reaction';

  @override
  String get crushPersonReactionFriendlyNeutral => 'Friendly but neutral';

  @override
  String get crushPersonReactionNoticeablyDifferent =>
      'Noticeably different than with others';

  @override
  String get crushSignalClarityQuestion => 'Has the person given any signal?';

  @override
  String get crushSignalClarityNothing => 'Nothing noticeable';

  @override
  String get crushSignalClarityAmbiguous => 'Ambiguous';

  @override
  String get crushSignalClarityClearlyPositive => 'Clearly positive';

  @override
  String get crushBlockadeTypeQuestion => 'What is blocking you right now?';

  @override
  String get crushBlockadeTypeBarelyKnow => 'I barely know the person';

  @override
  String get crushBlockadeTypeUnclearStanding =>
      'I do not know how they feel about me';

  @override
  String get crushBlockadeTypeSelfHesitation => 'I do not dare to make a move';

  @override
  String get crushSituationDirectionQuestion =>
      'How is the situation developing right now?';

  @override
  String get crushSituationDirectionNotMoving => 'Not moving at all';

  @override
  String get crushSituationDirectionHardToRead => 'Hard to read';

  @override
  String get crushSituationDirectionSlowlyMoving => 'Slowly moving';

  @override
  String get talkingStageContactInitiativeQuestion =>
      'Who usually keeps the contact going?';

  @override
  String get talkingStageContactInitiativeMostlyMe => 'Mostly me';

  @override
  String get talkingStageContactInitiativeRoughlyEqual => 'Roughly equal';

  @override
  String get talkingStageContactInitiativeMostlyThem => 'Mostly them';

  @override
  String get talkingStageInterestQualityQuestion =>
      'How does the interest feel right now?';

  @override
  String get talkingStageInterestQualityReserved => 'Reserved';

  @override
  String get talkingStageInterestQualityHardToRead => 'Hard to read';

  @override
  String get talkingStageInterestQualityFeelsGenuine => 'Feels genuine';

  @override
  String get talkingStageContactConsistencyQuestion =>
      'How consistent is the contact?';

  @override
  String get talkingStageContactConsistencyKeepsBreaking =>
      'It keeps breaking off';

  @override
  String get talkingStageContactConsistencyComesInWaves => 'It comes in waves';

  @override
  String get talkingStageContactConsistencyStable => 'It feels stable';

  @override
  String get talkingStageBlockadeQuestion =>
      'What is blocking this from feeling clearer?';

  @override
  String get talkingStageBlockadeTooLittleKnowledge =>
      'We still know too little about each other';

  @override
  String get talkingStageBlockadeOneKeepsDistance =>
      'One of us keeps a distance';

  @override
  String get talkingStageBlockadeUnclearIfMutual =>
      'I cannot tell if it is mutual';

  @override
  String get talkingStageDirectionQuestion =>
      'Where is this heading right now?';

  @override
  String get talkingStageDirectionStagnating => 'It is stagnating';

  @override
  String get talkingStageDirectionHardToRead => 'Hard to read';

  @override
  String get talkingStageDirectionMovingForward => 'It is moving forward';

  @override
  String get situationshipClarityQuestion =>
      'How clearly have you defined this connection?';

  @override
  String get situationshipClarityNeverSpoken => 'We never spoke about it';

  @override
  String get situationshipClarityHintedNotNamed =>
      'It has been hinted but never named';

  @override
  String get situationshipClarityBothKnow => 'We both know what it is';

  @override
  String get situationshipCommitmentAvoidanceQuestion =>
      'Who is avoiding commitment more?';

  @override
  String get situationshipCommitmentAvoidanceThemMore => 'Mostly them';

  @override
  String get situationshipCommitmentAvoidanceBothAvoiding => 'Both of us';

  @override
  String get situationshipCommitmentAvoidanceMeMore => 'Mostly me';

  @override
  String get situationshipEmotionalBalanceQuestion =>
      'Who is investing more emotionally?';

  @override
  String get situationshipEmotionalBalanceIInvestMore => 'I invest more';

  @override
  String get situationshipEmotionalBalanceRoughlyEqual => 'Roughly equal';

  @override
  String get situationshipEmotionalBalanceTheyInvestMore => 'They invest more';

  @override
  String get situationshipStayReasonQuestion =>
      'Why are you still staying in this?';

  @override
  String get situationshipStayReasonConnectionFeelsReal =>
      'Because the connection feels real';

  @override
  String get situationshipStayReasonFearOfLosingIt =>
      'Because I am afraid of losing it';

  @override
  String get situationshipStayReasonHopingItSelfResolves =>
      'Because I hope it will resolve itself';

  @override
  String get situationshipDirectionQuestion =>
      'How is the situationship moving right now?';

  @override
  String get situationshipDirectionGoingInCircles =>
      'It keeps going in circles';

  @override
  String get situationshipDirectionHardToGrasp => 'It is hard to grasp';

  @override
  String get situationshipDirectionSlowlyMoving => 'It is slowly moving';

  @override
  String get breakupInitiativeQuestion => 'Who ended the connection?';

  @override
  String get breakupInitiativeIEndedIt => 'I ended it';

  @override
  String get breakupInitiativeMutual => 'It was mutual';

  @override
  String get breakupInitiativeTheyEndedIt => 'They ended it';

  @override
  String get breakupContactQuestion => 'How much contact is there now?';

  @override
  String get breakupContactNone => 'None';

  @override
  String get breakupContactSporadic => 'Sporadic';

  @override
  String get breakupContactRegular => 'Regular';

  @override
  String get breakupUnresolvedQuestion => 'What still feels unresolved?';

  @override
  String get breakupUnresolvedNothingReally => 'Nothing really';

  @override
  String get breakupUnresolvedFeelingsStillThere =>
      'The feelings are still there';

  @override
  String get breakupUnresolvedConcreteConflict =>
      'There is a concrete conflict';

  @override
  String get breakupEmotionalStandQuestion =>
      'Where do you stand emotionally right now?';

  @override
  String get breakupEmotionalStandMovingOn => 'I am moving on';

  @override
  String get breakupEmotionalStandBackAndForth => 'Back and forth';

  @override
  String get breakupEmotionalStandWantItBack => 'I want it back';

  @override
  String get breakupDirectionQuestion => 'What direction is this taking now?';

  @override
  String get breakupDirectionBecomingClearer => 'It is becoming clearer';

  @override
  String get breakupDirectionStaysUnclear => 'It stays unclear';

  @override
  String get breakupDirectionPullingMeBack => 'It keeps pulling me back';

  @override
  String get relationshipChangeQuestion =>
      'How has the relationship changed lately?';

  @override
  String get relationshipChangeStable => 'It feels stable';

  @override
  String get relationshipChangeDriftedApart => 'We drifted apart';

  @override
  String get relationshipChangeConcreteTensions =>
      'There are concrete tensions';

  @override
  String get relationshipConflictStyleQuestion =>
      'How do you handle conflict together?';

  @override
  String get relationshipConflictStyleWeAddressIt => 'We address it';

  @override
  String get relationshipConflictStyleWeAvoidIt => 'We avoid it';

  @override
  String get relationshipConflictStyleEscalatesOrLingers =>
      'It escalates or lingers';

  @override
  String get relationshipEmotionalClosenessQuestion =>
      'How emotionally close do you feel?';

  @override
  String get relationshipEmotionalClosenessCloseAndConnected =>
      'Close and connected';

  @override
  String get relationshipEmotionalClosenessFluctuating => 'Fluctuating';

  @override
  String get relationshipEmotionalClosenessClearlyDistant => 'Clearly distant';

  @override
  String get relationshipDoubtQuestion =>
      'What best describes your current doubt?';

  @override
  String get relationshipDoubtSameDirection =>
      'We still want the same direction';

  @override
  String get relationshipDoubtOneHasChanged => 'One of us has changed';

  @override
  String get relationshipDoubtFoundationHolding => 'The foundation still holds';

  @override
  String get relationshipDirectionQuestion =>
      'Where is the relationship heading?';

  @override
  String get relationshipDirectionWorkingOnIt => 'We are working on it';

  @override
  String get relationshipDirectionHardToRead => 'Hard to read';

  @override
  String get relationshipDirectionSlowlyDrifting => 'It is slowly drifting';

  @override
  String get scanSubmitLabel => 'Generate insight';

  @override
  String get scanRequiredNameError => 'Please enter a name.';

  @override
  String get scanClearDateLabel => 'Clear';

  @override
  String get resultsScreenTitle => 'Your teaser';

  @override
  String get resultsDraftMissingTitle => 'No teaser is ready yet';

  @override
  String get resultsDraftMissingBody =>
      'Start a scan first so the current teaser flow has something to show.';

  @override
  String get resultsHeadlineCardLabel => 'Current connection read';

  @override
  String get resultsTensionCardTitle => 'What feels tense';

  @override
  String get resultsPotentialCardTitle => 'What still has pull';

  @override
  String get resultsLockedPreviewTitle => 'What unlocks next';

  @override
  String get resultsPreviewItemCoreDynamic =>
      'Core dynamic and emotional pattern';

  @override
  String get resultsPreviewItemHiddenImbalance =>
      'Hidden imbalance and trust friction';

  @override
  String get resultsPreviewItemTiming =>
      'Timing, outlook, and practical guidance';

  @override
  String get resultsUnlockCta => 'Unlock full insight';

  @override
  String get premiumReportTitle => 'Premium insight';

  @override
  String get premiumReportMissingTitle => 'No premium report is ready';

  @override
  String get premiumReportMissingBody =>
      'Complete the unlock flow first so the premium report has content to show.';

  @override
  String get paywallTitle => 'Unlock insight';

  @override
  String get paywallHeadline =>
      'See where real attraction ends and emotional imbalance begins.';

  @override
  String get paywallBody =>
      'This shell keeps the paywall entry clean while billing stays out of scope for this block.';

  @override
  String paywallRelevanceText(Object personA, Object personB) {
    return 'This offer is prepared for $personA and $personB.';
  }

  @override
  String get paywallSingleUnlockTitle => 'Single insight unlock';

  @override
  String get paywallSingleUnlockSubtitle =>
      'Best if you only want this one relationship read right now.';

  @override
  String get paywallSingleUnlockLabel => 'Unlock this insight';

  @override
  String get paywallSubscriptionTitle => 'Unlimited relationship insights';

  @override
  String get paywallSubscriptionSubtitle =>
      'Better if you want ongoing clarity across multiple scans.';

  @override
  String get paywallSubscriptionPeriodLabel => 'per month';

  @override
  String get paywallUnlimitedLabel => 'Get unlimited insights';

  @override
  String get paywallRecommendedBadge => 'Recommended';

  @override
  String get paywallRestoreLabel => 'Restore purchases';

  @override
  String get paywallRestoreInProgressLabel => 'Restoring purchases...';

  @override
  String get relationshipTypeTalkingStage => 'Talking stage';

  @override
  String get relationshipTypeSituationship => 'Situationship';

  @override
  String get relationshipTypeDating => 'Dating';

  @override
  String get relationshipTypeRelationship => 'Relationship';

  @override
  String get relationshipTypeBreakupEx => 'Ex / breakup';

  @override
  String get relationshipTypeCrush => 'Crush';

  @override
  String get relationshipTypeUndefined => 'Undefined';

  @override
  String get concernTrust => 'Trust';

  @override
  String get concernMixedSignals => 'Mixed signals';

  @override
  String get concernFuturePotential => 'Future';

  @override
  String get concernCommitment => 'Commitment';

  @override
  String get concernEmotionalDistance => 'Emotional distance';

  @override
  String get concernReunion => 'Reunion';

  @override
  String get concernRedFlags => 'Red flags';

  @override
  String get concernGeneral => 'General';

  @override
  String get placeholderLabel => 'Placeholder route';

  @override
  String get onboardingStepOne => 'Step 1 of 3';

  @override
  String get onboardingStepTwo => 'Step 2 of 3';

  @override
  String get onboardingStepThree => 'Step 3 of 3';

  @override
  String get onboardingIntroTitle => 'Relationship clarity, without the noise.';

  @override
  String get onboardingIntroBody =>
      'Get a focused relationship reading that feels personal, emotionally sharp, and easy to revisit.';

  @override
  String get onboardingIntroCardOneTitle => 'Personalized connection scans';

  @override
  String get onboardingIntroCardOneBody =>
      'Start with two names and get a clean, guided reading instead of a generic horoscope feed.';

  @override
  String get onboardingIntroCardTwoTitle => 'Emotional clarity first';

  @override
  String get onboardingIntroCardTwoBody =>
      'The app is built to help you notice attraction, tension, and mixed signals without endless noise.';

  @override
  String get onboardingIntroCardThreeTitle => 'Private and lightweight';

  @override
  String get onboardingIntroCardThreeBody =>
      'Your early MVP data stays local on the device while the experience remains fast and focused.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get disclaimerTitle => 'Entertainment and self-reflection';

  @override
  String get disclaimerBody =>
      'This app is intended for entertainment and self-reflection. It does not replace professional psychological, medical, or legal advice.';

  @override
  String get disclaimerCheckboxLabel =>
      'I understand that this app is for entertainment and self-reflection.';

  @override
  String get disclaimerCheckboxHint =>
      'You need to accept this before continuing.';

  @override
  String get acceptDisclaimerLabel => 'Accept and continue';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get languageBody =>
      'Choose the language you want to use from the start. You can change it again later in settings.';

  @override
  String get languageGermanDescription =>
      'Use the app interface and copy in German.';

  @override
  String get languageEnglishDescription =>
      'Use the app interface and copy in English.';

  @override
  String get languageContinueHint => 'Pick one language to finish onboarding.';

  @override
  String get finishOnboardingLabel => 'Finish setup';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsBody =>
      'Language switching is wired at app level in this baseline.';

  @override
  String get legalTitle => 'Legal';

  @override
  String get legalBody =>
      'Legal, support, and restore placeholders will stay simple until later blocks.';

  @override
  String get selectGerman => 'Deutsch';

  @override
  String get selectEnglish => 'English';
}
