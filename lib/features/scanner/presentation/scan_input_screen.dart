import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../domain/breakup_enums.dart';
import '../domain/crush_signal_enums.dart';
import '../domain/current_concern.dart';
import '../domain/relationship_enums.dart';
import '../domain/relationship_type.dart';
import '../domain/scan_input.dart';
import '../domain/situationship_enums.dart';
import '../domain/talking_stage_enums.dart';
import 'scan_option_localizations.dart';
import 'scanner_form_provider.dart';
import 'widgets/scan_chip_question.dart';
import 'widgets/scanner_date_field.dart';

/// Geführter Scan-Wizard: eine Frage pro Screen, Auto-Weiter bei
/// Chip-Antworten, Zusammenfassung am Ende.
class ScanInputScreen extends ConsumerStatefulWidget {
  const ScanInputScreen({super.key});

  @override
  ConsumerState<ScanInputScreen> createState() => _ScanInputScreenState();
}

class _ScanInputScreenState extends ConsumerState<ScanInputScreen> {
  late final PageController _pageController;
  late final TextEditingController _personAController;
  late final TextEditingController _personBController;
  late int _currentPage;
  var _advanceScheduled = false;

  static const _pageTurnDuration = Duration(milliseconds: 320);
  static const _autoAdvanceDelay = Duration(milliseconds: 280);
  static const _concernPageIndex = 3;

