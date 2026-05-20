import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/analytics/analytics_events.dart';
import '../../../core/analytics/analytics_service.dart';
import '../../../shared/widgets/app_background_painter.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/signal_radar_chart.dart';
import '../domain/signal_profile.dart';
import 'current_scan_draft_provider.dart';
import 'widgets/locked_premium_preview_section.dart';
import 'widgets/teaser_summary_card.dart';

class TeaserResultScreen extends ConsumerStatefulWidget {
  const TeaserResultScreen({super.key});

  @override
  ConsumerState<TeaserResultScreen> createState() => _TeaserResultScreenState();
}

class _TeaserResultScreenState extends ConsumerState<TeaserResultScreen>
    with SingleTickerProviderStateMixin {
  var _trackedView = false;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_trackedView) return;
    final draft = ref.read(currentScanDraftProvider);
    if (draft == null) return;
    _trackedView = true;
    unawaited(
      ref.read(analyticsServiceProvider).track(AnalyticsEvent.teaserViewed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final draft = ref.watch(currentScanDraftProvider);

    return Stack(
      children: [
        const Positioned.fill(
          child: CustomPaint(painter: AppBackgroundPainter()),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.goNamed(AppRoute.home.name);
                }
              },
            ),
          ),
          body: draft == null
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: EmptyState(
                      title: l10n.resultsDraftMissingTitle,
                      body: l10n.resultsDraftMissingBody,
                    ),
                  ),
                )
              : FadeTransition(
                  opacity: _fadeIn,
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: _HeroSection(
                          profile: draft.signalProfile,
                          personAName: draft.input.personAName,
                          personBName: draft.input.personBName,
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            TeaserSummaryCard(
                              title: l10n.resultsTensionCardTitle,
                              body: draft.insightTeaser.tensionLine,
                              icon: Icons.bolt_outlined,
                            ),
                            const SizedBox(height: 12),
                            TeaserSummaryCard(
                              title: l10n.resultsPotentialCardTitle,
                              body: draft.insightTeaser.potentialLine,
                              icon: Icons.favorite_border,
                            ),
                            if (draft.coreDynamic != null) ...[
                              const SizedBox(height: 12),
                              _FreeDynamicCard(
                                title: draft.coreDynamic!.title,
                                body: draft.coreDynamic!.body,
                              ),
                            ],
                            const SizedBox(height: 24),
                            LockedPremiumPreviewSection(
                              title: l10n.resultsLockedPreviewTitle,
                              body: draft.insightTeaser.lockedHook,
                              previewItems: draft.insightTeaser.lockedItems,
                              previewButtonLabel: l10n.resultsUnlockCta,
                              onUnlockPressed: () async {
                                await ref
                                    .read(analyticsServiceProvider)
                                    .track(AnalyticsEvent.teaserUnlockTapped);
                                if (context.mounted) {
                                  context.goNamed(AppRoute.paywall.name);
                                }
                              },
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

// ─── Hero Section ────────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.profile,
    required this.personAName,
    required this.personBName,
  });

  final SignalProfile profile;
  final String personAName;
  final String personBName;

  static int _compatibilityScore(SignalProfile p) {
    // weighted: positive signals up, friction signals down
    final positive = (p.attraction * 1.4 +
            p.emotionalAlignment * 1.2 +
            p.futurePull * 1.1) /
        3.7;
    final friction = (p.tension * 0.7 + p.trustFriction * 0.8 + p.imbalance * 0.6) / 2.1;
    return ((positive * 0.65 + (100 - friction) * 0.35)).round().clamp(0, 100);
  }

  // dominant color based on profile — attraction/future = purple, tension = warm red
  static Color _glowColor(SignalProfile p) {
    final warmScore = (p.tension + p.imbalance) / 2;
    final coolScore = (p.attraction + p.futurePull) / 2;
    if (warmScore > 65 && warmScore > coolScore) {
      return const Color(0xFFE05A7A); // warm rose
    }
    return AppColors.primaryAccent; // default purple
  }

  @override
  Widget build(BuildContext context) {
    final score = _compatibilityScore(profile);
    final glow = _glowColor(profile);
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    final screenW = MediaQuery.of(context).size.width;

    return SizedBox(
      width: screenW,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ambient glow behind chart
          Positioned(
            top: 60,
            child: _GlowOrb(color: glow, size: screenW * 0.75),
          ),
          Column(
            children: [
              const SizedBox(height: 80), // space for back button
              // Names row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    personAName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      '×',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                  Text(
                    personBName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Big score
              _AnimatedScore(score: score, glowColor: glow),
              Text(
                isGerman ? 'Kompatibilität' : 'Compatibility',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textMuted,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              // Radar chart — full width, no card border
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 10),
                      child: Text(
                        isGerman
                            ? 'Signal-Profil'
                            : 'Signal Profile',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.secondaryAccent,
                        ),
                      ),
                    ),
                    SignalRadarChart(profile: profile),
                  ],
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Animated Score ──────────────────────────────────────────────────────────

class _AnimatedScore extends StatefulWidget {
  const _AnimatedScore({required this.score, required this.glowColor});
  final int score;
  final Color glowColor;

  @override
  State<_AnimatedScore> createState() => _AnimatedScoreState();
}

class _AnimatedScoreState extends State<_AnimatedScore>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        final displayed = (_anim.value * widget.score).round();
        return Stack(
          alignment: Alignment.center,
          children: [
            // soft glow ring
            Container(
              width: 136,
              height: 136,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.glowColor.withValues(alpha: 0.22 * _anim.value),
                    blurRadius: 48,
                    spreadRadius: 8,
                  ),
                ],
              ),
            ),
            // arc painter
            CustomPaint(
              size: const Size(128, 128),
              painter: _ArcPainter(
                progress: _anim.value,
                score: widget.score,
                color: widget.glowColor,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$displayed',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
                Text(
                  '/ 100',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter({
    required this.progress,
    required this.score,
    required this.color,
  });
  final double progress;
  final int score;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;
    const startAngle = -math.pi / 2;

    // track
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0,
      2 * math.pi,
      false,
      Paint()
        ..color = AppColors.cardBorder
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    // filled arc
    final sweepAngle = 2 * math.pi * (score / 100) * progress;
    if (sweepAngle > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.progress != progress || old.score != score;
}

// ─── Glow Orb ────────────────────────────────────────────────────────────────

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: 0.10),
            color.withValues(alpha: 0.03),
            Colors.transparent,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

// ─── Free Dynamic Card ───────────────────────────────────────────────────────

class _FreeDynamicCard extends StatelessWidget {
  const _FreeDynamicCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.primaryAccent.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: AppColors.primaryAccent.withValues(alpha: 0.3),
                  width: 0.5,
                ),
              ),
              child: Text(
                isGerman ? 'Kostenlos' : 'Free insight',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primaryAccent,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
