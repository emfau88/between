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
  /// **'between'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'between'**
  String get homeTitle;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Get clarity on the person you can’t stop thinking about.'**
  String get homeWelcomeTitle;

  /// No description provided for @homeIntro.
  ///
  /// In en, this message translates to:
  /// **'Mixed signals, unanswered questions, someone you can’t read — this is where you get clarity.'**
  String get homeIntro;

  /// No description provided for @homePrimaryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What’s really going on between you?'**
  String get homePrimaryCardTitle;

  /// No description provided for @homePrimaryCardBody.
  ///
  /// In en, this message translates to:
  /// **'Whether it’s a crush, dating, an ex, or a relationship — get a clearer read on what’s actually going on.'**
  String get homePrimaryCardBody;

  /// No description provided for @homePrimaryCta.
  ///
  /// In en, this message translates to:
  /// **'Start my clarity scan'**
  String get homePrimaryCta;

  /// No description provided for @homeSettingsCta.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get homeSettingsCta;

  /// No description provided for @homeRecentSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent readings'**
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
  /// **'Your recent readings will appear here after you complete your first scan.'**
  String get homeHistoryEmptyBody;

  /// No description provided for @homeHistoryLoadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading your recent readings...'**
  String get homeHistoryLoadingLabel;

  /// No description provided for @homeHistoryErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Your readings are unavailable right now'**
  String get homeHistoryErrorTitle;

  /// No description provided for @homeHistoryErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your recent readings aren’t available right now. Try again in a moment.'**
  String get homeHistoryErrorBody;

  /// No description provided for @scanPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'New scan'**
  String get scanPlaceholderTitle;

  /// No description provided for @scanPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'This is where your new connection scan begins.'**
  String get scanPlaceholderBody;

  /// No description provided for @scanScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'New scan'**
  String get scanScreenTitle;

  /// No description provided for @scanScreenIntro.
  ///
  /// In en, this message translates to:
  /// **'Who is this about? Add both names and we’ll work out what’s happening.'**
  String get scanScreenIntro;

  /// No description provided for @scanYourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name or nickname'**
  String get scanYourNameLabel;

  /// No description provided for @scanOtherPersonLabel.
  ///
  /// In en, this message translates to:
  /// **'Their name or initial'**
  String get scanOtherPersonLabel;

  /// No description provided for @scanNameMicrocopy.
  ///
  /// In en, this message translates to:
  /// **'Used only to personalize your reading.'**
  String get scanNameMicrocopy;

  /// No description provided for @scanBirthdayMicrocopy.
  ///
  /// In en, this message translates to:
  /// **'Optional. Adds depth to your reading if provided.'**
  String get scanBirthdayMicrocopy;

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
  /// **'What kind of situation is this for you?'**
  String get scanRelationshipTypeLabel;

  /// No description provided for @scanConcernLabel.
  ///
  /// In en, this message translates to:
  /// **'What is weighing on you most right now?'**
  String get scanConcernLabel;

  /// No description provided for @scanSettingQuestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Make it clearer what’s going on'**
  String get scanSettingQuestionsLabel;

  /// No description provided for @scanOptionalSelectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Select if relevant'**
  String get scanOptionalSelectionLabel;

  /// No description provided for @crushContactFrequencyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much real contact do you actually have?'**
  String get crushContactFrequencyQuestion;

  /// No description provided for @crushContactFrequencyNone.
  ///
  /// In en, this message translates to:
  /// **'Basically none'**
  String get crushContactFrequencyNone;

  /// No description provided for @crushContactFrequencyOccasional.
  ///
  /// In en, this message translates to:
  /// **'Now and then'**
  String get crushContactFrequencyOccasional;

  /// No description provided for @crushContactFrequencyRegular.
  ///
  /// In en, this message translates to:
  /// **'Fairly regular'**
  String get crushContactFrequencyRegular;

  /// No description provided for @crushPersonReactionQuestion.
  ///
  /// In en, this message translates to:
  /// **'When you see each other, how do they react to you?'**
  String get crushPersonReactionQuestion;

  /// No description provided for @crushPersonReactionNoReaction.
  ///
  /// In en, this message translates to:
  /// **'Nothing really stands out'**
  String get crushPersonReactionNoReaction;

  /// No description provided for @crushPersonReactionFriendlyNeutral.
  ///
  /// In en, this message translates to:
  /// **'Warm, but not in a special way'**
  String get crushPersonReactionFriendlyNeutral;

  /// No description provided for @crushPersonReactionNoticeablyDifferent.
  ///
  /// In en, this message translates to:
  /// **'Different with me than with other people'**
  String get crushPersonReactionNoticeablyDifferent;

  /// No description provided for @crushSignalClarityQuestion.
  ///
  /// In en, this message translates to:
  /// **'Have they given you anything real to hold onto?'**
  String get crushSignalClarityQuestion;

  /// No description provided for @crushSignalClarityNothing.
  ///
  /// In en, this message translates to:
  /// **'Not really'**
  String get crushSignalClarityNothing;

  /// No description provided for @crushSignalClarityAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Maybe, but I can\'t trust it'**
  String get crushSignalClarityAmbiguous;

  /// No description provided for @crushSignalClarityClearlyPositive.
  ///
  /// In en, this message translates to:
  /// **'Yes, clearly'**
  String get crushSignalClarityClearlyPositive;

  /// No description provided for @crushBlockadeTypeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is stopping this from becoming real?'**
  String get crushBlockadeTypeQuestion;

  /// No description provided for @crushBlockadeTypeBarelyKnow.
  ///
  /// In en, this message translates to:
  /// **'We barely know each other yet'**
  String get crushBlockadeTypeBarelyKnow;

  /// No description provided for @crushBlockadeTypeUnclearStanding.
  ///
  /// In en, this message translates to:
  /// **'I still don\'t know where I stand'**
  String get crushBlockadeTypeUnclearStanding;

  /// No description provided for @crushBlockadeTypeSelfHesitation.
  ///
  /// In en, this message translates to:
  /// **'I\'m holding myself back'**
  String get crushBlockadeTypeSelfHesitation;

  /// No description provided for @crushSituationDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'If you\'re honest, where is this heading?'**
  String get crushSituationDirectionQuestion;

  /// No description provided for @crushSituationDirectionNotMoving.
  ///
  /// In en, this message translates to:
  /// **'Nowhere right now'**
  String get crushSituationDirectionNotMoving;

  /// No description provided for @crushSituationDirectionHardToRead.
  ///
  /// In en, this message translates to:
  /// **'I really can\'t tell'**
  String get crushSituationDirectionHardToRead;

  /// No description provided for @crushSituationDirectionSlowlyMoving.
  ///
  /// In en, this message translates to:
  /// **'It\'s slowly moving'**
  String get crushSituationDirectionSlowlyMoving;

  /// No description provided for @talkingStageContactInitiativeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who is really keeping this going?'**
  String get talkingStageContactInitiativeQuestion;

  /// No description provided for @talkingStageContactInitiativeMostlyMe.
  ///
  /// In en, this message translates to:
  /// **'Mostly me'**
  String get talkingStageContactInitiativeMostlyMe;

  /// No description provided for @talkingStageContactInitiativeRoughlyEqual.
  ///
  /// In en, this message translates to:
  /// **'About equal'**
  String get talkingStageContactInitiativeRoughlyEqual;

  /// No description provided for @talkingStageContactInitiativeMostlyThem.
  ///
  /// In en, this message translates to:
  /// **'Mostly them'**
  String get talkingStageContactInitiativeMostlyThem;

  /// No description provided for @talkingStageInterestQualityQuestion.
  ///
  /// In en, this message translates to:
  /// **'How real does the interest feel to you right now?'**
  String get talkingStageInterestQualityQuestion;

  /// No description provided for @talkingStageInterestQualityReserved.
  ///
  /// In en, this message translates to:
  /// **'Held back'**
  String get talkingStageInterestQualityReserved;

  /// No description provided for @talkingStageInterestQualityHardToRead.
  ///
  /// In en, this message translates to:
  /// **'I can\'t really read it'**
  String get talkingStageInterestQualityHardToRead;

  /// No description provided for @talkingStageInterestQualityFeelsGenuine.
  ///
  /// In en, this message translates to:
  /// **'It feels real'**
  String get talkingStageInterestQualityFeelsGenuine;

  /// No description provided for @talkingStageContactConsistencyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How steady is the contact really?'**
  String get talkingStageContactConsistencyQuestion;

  /// No description provided for @talkingStageContactConsistencyKeepsBreaking.
  ///
  /// In en, this message translates to:
  /// **'It keeps dropping off'**
  String get talkingStageContactConsistencyKeepsBreaking;

  /// No description provided for @talkingStageContactConsistencyComesInWaves.
  ///
  /// In en, this message translates to:
  /// **'It comes and goes'**
  String get talkingStageContactConsistencyComesInWaves;

  /// No description provided for @talkingStageContactConsistencyStable.
  ///
  /// In en, this message translates to:
  /// **'It\'s fairly steady'**
  String get talkingStageContactConsistencyStable;

  /// No description provided for @talkingStageBlockadeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Why does this still feel so unclear?'**
  String get talkingStageBlockadeQuestion;

  /// No description provided for @talkingStageBlockadeTooLittleKnowledge.
  ///
  /// In en, this message translates to:
  /// **'We still don\'t really know each other'**
  String get talkingStageBlockadeTooLittleKnowledge;

  /// No description provided for @talkingStageBlockadeOneKeepsDistance.
  ///
  /// In en, this message translates to:
  /// **'One of us keeps holding back'**
  String get talkingStageBlockadeOneKeepsDistance;

  /// No description provided for @talkingStageBlockadeUnclearIfMutual.
  ///
  /// In en, this message translates to:
  /// **'I still can\'t tell if it\'s mutual'**
  String get talkingStageBlockadeUnclearIfMutual;

  /// No description provided for @talkingStageDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where does this honestly seem to be going?'**
  String get talkingStageDirectionQuestion;

  /// No description provided for @talkingStageDirectionStagnating.
  ///
  /// In en, this message translates to:
  /// **'It\'s stalling'**
  String get talkingStageDirectionStagnating;

  /// No description provided for @talkingStageDirectionHardToRead.
  ///
  /// In en, this message translates to:
  /// **'I can\'t read it'**
  String get talkingStageDirectionHardToRead;

  /// No description provided for @talkingStageDirectionMovingForward.
  ///
  /// In en, this message translates to:
  /// **'It\'s moving forward'**
  String get talkingStageDirectionMovingForward;

  /// No description provided for @situationshipClarityQuestion.
  ///
  /// In en, this message translates to:
  /// **'How clearly have you actually defined this?'**
  String get situationshipClarityQuestion;

  /// No description provided for @situationshipClarityNeverSpoken.
  ///
  /// In en, this message translates to:
  /// **'We\'ve never really talked about it'**
  String get situationshipClarityNeverSpoken;

  /// No description provided for @situationshipClarityHintedNotNamed.
  ///
  /// In en, this message translates to:
  /// **'It\'s been hinted at, never named'**
  String get situationshipClarityHintedNotNamed;

  /// No description provided for @situationshipClarityBothKnow.
  ///
  /// In en, this message translates to:
  /// **'We both know what this is'**
  String get situationshipClarityBothKnow;

  /// No description provided for @situationshipCommitmentAvoidanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who is really avoiding commitment here?'**
  String get situationshipCommitmentAvoidanceQuestion;

  /// No description provided for @situationshipCommitmentAvoidanceThemMore.
  ///
  /// In en, this message translates to:
  /// **'Mostly them'**
  String get situationshipCommitmentAvoidanceThemMore;

  /// No description provided for @situationshipCommitmentAvoidanceBothAvoiding.
  ///
  /// In en, this message translates to:
  /// **'Honestly, both of us'**
  String get situationshipCommitmentAvoidanceBothAvoiding;

  /// No description provided for @situationshipCommitmentAvoidanceMeMore.
  ///
  /// In en, this message translates to:
  /// **'Mostly me'**
  String get situationshipCommitmentAvoidanceMeMore;

  /// No description provided for @situationshipEmotionalBalanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who is more emotionally in this?'**
  String get situationshipEmotionalBalanceQuestion;

  /// No description provided for @situationshipEmotionalBalanceIInvestMore.
  ///
  /// In en, this message translates to:
  /// **'I am'**
  String get situationshipEmotionalBalanceIInvestMore;

  /// No description provided for @situationshipEmotionalBalanceRoughlyEqual.
  ///
  /// In en, this message translates to:
  /// **'It feels balanced'**
  String get situationshipEmotionalBalanceRoughlyEqual;

  /// No description provided for @situationshipEmotionalBalanceTheyInvestMore.
  ///
  /// In en, this message translates to:
  /// **'They are'**
  String get situationshipEmotionalBalanceTheyInvestMore;

  /// No description provided for @situationshipStayReasonQuestion.
  ///
  /// In en, this message translates to:
  /// **'Why are you still holding on to this?'**
  String get situationshipStayReasonQuestion;

  /// No description provided for @situationshipStayReasonConnectionFeelsReal.
  ///
  /// In en, this message translates to:
  /// **'Because it feels real to me'**
  String get situationshipStayReasonConnectionFeelsReal;

  /// No description provided for @situationshipStayReasonFearOfLosingIt.
  ///
  /// In en, this message translates to:
  /// **'Because I\'m scared to lose it'**
  String get situationshipStayReasonFearOfLosingIt;

  /// No description provided for @situationshipStayReasonHopingItSelfResolves.
  ///
  /// In en, this message translates to:
  /// **'Because I keep hoping it will sort itself out'**
  String get situationshipStayReasonHopingItSelfResolves;

  /// No description provided for @situationshipDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is this actually doing right now?'**
  String get situationshipDirectionQuestion;

  /// No description provided for @situationshipDirectionGoingInCircles.
  ///
  /// In en, this message translates to:
  /// **'Going in circles'**
  String get situationshipDirectionGoingInCircles;

  /// No description provided for @situationshipDirectionHardToGrasp.
  ///
  /// In en, this message translates to:
  /// **'Staying hard to hold onto'**
  String get situationshipDirectionHardToGrasp;

  /// No description provided for @situationshipDirectionSlowlyMoving.
  ///
  /// In en, this message translates to:
  /// **'Slowly moving somewhere'**
  String get situationshipDirectionSlowlyMoving;

  /// No description provided for @breakupInitiativeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who ended it?'**
  String get breakupInitiativeQuestion;

  /// No description provided for @breakupInitiativeMutual.
  ///
  /// In en, this message translates to:
  /// **'It was mutual'**
  String get breakupInitiativeMutual;

  /// No description provided for @breakupContactQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much contact do you still have now?'**
  String get breakupContactQuestion;

  /// No description provided for @breakupContactNone.
  ///
  /// In en, this message translates to:
  /// **'None at all'**
  String get breakupContactNone;

  /// No description provided for @breakupContactSporadic.
  ///
  /// In en, this message translates to:
  /// **'Off and on'**
  String get breakupContactSporadic;

  /// No description provided for @breakupContactRegular.
  ///
  /// In en, this message translates to:
  /// **'Still fairly regular'**
  String get breakupContactRegular;

  /// No description provided for @breakupUnresolvedQuestion.
  ///
  /// In en, this message translates to:
  /// **'What still feels unfinished for you?'**
  String get breakupUnresolvedQuestion;

  /// No description provided for @breakupEmotionalStandQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where are you emotionally right now?'**
  String get breakupEmotionalStandQuestion;

  /// No description provided for @breakupEmotionalStandMovingOn.
  ///
  /// In en, this message translates to:
  /// **'I\'m moving on'**
  String get breakupEmotionalStandMovingOn;

  /// No description provided for @breakupEmotionalStandBackAndForth.
  ///
  /// In en, this message translates to:
  /// **'I keep going back and forth'**
  String get breakupEmotionalStandBackAndForth;

  /// No description provided for @breakupEmotionalStandWantItBack.
  ///
  /// In en, this message translates to:
  /// **'I still want it back'**
  String get breakupEmotionalStandWantItBack;

  /// No description provided for @breakupDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is this doing to you right now?'**
  String get breakupDirectionQuestion;

  /// No description provided for @relationshipChangeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What has changed most in the relationship lately?'**
  String get relationshipChangeQuestion;

  /// No description provided for @relationshipChangeStable.
  ///
  /// In en, this message translates to:
  /// **'It still feels stable'**
  String get relationshipChangeStable;

  /// No description provided for @relationshipChangeDriftedApart.
  ///
  /// In en, this message translates to:
  /// **'We\'ve been drifting apart'**
  String get relationshipChangeDriftedApart;

  /// No description provided for @relationshipDoubtQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your real doubt about this relationship?'**
  String get relationshipDoubtQuestion;

  /// No description provided for @relationshipDirectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'If nothing changes, where does this seem to be going?'**
  String get relationshipDirectionQuestion;

  /// No description provided for @relationshipDirectionWorkingOnIt.
  ///
  /// In en, this message translates to:
  /// **'We\'re still working on it'**
  String get relationshipDirectionWorkingOnIt;

  /// No description provided for @scanSubmitLabel.
  ///
  /// In en, this message translates to:
  /// **'See it clearly'**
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
  /// **'What’s going on here'**
  String get resultsHeadlineCardLabel;

  /// No description provided for @resultsTensionCardTitle.
  ///
  /// In en, this message translates to:
  /// **'This is where it gets difficult'**
  String get resultsTensionCardTitle;

  /// No description provided for @resultsPotentialCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s still pulling you toward this'**
  String get resultsPotentialCardTitle;

  /// No description provided for @resultsLockedPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'What the reading still needs to tell you'**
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

  /// No description provided for @resultsSignalProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Six dimensions of how this connection is working right now.'**
  String get resultsSignalProfileSubtitle;

  /// No description provided for @resultsInShortTitle.
  ///
  /// In en, this message translates to:
  /// **'In short'**
  String get resultsInShortTitle;

  /// No description provided for @resultsScoreSummaryPullStronger.
  ///
  /// In en, this message translates to:
  /// **'The pull is stronger than the friction here.'**
  String get resultsScoreSummaryPullStronger;

  /// No description provided for @resultsScoreSummaryFrictionStronger.
  ///
  /// In en, this message translates to:
  /// **'The friction is outpacing what\'s pulling you together.'**
  String get resultsScoreSummaryFrictionStronger;

  /// No description provided for @resultsScoreSummaryBalanced.
  ///
  /// In en, this message translates to:
  /// **'The pull and friction are closely matched — that\'s the tension.'**
  String get resultsScoreSummaryBalanced;

  /// No description provided for @resultsUnlockCta.
  ///
  /// In en, this message translates to:
  /// **'Unlock my full reading'**
  String get resultsUnlockCta;

  /// No description provided for @premiumReportTitle.
  ///
  /// In en, this message translates to:
  /// **'What’s really behind this'**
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
  /// **'See what is really happening'**
  String get paywallTitle;

  /// No description provided for @paywallHeadline.
  ///
  /// In en, this message translates to:
  /// **'You can feel there’s more here.'**
  String get paywallHeadline;

  /// No description provided for @paywallBody.
  ///
  /// In en, this message translates to:
  /// **'See what’s really behind this, what throws it off, and what matters next.'**
  String get paywallBody;

  /// No description provided for @paywallRelevanceText.
  ///
  /// In en, this message translates to:
  /// **'This offer is prepared for {personA} and {personB}.'**
  String paywallRelevanceText(Object personA, Object personB);

  /// No description provided for @paywallSingleUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock this reading'**
  String get paywallSingleUnlockTitle;

  /// No description provided for @paywallSingleUnlockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For this one connection — right now.'**
  String get paywallSingleUnlockSubtitle;

  /// No description provided for @paywallSingleUnlockLabel.
  ///
  /// In en, this message translates to:
  /// **'See the full picture'**
  String get paywallSingleUnlockLabel;

  /// No description provided for @paywallSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited clarity'**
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
  /// **'Get clarity without limits'**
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
  /// **'Getting to know each other'**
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
  /// **'Can I actually trust this person?'**
  String get concernTrust;

  /// No description provided for @concernMixedSignals.
  ///
  /// In en, this message translates to:
  /// **'Why are the signals so mixed?'**
  String get concernMixedSignals;

  /// No description provided for @concernFuturePotential.
  ///
  /// In en, this message translates to:
  /// **'Does this actually have a future?'**
  String get concernFuturePotential;

  /// No description provided for @concernCommitment.
  ///
  /// In en, this message translates to:
  /// **'Why won\'t they commit?'**
  String get concernCommitment;

  /// No description provided for @concernEmotionalDistance.
  ///
  /// In en, this message translates to:
  /// **'Why does something feel off?'**
  String get concernEmotionalDistance;

  /// No description provided for @concernReunion.
  ///
  /// In en, this message translates to:
  /// **'Why can\'t I let go?'**
  String get concernReunion;

  /// No description provided for @concernRedFlags.
  ///
  /// In en, this message translates to:
  /// **'Am I ignoring red flags?'**
  String get concernRedFlags;

  /// No description provided for @concernGeneral.
  ///
  /// In en, this message translates to:
  /// **'I just need clarity'**
  String get concernGeneral;

  /// No description provided for @breakupInitiativeMe.
  ///
  /// In en, this message translates to:
  /// **'I did'**
  String get breakupInitiativeMe;

  /// No description provided for @breakupInitiativeThem.
  ///
  /// In en, this message translates to:
  /// **'They did'**
  String get breakupInitiativeThem;

  /// No description provided for @breakupUnresolvedNothing.
  ///
  /// In en, this message translates to:
  /// **'Honestly, not much'**
  String get breakupUnresolvedNothing;

  /// No description provided for @breakupUnresolvedFeelings.
  ///
  /// In en, this message translates to:
  /// **'The feelings are still there'**
  String get breakupUnresolvedFeelings;

  /// No description provided for @breakupUnresolvedConflict.
  ///
  /// In en, this message translates to:
  /// **'There\'s still a real conflict'**
  String get breakupUnresolvedConflict;

  /// No description provided for @breakupDirectionClearing.
  ///
  /// In en, this message translates to:
  /// **'It\'s becoming clearer'**
  String get breakupDirectionClearing;

  /// No description provided for @breakupDirectionUnclear.
  ///
  /// In en, this message translates to:
  /// **'It\'s still unresolved'**
  String get breakupDirectionUnclear;

  /// No description provided for @breakupDirectionPulling.
  ///
  /// In en, this message translates to:
  /// **'It keeps pulling me back in'**
  String get breakupDirectionPulling;

  /// No description provided for @relationshipChangeTensions.
  ///
  /// In en, this message translates to:
  /// **'The tension feels real now'**
  String get relationshipChangeTensions;

  /// No description provided for @relationshipConflictQuestion.
  ///
  /// In en, this message translates to:
  /// **'What usually happens when something is wrong?'**
  String get relationshipConflictQuestion;

  /// No description provided for @relationshipConflictAddress.
  ///
  /// In en, this message translates to:
  /// **'We talk about it'**
  String get relationshipConflictAddress;

  /// No description provided for @relationshipConflictAvoid.
  ///
  /// In en, this message translates to:
  /// **'We avoid it'**
  String get relationshipConflictAvoid;

  /// No description provided for @relationshipConflictEscalate.
  ///
  /// In en, this message translates to:
  /// **'It escalates or never really goes away'**
  String get relationshipConflictEscalate;

  /// No description provided for @relationshipClosenessQuestion.
  ///
  /// In en, this message translates to:
  /// **'How close do you actually feel right now?'**
  String get relationshipClosenessQuestion;

  /// No description provided for @relationshipClosenessClose.
  ///
  /// In en, this message translates to:
  /// **'Close and connected'**
  String get relationshipClosenessClose;

  /// No description provided for @relationshipClosenessFluctuating.
  ///
  /// In en, this message translates to:
  /// **'It keeps shifting'**
  String get relationshipClosenessFluctuating;

  /// No description provided for @relationshipClosenessDistant.
  ///
  /// In en, this message translates to:
  /// **'Clearly distant'**
  String get relationshipClosenessDistant;

  /// No description provided for @relationshipDoubtAligned.
  ///
  /// In en, this message translates to:
  /// **'I think we still want the same thing'**
  String get relationshipDoubtAligned;

  /// No description provided for @relationshipDoubtChanged.
  ///
  /// In en, this message translates to:
  /// **'I feel like one of us has changed'**
  String get relationshipDoubtChanged;

  /// No description provided for @relationshipDoubtFoundation.
  ///
  /// In en, this message translates to:
  /// **'I think the foundation is still there'**
  String get relationshipDoubtFoundation;

  /// No description provided for @relationshipDirectionUnclear.
  ///
  /// In en, this message translates to:
  /// **'I really can\'t tell'**
  String get relationshipDirectionUnclear;

  /// No description provided for @relationshipDirectionDrifting.
  ///
  /// In en, this message translates to:
  /// **'It feels like it\'s drifting'**
  String get relationshipDirectionDrifting;

  /// No description provided for @placeholderLabel.
  ///
  /// In en, this message translates to:
  /// **'Not yet available'**
  String get placeholderLabel;

  /// No description provided for @onboardingNameLabel.
  ///
  /// In en, this message translates to:
  /// **'What\'s your name?'**
  String get onboardingNameLabel;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingStepOne.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2'**
  String get onboardingStepOne;

  /// No description provided for @onboardingStepTwo.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 2'**
  String get onboardingStepTwo;

  /// No description provided for @onboardingStepThree.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3'**
  String get onboardingStepThree;

  /// No description provided for @onboardingIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'See faster where you really stand with this person.'**
  String get onboardingIntroTitle;

  /// No description provided for @onboardingIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Understand faster why you keep thinking about this person and where things are getting difficult.'**
  String get onboardingIntroBody;

  /// No description provided for @onboardingIntroCardOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalized connection scans'**
  String get onboardingIntroCardOneTitle;

  /// No description provided for @onboardingIntroCardOneBody.
  ///
  /// In en, this message translates to:
  /// **'Start with two names and get a clear, guided reading instead of a generic horoscope feed.'**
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
  /// **'Clarity, not false certainty.'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This app helps you make sense of your situation, but it does not replace professional psychological, medical, or legal advice.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerCheckboxLabel.
  ///
  /// In en, this message translates to:
  /// **'I understand that this app is for self-reflection and does not replace professional advice.'**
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
  /// **'Choose the app language here.'**
  String get settingsBody;

  /// No description provided for @settingsResetOnboardingLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset onboarding for testing'**
  String get settingsResetOnboardingLabel;

  /// No description provided for @legalTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalTitle;

  /// No description provided for @legalBody.
  ///
  /// In en, this message translates to:
  /// **'Find legal information, support, and purchase restore here.'**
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