  @override
  void initState() {
    super.initState();
    final input = ref.read(scannerFormProvider).input;
    _personAController = TextEditingController(text: input.personAName);
    _personBController = TextEditingController(text: input.personBName);
    // Verlaufs-Check-Prefill (Person B + Typ gesetzt): direkt zum Anliegen
    _currentPage =
        input.personBName.isNotEmpty && input.relationshipType != null
        ? _concernPageIndex
        : 0;
    _pageController = PageController(initialPage: _currentPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _personAController.dispose();
    _personBController.dispose();
    super.dispose();
  }

  void _goTo(int page, int stepCount) {
    final target = page.clamp(0, stepCount - 1);
    if (target == _currentPage) return;
    setState(() => _currentPage = target);
    _pageController.animateToPage(
      target,
      duration: _pageTurnDuration,
      curve: Curves.easeOutCubic,
    );
  }

  void _scheduleAdvance(int stepCount) {
    if (_advanceScheduled) return;
    _advanceScheduled = true;
    Future.delayed(_autoAdvanceDelay, () {
      _advanceScheduled = false;
      if (mounted) {
        _goTo(_currentPage + 1, stepCount);
      }
    });
  }

  Future<void> _selectDate({
    required DateTime? current,
    required ValueChanged<DateTime?> onChanged,
  }) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(now.year - 25),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  void _submit(int stepCount) {
    final controller = ref.read(scannerFormProvider.notifier);
    final success = controller.submit(Localizations.localeOf(context));
    if (success) {
      context.goNamed(AppRoute.results.name);
    } else {
      // Sicherheitsnetz: fehlende Namen → zurück zum Anfang
      _goTo(0, stepCount);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDe = Localizations.localeOf(context).languageCode == 'de';
    final formState = ref.watch(scannerFormProvider);
    final controller = ref.read(scannerFormProvider.notifier);
    final input = formState.input;
    _syncControllers(input);

    final steps = _buildSteps(l10n, isDe, input, controller);
    final page = _currentPage.clamp(0, steps.length - 1);

    return PopScope(
      canPop: page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _goTo(page - 1, steps.length);
        }
      },
      child: AppScaffold(
        title: l10n.scanScreenTitle,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            if (page > 0) {
              _goTo(page - 1, steps.length);
            } else if (context.canPop()) {
              context.pop();
            } else {
              context.goNamed(AppRoute.home.name);
            }
          },
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _WizardProgress(
              current: page + 1,
              total: steps.length,
              label: isDe
                  ? 'Schritt ${page + 1} von ${steps.length}'
                  : 'Step ${page + 1} of ${steps.length}',
            ),
            const SizedBox(height: 20),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: steps,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _syncControllers(ScanInput input) {
    if (_personAController.text != input.personAName) {
      _personAController.value = TextEditingValue(
        text: input.personAName,
        selection: TextSelection.collapsed(offset: input.personAName.length),
      );
    }
    if (_personBController.text != input.personBName) {
      _personBController.value = TextEditingValue(
        text: input.personBName,
        selection: TextSelection.collapsed(offset: input.personBName.length),
      );
    }
  }

  List<Widget> _buildSteps(
    AppLocalizations l10n,
    bool isDe,
    ScanInput input,
    ScannerFormController controller,
  ) {
    final questionSteps = _questionStepsFor(l10n, input, controller);
    final stepCount = 4 + questionSteps.length + 2;
    final continueLabel = isDe ? 'Weiter' : 'Continue';

    return [
      _NameStep(
        headline: l10n.scanYourNameLabel,
        microcopy: l10n.scanNameMicrocopy,
        controller: _personAController,
        continueLabel: continueLabel,
        canContinue: input.personAName.isNotEmpty,
        onChanged: controller.updatePersonAName,
        onContinue: () => _goTo(1, stepCount),
      ),
      _NameStep(
        headline: l10n.scanOtherPersonLabel,
        microcopy: l10n.scanScreenIntro,
        controller: _personBController,
        continueLabel: continueLabel,
        canContinue: input.personBName.isNotEmpty,
        onChanged: controller.updatePersonBName,
        onContinue: () => _goTo(2, stepCount),
      ),
      _ChipStep<RelationshipType>(
        headline: l10n.scanRelationshipTypeLabel,
        options: RelationshipType.values
            .where((type) => type != RelationshipType.undefined)
            .toList(growable: false),
        selectedValue: input.relationshipType,
        labelBuilder: (value) => value.localizedLabel(l10n),
        onChanged: (value) {
          controller.updateRelationshipType(value);
          if (value != null) {
            // Alle Typen haben 5 Fragen: 4 feste Schritte + 5 Fragen + 2
            _scheduleAdvance(11);
          }
        },
      ),
      _ChipStep<CurrentConcern>(
        headline: l10n.scanConcernLabel,
        options: CurrentConcern.values,
        selectedValue: input.currentConcern,
        labelBuilder: (value) => value.localizedLabel(l10n),
        onChanged: (value) {
          controller.updateCurrentConcern(value);
          if (value != null) {
            _scheduleAdvance(stepCount);
          }
        },
      ),
      ...questionSteps,
      _BirthdayStep(
        headline: l10n.scanBirthdayMicrocopy,
        skipLabel:
            input.personABirthday == null && input.personBBirthday == null
            ? (isDe ? 'Überspringen' : 'Skip')
            : continueLabel,
        personAField: ScannerDateField(
          label: l10n.scanYourBirthdayLabel,
          localeName: Localizations.localeOf(context).toString(),
          clearLabel: l10n.scanClearDateLabel,
          value: input.personABirthday,
          onSelectDate: () => _selectDate(
            current: input.personABirthday,
            onChanged: controller.updatePersonABirthday,
          ),
          onClear: () => controller.updatePersonABirthday(null),
        ),
        personBField: ScannerDateField(
          label: l10n.scanOtherBirthdayLabel,
          localeName: Localizations.localeOf(context).toString(),
          clearLabel: l10n.scanClearDateLabel,
          value: input.personBBirthday,
          onSelectDate: () => _selectDate(
            current: input.personBBirthday,
            onChanged: controller.updatePersonBBirthday,
          ),
          onClear: () => controller.updatePersonBBirthday(null),
        ),
        onContinue: () => _goTo(stepCount - 1, stepCount),
      ),
      _SummaryStep(
        isDe: isDe,
        input: input,
        answeredCount: _answeredCount(input),
        submitLabel: l10n.scanSubmitLabel,
        typeLabel: input.relationshipType?.localizedLabel(l10n),
        onSubmit: () => _submit(stepCount),
      ),
    ];
  }

  List<Widget> _questionStepsFor(
    AppLocalizations l10n,
    ScanInput input,
    ScannerFormController controller,
  ) {
    // Schrittzahl bei Typen mit Fragen: 4 Basis + 5 Fragen + Geburtstage + Summary
    const withQuestions = 11;

    Widget chipStep<T>({
      required String headline,
      required List<T> options,
      required T? selected,
      required String Function(T) labelBuilder,
      required void Function(T?) update,
    }) {
      return _ChipStep<T>(
        headline: headline,
        options: options,
        selectedValue: selected,
        labelBuilder: labelBuilder,
        onChanged: (value) {
          update(value);
          if (value != null) {
            _scheduleAdvance(withQuestions);
          }
        },
      );
    }

    switch (input.relationshipType) {
      case RelationshipType.crush:
        return [
          chipStep<ContactFrequency>(
            headline: l10n.crushContactFrequencyQuestion,
            options: ContactFrequency.values,
            selected: input.contactFrequency,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateContactFrequency,
          ),
          chipStep<PersonReaction>(
            headline: l10n.crushPersonReactionQuestion,
            options: PersonReaction.values,
            selected: input.personReaction,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updatePersonReaction,
          ),
          chipStep<SignalClarity>(
            headline: l10n.crushSignalClarityQuestion,
            options: SignalClarity.values,
            selected: input.signalClarity,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateSignalClarity,
          ),
          chipStep<BlockadeType>(
            headline: l10n.crushBlockadeTypeQuestion,
            options: BlockadeType.values,
            selected: input.blockadeType,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBlockadeType,
          ),
          chipStep<SituationDirection>(
            headline: l10n.crushSituationDirectionQuestion,
            options: SituationDirection.values,
            selected: input.situationDirection,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateSituationDirection,
          ),
        ];
      // Dating nutzt die Kennenlern-Fragen; Erkennung und Scoring behandeln
      // Dating bereits wie Kennenlernen.
      case RelationshipType.talkingStage:
      case RelationshipType.dating:
        return [
          chipStep<ContactInitiative>(
            headline: l10n.talkingStageContactInitiativeQuestion,
            options: ContactInitiative.values,
            selected: input.contactInitiative,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateContactInitiative,
          ),
          chipStep<InterestQuality>(
            headline: l10n.talkingStageInterestQualityQuestion,
            options: InterestQuality.values,
            selected: input.interestQuality,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateInterestQuality,
          ),
          chipStep<ContactConsistency>(
            headline: l10n.talkingStageContactConsistencyQuestion,
            options: ContactConsistency.values,
            selected: input.contactConsistency,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateContactConsistency,
          ),
          chipStep<TalkingStageBlockade>(
            headline: l10n.talkingStageBlockadeQuestion,
            options: TalkingStageBlockade.values,
            selected: input.talkingStageBlockade,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateTalkingStageBlockade,
          ),
          chipStep<TalkingStageDirection>(
            headline: l10n.talkingStageDirectionQuestion,
            options: TalkingStageDirection.values,
            selected: input.talkingStageDirection,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateTalkingStageDirection,
          ),
        ];
      case RelationshipType.situationship:
        return [
          chipStep<SituationshipClarity>(
            headline: l10n.situationshipClarityQuestion,
            options: SituationshipClarity.values,
            selected: input.situationshipClarity,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateSituationshipClarity,
          ),
          chipStep<CommitmentAvoidance>(
            headline: l10n.situationshipCommitmentAvoidanceQuestion,
            options: CommitmentAvoidance.values,
            selected: input.commitmentAvoidance,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateCommitmentAvoidance,
          ),
          chipStep<EmotionalBalance>(
            headline: l10n.situationshipEmotionalBalanceQuestion,
            options: EmotionalBalance.values,
            selected: input.emotionalBalance,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateEmotionalBalance,
          ),
          chipStep<StayReason>(
            headline: l10n.situationshipStayReasonQuestion,
            options: StayReason.values,
            selected: input.stayReason,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateStayReason,
          ),
          chipStep<SituationshipDirection>(
            headline: l10n.situationshipDirectionQuestion,
            options: SituationshipDirection.values,
            selected: input.situationshipDirection,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateSituationshipDirection,
          ),
        ];
      case RelationshipType.breakupEx:
        return [
          chipStep<BreakupInitiative>(
            headline: l10n.breakupInitiativeQuestion,
            options: BreakupInitiative.values,
            selected: input.breakupInitiative,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBreakupInitiative,
          ),
          chipStep<BreakupContact>(
            headline: l10n.breakupContactQuestion,
            options: BreakupContact.values,
            selected: input.breakupContact,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBreakupContact,
          ),
          chipStep<BreakupUnresolved>(
            headline: l10n.breakupUnresolvedQuestion,
            options: BreakupUnresolved.values,
            selected: input.breakupUnresolved,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBreakupUnresolved,
          ),
          chipStep<BreakupEmotionalStand>(
            headline: l10n.breakupEmotionalStandQuestion,
            options: BreakupEmotionalStand.values,
            selected: input.breakupEmotionalStand,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBreakupEmotionalStand,
          ),
          chipStep<BreakupDirection>(
            headline: l10n.breakupDirectionQuestion,
            options: BreakupDirection.values,
            selected: input.breakupDirection,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateBreakupDirection,
          ),
        ];
      case RelationshipType.relationship:
        return [
          chipStep<RelationshipChange>(
            headline: l10n.relationshipChangeQuestion,
            options: RelationshipChange.values,
            selected: input.relationshipChange,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateRelationshipChange,
          ),
          chipStep<ConflictStyle>(
            headline: l10n.relationshipConflictQuestion,
            options: ConflictStyle.values,
            selected: input.conflictStyle,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateConflictStyle,
          ),
          chipStep<EmotionalCloseness>(
            headline: l10n.relationshipClosenessQuestion,
            options: EmotionalCloseness.values,
            selected: input.emotionalCloseness,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateEmotionalCloseness,
          ),
          chipStep<RelationshipDoubt>(
            headline: l10n.relationshipDoubtQuestion,
            options: RelationshipDoubt.values,
            selected: input.relationshipDoubt,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateRelationshipDoubt,
          ),
          chipStep<RelationshipDirection>(
            headline: l10n.relationshipDirectionQuestion,
            options: RelationshipDirection.values,
            selected: input.relationshipDirection,
            labelBuilder: (v) => v.localizedLabel(l10n),
            update: controller.updateRelationshipDirection,
          ),
        ];
      case RelationshipType.undefined:
      case null:
        return const [];
    }
  }

  int _answeredCount(ScanInput input) {
    final answers = switch (input.relationshipType) {
      RelationshipType.crush => [
        input.contactFrequency,
        input.personReaction,
        input.signalClarity,
        input.blockadeType,
        input.situationDirection,
      ],
      RelationshipType.talkingStage || RelationshipType.dating => [
        input.contactInitiative,
        input.interestQuality,
        input.contactConsistency,
        input.talkingStageBlockade,
        input.talkingStageDirection,
      ],
      RelationshipType.situationship => [
        input.situationshipClarity,
        input.commitmentAvoidance,
        input.emotionalBalance,
        input.stayReason,
        input.situationshipDirection,
      ],
      RelationshipType.breakupEx => [
        input.breakupInitiative,
        input.breakupContact,
        input.breakupUnresolved,
        input.breakupEmotionalStand,
        input.breakupDirection,
      ],
      RelationshipType.relationship => [
        input.relationshipChange,
        input.conflictStyle,
        input.emotionalCloseness,
        input.relationshipDoubt,
        input.relationshipDirection,
      ],
      _ => const <Object?>[],
    };
    return answers.whereType<Object>().length;
  }
}

// ─── Wizard-Bausteine ────────────────────────────────────────────────────────

class _WizardProgress extends StatelessWidget {
  const _WizardProgress({
    required this.current,
    required this.total,
    required this.label,
  });

  final int current;
  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Stack(
            children: [
              Container(height: 4, color: const Color(0x14FFFFFF)),
              AnimatedFractionallySizedBox(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                widthFactor: current / total,
                child: Container(height: 4, color: AppColors.primaryAccent),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepLayout extends StatelessWidget {
  const _StepLayout({required this.headline, required this.child, this.footer});

  final String headline;
  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  headline,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 24),
                child,
              ],
            ),
          ),
        ),
        if (footer != null) ...[const SizedBox(height: 12), footer!],
      ],
    );
  }
}

