import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Love Insight Scanner'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Love Insight Scanner'**
  String get homeTitle;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Start with one connection that is still on your mind.'**
  String get homeWelcomeTitle;

  /// No description provided for @homeIntro.
  ///
  /// In en, this message translates to:
  /// **'Scan a relationship dynamic, revisit past insights, and keep the next step emotionally clear.'**
  String get homeIntro;

  /// No description provided for @homePrimaryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new relationship insight'**
  String get homePrimaryCardTitle;

  /// No description provided for @homePrimaryCardBody.
  ///
  /// In en, this message translates to:
  /// **'Use the next scan to check a crush, a situationship, an ex, or someone whose signals still feel mixed.'**
  String get homePrimaryCardBody;

  /// No description provided for @homePrimaryCta.
  ///
  /// In en, this message translates to:
  /// **'Scan a new connection'**
  String get homePrimaryCta;

  /// No description provided for @homeSettingsCta.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get homeSettingsCta;

  /// No description provided for @homeRecentSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent insights'**
  String get homeRecentSectionTitle;

  /// No description provided for @homeRecentUnlockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Unlocked report'**
  String get homeRecentUnlockedLabel;

  /// No description provided for @homeRecentLockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Locked teaser'**
  String get homeRecentLockedLabel;

  /// No description provided for @homeHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved connections yet'**
  String get homeHistoryEmptyTitle;

  /// No description provided for @homeHistoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your recent relationship insights will appear here after you complete your first scan.'**
  String get homeHistoryEmptyBody;

  /// No description provided for @homeHistoryLoadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading your recent insights...'**
  String get homeHistoryLoadingLabel;

  /// No description provided for @homeHistoryErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent insights are unavailable'**
  String get homeHistoryErrorTitle;

  /// No description provided for @homeHistoryErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The placeholder history state could not be prepared. Try reopening the app shell.'**
  String get homeHistoryErrorBody;

  /// No description provided for @scanPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'New scan'**
  String get scanPlaceholderTitle;

  /// No description provided for @scanPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'The scan input flow will be built in the next block. This route is already wired so home navigation stays stable.'**
  String get scanPlaceholderBody;

  /// No description provided for @scanScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'New scan'**
  String get scanScreenTitle;

  /// No description provided for @scanScreenIntro.
  ///
  /// In en, this message translates to:
  /// **'Add the two people involved, then refine the connection with a few optional details.'**
  String get scanScreenIntro;

  /// No description provided for @scanYourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get scanYourNameLabel;

  /// No description provided for @scanOtherPersonLabel.
  ///
  /// In en, this message translates to:
  /// **'Other person'**
  String get scanOtherPersonLabel;

  /// No description provided for @scanYourBirthdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Your birthday (optional)'**
  String get scanYourBirthdayLabel;

  /// No description provided for @scanOtherBirthdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Other person\'s birthday (optional)'**
  String get scanOtherBirthdayLabel;

  /// No description provided for @scanRelationshipTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Relationship status'**
  String get scanRelationshipTypeLabel;

  /// No description provided for @scanConcernLabel.
  ///
  /// In en, this message translates to:
  /// **'What is on your mind right now?'**
  String get scanConcernLabel;

  /// No description provided for @scanSettingQuestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Refine your connection'**
  String get scanSettingQuestionsLabel;

  /// No description provided for @scanOptionalSelectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Select if relevant'**
  String get scanOptionalSelectionLabel;

  /// No description provided for @crushContactFrequencyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much contact is there?'**
  String get crushContactFrequencyQuestion;

  /// No description provided for @crushContactFrequencyNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get crushContactFrequencyNone;

  /// No description provided for @crushContactFrequencyOccasional.
  ///
  /// In en, this message translates to:
  /// **'Occasional'**
  String get crushContactFrequencyOccasional;

  /// No description provided for @crushContactFrequencyRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get crushContactFrequencyRegular;

  /// No description provided for @crushPersonReactionQuestion.
  ///
  /// In en, this message translates to:
  /// **'How does the person react when you meet?'**
  String get crushPersonReactionQuestion;

  /// No description provided for @crushPersonReactionNoReaction.
  ///
  /// In en, this message translates to:
  /// **'Barely any reaction'**
  String get crushPersonReactionNoReaction;

  /// No description provided for @crushPersonReactionFriendlyNeutral.
  ///
  /// In en, this message translates to:
  /// **'Friendly but neutral'**
  String get crushPersonReactionFriendlyNeutral;

  /// No description provided for @crushPersonReactionNoticeablyDifferent.
  ///
  /// In en, this message translates to:
  /// **'Noticeably different than with others'**
  String get crushPersonReactionNoticeablyDifferent;

  /// No description provided for @crushSignalClarityQuestion.
  ///
  /// In en, this message translates to:
  /// **'Has the person given any signal?'**
  String get crushSignalClarityQuestion;

  /// No description provided for @crushSignalClarityNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing noticeable'**
  String get crushSignalClarityNothing;

  /// No description provided for @crushSignalClarityAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous'**
  String get crushSignalClarityAmbiguous;

  /// No description provided for @crushSignalClarityClearlyPositive.
  ///
  /// In en, this message translates to:
  /// **'Clearly positive'**
  String get crushSignalClarityClearlyPositive;

  /// No description provided for @crushBlockadeTypeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is blocking you right now?'**
  String get crushBlockadeTypeQuestion;

  /// No description provided for @crushBlockadeTypeBarelyKnow.
  ///
  /// In en, this message translates to:
  /// **'I barely know the person'**
  String get crushBlockadeTypeBarelyKnow;

  /// No description provided for @crushBlockadeTypeUnclearStanding.
  ///
  /// In en, this message translates to:
  /// **'I do not know how they feel about me'**
  String get crushBlockadeTypeUnclearStanding;

  /// No description provided for @crushBlockadeTypeSelfHesitation.
  ///
  /// In en, this message translates to:
  /// **'I do not dare to make a move'**
  String get crushBlockadeTypeSelfHesitation;

  /// No description provided for @crushSituationDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'How is the situation developing right now?'**
  String get crushSituationDirectionQuestion;

  /// No description provided for @crushSituationDirectionNotMoving.
  ///
  /// In en, this message translates to:
  /// **'Not moving at all'**
  String get crushSituationDirectionNotMoving;

  /// No description provided for @crushSituationDirectionHardToRead.
  ///
  /// In en, this message translates to:
  /// **'Hard to read'**
  String get crushSituationDirectionHardToRead;

  /// No description provided for @crushSituationDirectionSlowlyMoving.
  ///
  /// In en, this message translates to:
  /// **'Slowly moving'**
  String get crushSituationDirectionSlowlyMoving;

  /// No description provided for @talkingStageContactInitiativeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who usually keeps the contact going?'**
  String get talkingStageContactInitiativeQuestion;

  /// No description provided for @talkingStageContactInitiativeMostlyMe.
  ///
  /// In en, this message translates to:
  /// **'Mostly me'**
  String get talkingStageContactInitiativeMostlyMe;

  /// No description provided for @talkingStageContactInitiativeRoughlyEqual.
  ///
  /// In en, this message translates to:
  /// **'Roughly equal'**
  String get talkingStageContactInitiativeRoughlyEqual;

  /// No description provided for @talkingStageContactInitiativeMostlyThem.
  ///
  /// In en, this message translates to:
  /// **'Mostly them'**
  String get talkingStageContactInitiativeMostlyThem;

  /// No description provided for @talkingStageInterestQualityQuestion.
  ///
  /// In en, this message translates to:
  /// **'How does the interest feel right now?'**
  String get talkingStageInterestQualityQuestion;

  /// No description provided for @talkingStageInterestQualityReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get talkingStageInterestQualityReserved;

  /// No description provided for @talkingStageInterestQualityHardToRead.
  ///
  /// In en, this message translates to:
  /// **'Hard to read'**
  String get talkingStageInterestQualityHardToRead;

  /// No description provided for @talkingStageInterestQualityFeelsGenuine.
  ///
  /// In en, this message translates to:
  /// **'Feels genuine'**
  String get talkingStageInterestQualityFeelsGenuine;

  /// No description provided for @talkingStageContactConsistencyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How consistent is the contact?'**
  String get talkingStageContactConsistencyQuestion;

  /// No description provided for @talkingStageContactConsistencyKeepsBreaking.
  ///
  /// In en, this message translates to:
  /// **'It keeps breaking off'**
  String get talkingStageContactConsistencyKeepsBreaking;

  /// No description provided for @talkingStageContactConsistencyComesInWaves.
  ///
  /// In en, this message translates to:
  /// **'It comes in waves'**
  String get talkingStageContactConsistencyComesInWaves;

  /// No description provided for @talkingStageContactConsistencyStable.
  ///
  /// In en, this message translates to:
  /// **'It feels stable'**
  String get talkingStageContactConsistencyStable;

  /// No description provided for @talkingStageBlockadeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is blocking this from feeling clearer?'**
  String get talkingStageBlockadeQuestion;

  /// No description provided for @talkingStageBlockadeTooLittleKnowledge.
  ///
  /// In en, this message translates to:
  /// **'We still know too little about each other'**
  String get talkingStageBlockadeTooLittleKnowledge;

  /// No description provided for @talkingStageBlockadeOneKeepsDistance.
  ///
  /// In en, this message translates to:
  /// **'One of us keeps a distance'**
  String get talkingStageBlockadeOneKeepsDistance;

  /// No description provided for @talkingStageBlockadeUnclearIfMutual.
  ///
  /// In en, this message translates to:
  /// **'I cannot tell if it is mutual'**
  String get talkingStageBlockadeUnclearIfMutual;

  /// No description provided for @talkingStageDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where is this heading right now?'**
  String get talkingStageDirectionQuestion;

  /// No description provided for @talkingStageDirectionStagnating.
  ///
  /// In en, this message translates to:
  /// **'It is stagnating'**
  String get talkingStageDirectionStagnating;

  /// No description provided for @talkingStageDirectionHardToRead.
  ///
  /// In en, this message translates to:
  /// **'Hard to read'**
  String get talkingStageDirectionHardToRead;

  /// No description provided for @talkingStageDirectionMovingForward.
  ///
  /// In en, this message translates to:
  /// **'It is moving forward'**
  String get talkingStageDirectionMovingForward;

  /// No description provided for @situationshipClarityQuestion.
  ///
  /// In en, this message translates to:
  /// **'How clearly have you defined this connection?'**
  String get situationshipClarityQuestion;

  /// No description provided for @situationshipClarityNeverSpoken.
  ///
  /// In en, this message translates to:
  /// **'We never spoke about it'**
  String get situationshipClarityNeverSpoken;

  /// No description provided for @situationshipClarityHintedNotNamed.
  ///
  /// In en, this message translates to:
  /// **'It has been hinted but never named'**
  String get situationshipClarityHintedNotNamed;

  /// No description provided for @situationshipClarityBothKnow.
  ///
  /// In en, this message translates to:
  /// **'We both know what it is'**
  String get situationshipClarityBothKnow;

  /// No description provided for @situationshipCommitmentAvoidanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who is avoiding commitment more?'**
  String get situationshipCommitmentAvoidanceQuestion;

  /// No description provided for @situationshipCommitmentAvoidanceThemMore.
  ///
  /// In en, this message translates to:
  /// **'Mostly them'**
  String get situationshipCommitmentAvoidanceThemMore;

  /// No description provided for @situationshipCommitmentAvoidanceBothAvoiding.
  ///
  /// In en, this message translates to:
  /// **'Both of us'**
  String get situationshipCommitmentAvoidanceBothAvoiding;

  /// No description provided for @situationshipCommitmentAvoidanceMeMore.
  ///
  /// In en, this message translates to:
  /// **'Mostly me'**
  String get situationshipCommitmentAvoidanceMeMore;

  /// No description provided for @situationshipEmotionalBalanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who is investing more emotionally?'**
  String get situationshipEmotionalBalanceQuestion;

  /// No description provided for @situationshipEmotionalBalanceIInvestMore.
  ///
  /// In en, this message translates to:
  /// **'I invest more'**
  String get situationshipEmotionalBalanceIInvestMore;

  /// No description provided for @situationshipEmotionalBalanceRoughlyEqual.
  ///
  /// In en, this message translates to:
  /// **'Roughly equal'**
  String get situationshipEmotionalBalanceRoughlyEqual;

  /// No description provided for @situationshipEmotionalBalanceTheyInvestMore.
  ///
  /// In en, this message translates to:
  /// **'They invest more'**
  String get situationshipEmotionalBalanceTheyInvestMore;

  /// No description provided for @situationshipStayReasonQuestion.
  ///
  /// In en, this message translates to:
  /// **'Why are you still staying in this?'**
  String get situationshipStayReasonQuestion;

  /// No description provided for @situationshipStayReasonConnectionFeelsReal.
  ///
  /// In en, this message translates to:
  /// **'Because the connection feels real'**
  String get situationshipStayReasonConnectionFeelsReal;

  /// No description provided for @situationshipStayReasonFearOfLosingIt.
  ///
  /// In en, this message translates to:
  /// **'Because I am afraid of losing it'**
  String get situationshipStayReasonFearOfLosingIt;

  /// No description provided for @situationshipStayReasonHopingItSelfResolves.
  ///
  /// In en, this message translates to:
  /// **'Because I hope it will resolve itself'**
  String get situationshipStayReasonHopingItSelfResolves;

  /// No description provided for @situationshipDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'How is the situationship moving right now?'**
  String get situationshipDirectionQuestion;

  /// No description provided for @situationshipDirectionGoingInCircles.
  ///
  /// In en, this message translates to:
  /// **'It keeps going in circles'**
  String get situationshipDirectionGoingInCircles;

  /// No description provided for @situationshipDirectionHardToGrasp.
  ///
  /// In en, this message translates to:
  /// **'It is hard to grasp'**
  String get situationshipDirectionHardToGrasp;

  /// No description provided for @situationshipDirectionSlowlyMoving.
  ///
  /// In en, this message translates to:
  /// **'It is slowly moving'**
  String get situationshipDirectionSlowlyMoving;

  /// No description provided for @breakupInitiativeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who ended the connection?'**
  String get breakupInitiativeQuestion;

  /// No description provided for @breakupInitiativeIEndedIt.
  ///
  /// In en, this message translates to:
  /// **'I ended it'**
  String get breakupInitiativeIEndedIt;

  /// No description provided for @breakupInitiativeMutual.
  ///
  /// In en, this message translates to:
  /// **'It was mutual'**
  String get breakupInitiativeMutual;

  /// No description provided for @breakupInitiativeTheyEndedIt.
  ///
  /// In en, this message translates to:
  /// **'They ended it'**
  String get breakupInitiativeTheyEndedIt;

  /// No description provided for @breakupContactQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much contact is there now?'**
  String get breakupContactQuestion;

  /// No description provided for @breakupContactNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get breakupContactNone;

  /// No description provided for @breakupContactSporadic.
  ///
  /// In en, this message translates to:
  /// **'Sporadic'**
  String get breakupContactSporadic;

  /// No description provided for @breakupContactRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get breakupContactRegular;

  /// No description provided for @breakupUnresolvedQuestion.
  ///
  /// In en, this message translates to:
  /// **'What still feels unresolved?'**
  String get breakupUnresolvedQuestion;

  /// No description provided for @breakupUnresolvedNothingReally.
  ///
  /// In en, this message translates to:
  /// **'Nothing really'**
  String get breakupUnresolvedNothingReally;

  /// No description provided for @breakupUnresolvedFeelingsStillThere.
  ///
  /// In en, this message translates to:
  /// **'The feelings are still there'**
  String get breakupUnresolvedFeelingsStillThere;

  /// No description provided for @breakupUnresolvedConcreteConflict.
  ///
  /// In en, this message translates to:
  /// **'There is a concrete conflict'**
  String get breakupUnresolvedConcreteConflict;

  /// No description provided for @breakupEmotionalStandQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where do you stand emotionally right now?'**
  String get breakupEmotionalStandQuestion;

  /// No description provided for @breakupEmotionalStandMovingOn.
  ///
  /// In en, this message translates to:
  /// **'I am moving on'**
  String get breakupEmotionalStandMovingOn;

  /// No description provided for @breakupEmotionalStandBackAndForth.
  ///
  /// In en, this message translates to:
  /// **'Back and forth'**
  String get breakupEmotionalStandBackAndForth;

  /// No description provided for @breakupEmotionalStandWantItBack.
  ///
  /// In en, this message translates to:
  /// **'I want it back'**
  String get breakupEmotionalStandWantItBack;

  /// No description provided for @breakupDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'What direction is this taking now?'**
  String get breakupDirectionQuestion;

  /// No description provided for @breakupDirectionBecomingClearer.
  ///
  /// In en, this message translates to:
  /// **'It is becoming clearer'**
  String get breakupDirectionBecomingClearer;

  /// No description provided for @breakupDirectionStaysUnclear.
  ///
  /// In en, this message translates to:
  /// **'It stays unclear'**
  String get breakupDirectionStaysUnclear;

  /// No description provided for @breakupDirectionPullingMeBack.
  ///
  /// In en, this message translates to:
  /// **'It keeps pulling me back'**
  String get breakupDirectionPullingMeBack;

  /// No description provided for @relationshipChangeQuestion.
  ///
  /// In en, this message translates to:
  /// **'How has the relationship changed lately?'**
  String get relationshipChangeQuestion;

  /// No description provided for @relationshipChangeStable.
  ///
  /// In en, this message translates to:
  /// **'It feels stable'**
  String get relationshipChangeStable;

  /// No description provided for @relationshipChangeDriftedApart.
  ///
  /// In en, this message translates to:
  /// **'We drifted apart'**
  String get relationshipChangeDriftedApart;

  /// No description provided for @relationshipChangeConcreteTensions.
  ///
  /// In en, this message translates to:
  /// **'There are concrete tensions'**
  String get relationshipChangeConcreteTensions;

  /// No description provided for @relationshipConflictStyleQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you handle conflict together?'**
  String get relationshipConflictStyleQuestion;

  /// No description provided for @relationshipConflictStyleWeAddressIt.
  ///
  /// In en, this message translates to:
  /// **'We address it'**
  String get relationshipConflictStyleWeAddressIt;

  /// No description provided for @relationshipConflictStyleWeAvoidIt.
  ///
  /// In en, this message translates to:
  /// **'We avoid it'**
  String get relationshipConflictStyleWeAvoidIt;

  /// No description provided for @relationshipConflictStyleEscalatesOrLingers.
  ///
  /// In en, this message translates to:
  /// **'It escalates or lingers'**
  String get relationshipConflictStyleEscalatesOrLingers;

  /// No description provided for @relationshipEmotionalClosenessQuestion.
  ///
  /// In en, this message translates to:
  /// **'How emotionally close do you feel?'**
  String get relationshipEmotionalClosenessQuestion;

  /// No description provided for @relationshipEmotionalClosenessCloseAndConnected.
  ///
  /// In en, this message translates to:
  /// **'Close and connected'**
  String get relationshipEmotionalClosenessCloseAndConnected;

  /// No description provided for @relationshipEmotionalClosenessFluctuating.
  ///
  /// In en, this message translates to:
  /// **'Fluctuating'**
  String get relationshipEmotionalClosenessFluctuating;

  /// No description provided for @relationshipEmotionalClosenessClearlyDistant.
  ///
  /// In en, this message translates to:
  /// **'Clearly distant'**
  String get relationshipEmotionalClosenessClearlyDistant;

  /// No description provided for @relationshipDoubtQuestion.
  ///
  /// In en, this message translates to:
  /// **'What best describes your current doubt?'**
  String get relationshipDoubtQuestion;

  /// No description provided for @relationshipDoubtSameDirection.
  ///
  /// In en, this message translates to:
  /// **'We still want the same direction'**
  String get relationshipDoubtSameDirection;

  /// No description provided for @relationshipDoubtOneHasChanged.
  ///
  /// In en, this message translates to:
  /// **'One of us has changed'**
  String get relationshipDoubtOneHasChanged;

  /// No description provided for @relationshipDoubtFoundationHolding.
  ///
  /// In en, this message translates to:
  /// **'The foundation still holds'**
  String get relationshipDoubtFoundationHolding;

  /// No description provided for @relationshipDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where is the relationship heading?'**
  String get relationshipDirectionQuestion;

  /// No description provided for @relationshipDirectionWorkingOnIt.
  ///
  /// In en, this message translates to:
  /// **'We are working on it'**
  String get relationshipDirectionWorkingOnIt;

  /// No description provided for @relationshipDirectionHardToRead.
  ///
  /// In en, this message translates to:
  /// **'Hard to read'**
  String get relationshipDirectionHardToRead;

  /// No description provided for @relationshipDirectionSlowlyDrifting.
  ///
  /// In en, this message translates to:
  /// **'It is slowly drifting'**
  String get relationshipDirectionSlowlyDrifting;

  /// No description provided for @scanSubmitLabel.
  ///
  /// In en, this message translates to:
  /// **'Generate insight'**
  String get scanSubmitLabel;

  /// No description provided for @scanRequiredNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get scanRequiredNameError;

  /// No description provided for @scanClearDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get scanClearDateLabel;

  /// No description provided for @resultsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Your teaser'**
  String get resultsScreenTitle;

  /// No description provided for @resultsDraftMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'No teaser is ready yet'**
  String get resultsDraftMissingTitle;

  /// No description provided for @resultsDraftMissingBody.
  ///
  /// In en, this message translates to:
  /// **'Start a scan first so the current teaser flow has something to show.'**
  String get resultsDraftMissingBody;

  /// No description provided for @resultsHeadlineCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Current connection read'**
  String get resultsHeadlineCardLabel;

  /// No description provided for @resultsTensionCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What feels tense'**
  String get resultsTensionCardTitle;

  /// No description provided for @resultsPotentialCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What still has pull'**
  String get resultsPotentialCardTitle;

  /// No description provided for @resultsLockedPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'What unlocks next'**
  String get resultsLockedPreviewTitle;

  /// No description provided for @resultsPreviewItemCoreDynamic.
  ///
  /// In en, this message translates to:
  /// **'Core dynamic and emotional pattern'**
  String get resultsPreviewItemCoreDynamic;

  /// No description provided for @resultsPreviewItemHiddenImbalance.
  ///
  /// In en, this message translates to:
  /// **'Hidden imbalance and trust friction'**
  String get resultsPreviewItemHiddenImbalance;

  /// No description provided for @resultsPreviewItemTiming.
  ///
  /// In en, this message translates to:
  /// **'Timing, outlook, and practical guidance'**
  String get resultsPreviewItemTiming;

  /// No description provided for @resultsUnlockCta.
  ///
  /// In en, this message translates to:
  /// **'Unlock full insight'**
  String get resultsUnlockCta;

  /// No description provided for @premiumReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium insight'**
  String get premiumReportTitle;

  /// No description provided for @premiumReportMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'No premium report is ready'**
  String get premiumReportMissingTitle;

  /// No description provided for @premiumReportMissingBody.
  ///
  /// In en, this message translates to:
  /// **'Complete the unlock flow first so the premium report has content to show.'**
  String get premiumReportMissingBody;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock insight'**
  String get paywallTitle;

  /// No description provided for @paywallHeadline.
  ///
  /// In en, this message translates to:
  /// **'See where real attraction ends and emotional imbalance begins.'**
  String get paywallHeadline;

  /// No description provided for @paywallBody.
  ///
  /// In en, this message translates to:
  /// **'This shell keeps the paywall entry clean while billing stays out of scope for this block.'**
  String get paywallBody;

  /// No description provided for @paywallRelevanceText.
  ///
  /// In en, this message translates to:
  /// **'This offer is prepared for {personA} and {personB}.'**
  String paywallRelevanceText(Object personA, Object personB);

  /// No description provided for @paywallSingleUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Single insight unlock'**
  String get paywallSingleUnlockTitle;

  /// No description provided for @paywallSingleUnlockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Best if you only want this one relationship read right now.'**
  String get paywallSingleUnlockSubtitle;

  /// No description provided for @paywallSingleUnlockLabel.
  ///
  /// In en, this message translates to:
  /// **'Unlock this insight'**
  String get paywallSingleUnlockLabel;

  /// No description provided for @paywallSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited relationship insights'**
  String get paywallSubscriptionTitle;

  /// No description provided for @paywallSubscriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Better if you want ongoing clarity across multiple scans.'**
  String get paywallSubscriptionSubtitle;

  /// No description provided for @paywallSubscriptionPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get paywallSubscriptionPeriodLabel;

  /// No description provided for @paywallUnlimitedLabel.
  ///
  /// In en, this message translates to:
  /// **'Get unlimited insights'**
  String get paywallUnlimitedLabel;

  /// No description provided for @paywallRecommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get paywallRecommendedBadge;

  /// No description provided for @paywallRestoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get paywallRestoreLabel;

  /// No description provided for @paywallRestoreInProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Restoring purchases...'**
  String get paywallRestoreInProgressLabel;

  /// No description provided for @relationshipTypeTalkingStage.
  ///
  /// In en, this message translates to:
  /// **'Talking stage'**
  String get relationshipTypeTalkingStage;

  /// No description provided for @relationshipTypeSituationship.
  ///
  /// In en, this message translates to:
  /// **'Situationship'**
  String get relationshipTypeSituationship;

  /// No description provided for @relationshipTypeDating.
  ///
  /// In en, this message translates to:
  /// **'Dating'**
  String get relationshipTypeDating;

  /// No description provided for @relationshipTypeRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relationshipTypeRelationship;

  /// No description provided for @relationshipTypeBreakupEx.
  ///
  /// In en, this message translates to:
  /// **'Ex / breakup'**
  String get relationshipTypeBreakupEx;

  /// No description provided for @relationshipTypeCrush.
  ///
  /// In en, this message translates to:
  /// **'Crush'**
  String get relationshipTypeCrush;

  /// No description provided for @relationshipTypeUndefined.
  ///
  /// In en, this message translates to:
  /// **'Undefined'**
  String get relationshipTypeUndefined;

  /// No description provided for @concernTrust.
  ///
  /// In en, this message translates to:
  /// **'Trust'**
  String get concernTrust;

  /// No description provided for @concernMixedSignals.
  ///
  /// In en, this message translates to:
  /// **'Mixed signals'**
  String get concernMixedSignals;

  /// No description provided for @concernFuturePotential.
  ///
  /// In en, this message translates to:
  /// **'Future'**
  String get concernFuturePotential;

  /// No description provided for @concernCommitment.
  ///
  /// In en, this message translates to:
  /// **'Commitment'**
  String get concernCommitment;

  /// No description provided for @concernEmotionalDistance.
  ///
  /// In en, this message translates to:
  /// **'Emotional distance'**
  String get concernEmotionalDistance;

  /// No description provided for @concernReunion.
  ///
  /// In en, this message translates to:
  /// **'Reunion'**
  String get concernReunion;

  /// No description provided for @concernRedFlags.
  ///
  /// In en, this message translates to:
  /// **'Red flags'**
  String get concernRedFlags;

  /// No description provided for @concernGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get concernGeneral;

  /// No description provided for @placeholderLabel.
  ///
  /// In en, this message translates to:
  /// **'Placeholder route'**
  String get placeholderLabel;

  /// No description provided for @onboardingStepOne.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 3'**
  String get onboardingStepOne;

  /// No description provided for @onboardingStepTwo.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3'**
  String get onboardingStepTwo;

  /// No description provided for @onboardingStepThree.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3'**
  String get onboardingStepThree;

  /// No description provided for @onboardingIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Relationship clarity, without the noise.'**
  String get onboardingIntroTitle;

  /// No description provided for @onboardingIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Get a focused relationship reading that feels personal, emotionally sharp, and easy to revisit.'**
  String get onboardingIntroBody;

  /// No description provided for @onboardingIntroCardOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalized connection scans'**
  String get onboardingIntroCardOneTitle;

  /// No description provided for @onboardingIntroCardOneBody.
  ///
  /// In en, this message translates to:
  /// **'Start with two names and get a clean, guided reading instead of a generic horoscope feed.'**
  String get onboardingIntroCardOneBody;

  /// No description provided for @onboardingIntroCardTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Emotional clarity first'**
  String get onboardingIntroCardTwoTitle;

  /// No description provided for @onboardingIntroCardTwoBody.
  ///
  /// In en, this message translates to:
  /// **'The app is built to help you notice attraction, tension, and mixed signals without endless noise.'**
  String get onboardingIntroCardTwoBody;

  /// No description provided for @onboardingIntroCardThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Private and lightweight'**
  String get onboardingIntroCardThreeTitle;

  /// No description provided for @onboardingIntroCardThreeBody.
  ///
  /// In en, this message translates to:
  /// **'Your early MVP data stays local on the device while the experience remains fast and focused.'**
  String get onboardingIntroCardThreeBody;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Entertainment and self-reflection'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This app is intended for entertainment and self-reflection. It does not replace professional psychological, medical, or legal advice.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerCheckboxLabel.
  ///
  /// In en, this message translates to:
  /// **'I understand that this app is for entertainment and self-reflection.'**
  String get disclaimerCheckboxLabel;

  /// No description provided for @disclaimerCheckboxHint.
  ///
  /// In en, this message translates to:
  /// **'You need to accept this before continuing.'**
  String get disclaimerCheckboxHint;

  /// No description provided for @acceptDisclaimerLabel.
  ///
  /// In en, this message translates to:
  /// **'Accept and continue'**
  String get acceptDisclaimerLabel;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageTitle;

  /// No description provided for @languageBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the language you want to use from the start. You can change it again later in settings.'**
  String get languageBody;

  /// No description provided for @languageGermanDescription.
  ///
  /// In en, this message translates to:
  /// **'Use the app interface and copy in German.'**
  String get languageGermanDescription;

  /// No description provided for @languageEnglishDescription.
  ///
  /// In en, this message translates to:
  /// **'Use the app interface and copy in English.'**
  String get languageEnglishDescription;

  /// No description provided for @languageContinueHint.
  ///
  /// In en, this message translates to:
  /// **'Pick one language to finish onboarding.'**
  String get languageContinueHint;

  /// No description provided for @finishOnboardingLabel.
  ///
  /// In en, this message translates to:
  /// **'Finish setup'**
  String get finishOnboardingLabel;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsBody.
  ///
  /// In en, this message translates to:
  /// **'Language switching is wired at app level in this baseline.'**
  String get settingsBody;

  /// No description provided for @legalTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalTitle;

  /// No description provided for @legalBody.
  ///
  /// In en, this message translates to:
  /// **'Legal, support, and restore placeholders will stay simple until later blocks.'**
  String get legalBody;

  /// No description provided for @selectGerman.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get selectGerman;

  /// No description provided for @selectEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get selectEnglish;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
