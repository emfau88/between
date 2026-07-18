import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../shared/widgets/app_background_painter.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/primary_button.dart';
import '../domain/signal_profile.dart';
import 'current_premium_scan_provider.dart';
import 'widgets/premium_report_section_card.dart';

class PremiumReportScreen extends ConsumerWidget {
  const PremiumReportScreen({super.key});

  // Per-section icon + accent, matched to the fixed order of
  // PremiumInsightReport.sections (coreDynamic, attractionGlue, friction,
  // hiddenImbalance, timingOutlook, guidance, redGreenSummary).
  static const _sectionStyles = <(IconData, Color)>[
    (Icons.hub_outlined, AppColors.primaryAccent),
    (Icons.favorite_outline, Color(0xFFF472B6)),
    (Icons.bolt_outlined, Color(0xFFE8A045)),
    (Icons.balance_outlined, Color(0xFF60A5FA)),
    (Icons.schedule_outlined, Color(0xFF818CF8)),
    (Icons.explore_outlined, AppColors.primaryAccent),
    (Icons.flag_outlined, Color(0xFF34D399)),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final savedScan = ref.watch(currentPremiumScanProvider);

    if (savedScan?.premiumReport == null) {
      return Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: AppBackgroundPainter()),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text(l10n.premiumReportTitle),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: EmptyState(
                  icon: Icons.lock_outline,
                  title: l10n.premiumReportMissingTitle,
                  body: l10n.premiumReportMissingBody,
                ),
              ),
            ),
          ),
        ],
      );
    }

    final report = savedScan!.premiumReport!;
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    final sections = report.sections;

    return Stack(
      children: [
        const Positioned.fill(
          child: CustomPaint(painter: AppBackgroundPainter()),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(l10n.premiumReportTitle),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ReportScoreHeader(
                    profile: savedScan.signalProfile,
                    personAName: savedScan.input.personAName,
                    personBName: savedScan.input.personBName,
                    isGerman: isGerman,
                  ),
                  const SizedBox(height: 24),
                  for (var i = 0; i < sections.length; i++) ...[
                    PremiumReportSectionCard(
                      title: sections[i].title,
                      body: sections[i].body,
                      icon: _sectionStyles[i % _sectionStyles.length].$1,
                      accentColor: _sectionStyles[i % _sectionStyles.length].$2,
                    ),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 12),
                  _ReportFooter(isGerman: isGerman),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Score Header ────────────────────────────────────────────────────────────

class _ReportScoreHeader extends StatelessWidget {
  const _ReportScoreHeader({
    required this.profile,
    required this.personAName,
    required this.personBName,
    required this.isGerman,
  });

  final SignalProfile profile;
  final String personAName;
  final String personBName;
  final bool isGerman;

  static int _attractionScore(SignalProfile p) =>
      ((p.attraction * 1.4 + p.emotionalAlignment * 1.2 + p.futurePull * 1.1) /
              3.7)
          .round()
          .clamp(0, 100);

  static int _frictionScore(SignalProfile p) =>
      ((p.tension * 1.3 + p.trustFriction * 1.1 + p.imbalance * 1.2) / 3.6)
          .round()
          .clamp(0, 100);

  String _summaryText(int attraction, int friction) {
    if (attraction > friction + 15) {
      return isGerman
          ? 'Die Anziehung überwiegt die Reibung.'
          : 'The pull is stronger than the friction here.';
    } else if (friction > attraction + 15) {
      return isGerman
          ? 'Die Reibung überwiegt die Anziehung.'
          : 'The friction is outpacing what\'s pulling you together.';
    } else {
      return isGerman
          ? 'Anziehung und Reibung halten sich die Waage — das erzeugt die Spannung.'
          : 'The pull and friction are closely matched — that\'s the tension.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final attraction = _attractionScore(profile);
    final friction = _frictionScore(profile);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                '$personAName × $personBName',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          isGerman ? 'Deine vollständige Auswertung' : 'Your full reading',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            _ScorePill(
              label: isGerman ? 'Anziehung' : 'Attraction',
              score: attraction,
              color: AppColors.primaryAccent,
            ),
            const SizedBox(width: 12),
            _ScorePill(
              label: isGerman ? 'Reibung' : 'Friction',
              score: friction,
              color: const Color(0xFFE8A045),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          _summaryText(attraction, friction),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontStyle: FontStyle.italic,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _ScorePill extends StatelessWidget {
  const _ScorePill({
    required this.label,
    required this.score,
    required this.color,
  });

  final String label;
  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 0.8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color.withValues(alpha: 0.9),
                letterSpacing: 0.8,
              ),
            ),
            Text(
              '$score',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Footer ──────────────────────────────────────────────────────────────────

class _ReportFooter extends StatelessWidget {
  const _ReportFooter({required this.isGerman});

  final bool isGerman;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          isGerman
              ? 'Du fragst dich noch nach jemand anderem?'
              : 'Wondering about someone else?',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          label: isGerman ? 'Neuen Scan starten' : 'Start a new scan',
          onPressed: () => context.goNamed(AppRoute.scan.name),
        ),
      ],
    );
  }
}