class _NameStep extends StatelessWidget {
  const _NameStep({
    required this.headline,
    required this.microcopy,
    required this.controller,
    required this.continueLabel,
    required this.canContinue,
    required this.onChanged,
    required this.onContinue,
  });

  final String headline;
  final String microcopy;
  final TextEditingController controller;
  final String continueLabel;
  final bool canContinue;
  final ValueChanged<String> onChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return _StepLayout(
      headline: headline,
      footer: PrimaryButton(
        label: continueLabel,
        onPressed: canContinue ? onContinue : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            onChanged: onChanged,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) {
              if (canContinue) onContinue();
            },
          ),
          const SizedBox(height: 12),
          Text(
            microcopy,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipStep<T> extends StatelessWidget {
  const _ChipStep({
    required this.headline,
    required this.options,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onChanged,
  });

  final String headline;
  final List<T> options;
  final T? selectedValue;
  final String Function(T value) labelBuilder;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return _StepLayout(
      headline: headline,
      child: ScanChipQuestion<T>(
        label: headline,
        options: options,
        selectedValue: selectedValue,
        labelBuilder: labelBuilder,
        onChanged: onChanged,
        showCard: false,
      ),
    );
  }
}

class _BirthdayStep extends StatelessWidget {
  const _BirthdayStep({
    required this.headline,
    required this.skipLabel,
    required this.personAField,
    required this.personBField,
    required this.onContinue,
  });

  final String headline;
  final String skipLabel;
  final Widget personAField;
  final Widget personBField;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return _StepLayout(
      headline: headline,
      footer: PrimaryButton(label: skipLabel, onPressed: onContinue),
      child: Column(
        children: [
          personAField,
          const SizedBox(height: 12),
          personBField,
        ],
      ),
    );
  }
}

class _SummaryStep extends StatelessWidget {
  const _SummaryStep({
    required this.isDe,
    required this.input,
    required this.answeredCount,
    required this.submitLabel,
    required this.typeLabel,
    required this.onSubmit,
  });

  final bool isDe;
  final ScanInput input;
  final int answeredCount;
  final String submitLabel;
  final String? typeLabel;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      ?typeLabel,
      if (answeredCount > 0)
        isDe ? '$answeredCount Antworten' : '$answeredCount answers',
    ];

    return _StepLayout(
      headline: isDe ? 'Bereit für dein Ergebnis?' : 'Ready for your result?',
      footer: PrimaryButton(label: submitLabel, onPressed: onSubmit),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                input.personAName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '×',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  input.personBName,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.primaryAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (parts.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              parts.join(' · '),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            isDe
                ? 'Deine Antworten bestimmen das Ergebnis. Du kannst jederzeit zurückgehen und etwas ändern.'
                : 'Your answers shape the result. You can go back anytime to change something.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
