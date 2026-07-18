import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../domain/composite_scores.dart';
import '../domain/signal_profile.dart';
import 'current_scan_draft_provider.dart';
import 'pending_analysis_intro_provider.dart';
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
  late bool _showIntro;
  late final AnimationController _revealController;

  @override
  void initState() {
    super.initState();
    _showIntro = ref.read(pendingAnalysisIntroProvider);
    if (_showIntro) {
      // Einmal-Flag sofort verbrauchen (History-Wiederöffnen bleibt ohne Intro)
      Future.microtask(() {
        ref.read(pendingAnalysisIntroProvider.notifier).state = false;
      });
    }
    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    if (!_showIntro) {
      _revealController.forward();
    }
  }

  void _finishIntro() {
    if (!mounted) return;
    HapticFeedback.lightImpact();
    setState(() => _showIntro = false);
    _revealController.forward();
  }

  @override
  void dispose() {
    _revealController.dispose();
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
                      icon: Icons.search_off_outlined,
                      title: l10n.resultsDraftMissingTitle,
                      body: l10n.resultsDraftMissingBody,
                    ),
                  ),
                )
              : _showIntro
              ? _AnalysisIntro(
                  personAName: draft.input.personAName,
                  personBName: draft.input.personBName,
                  onDone: _finishIntro,
                )
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _SectionReveal(
                        animation: _revealController,
                        start: 0.0,
                        end: 0.45,
                        child: _HeroSection(
                          profile: draft.signalProfile,
                          personAName: draft.input.personAName,
                          personBName: draft.input.personBName,
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _SectionReveal(
                            animation: _revealController,
                            start: 0.15,
                            end: 0.55,
                            child: TeaserSummaryCard(
                              title: l10n.resultsTensionCardTitle,
                              body: draft.insightTeaser.tensionLine,
                              icon: Icons.bolt_outlined,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _SectionReveal(
                            animation: _revealController,
                            start: 0.3,
                            end: 0.7,
                            child: TeaserSummaryCard(
                              title: l10n.resultsPotentialCardTitle,
                              body: draft.insightTeaser.potentialLine,
                              icon: Icons.favorite_border,
                            ),
                          ),
                          if (draft.coreDynamic != null) ...[
                            const SizedBox(height: 12),
                            _SectionReveal(
                              animation: _revealController,
                              start: 0.45,
                              end: 0.85,
                              child: _FreeDynamicCard(
                                title: draft.coreDynamic!.title,
                                body: draft.coreDynamic!.body,
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          _SectionReveal(
                            animation: _revealController,
                            start: 0.6,
                            end: 1.0,
                            child: LockedPremiumPreviewSection(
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
                          ),
                        ]),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

// ─── Analyse-Intro & Reveal ──────────────────────────────────────────────────

/// Fade+Slide-Einblendung einer Sektion über ein [Interval] des
/// Master-Controllers (gestaffelter Reveal).
class _SectionReveal extends StatelessWidget {
  const _SectionReveal({
    required this.animation,
    required this.start,
    required this.end,
    required this.child,
  });

  final Animation<double> animation;
  final double start;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}

/// Endlicher Analyse-Moment (~2,4s): pulsierender Ring + drei Statuszeilen,
/// danach [onDone]. Bewusst kein `repeat()` (pumpAndSettle-Verträglichkeit).
class _AnalysisIntro extends StatefulWidget {
  const _AnalysisIntro({
    required this.personAName,
    required this.personBName,
    required this.onDone,
  });

  final String personAName;
  final String personBName;
  final VoidCallback onDone;

  @override
  State<_AnalysisIntro> createState() => _AnalysisIntroState();
}

class _AnalysisIntroState extends State<_AnalysisIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onDone();
      }
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const _statusLinesDe = [
    'Signale werden gelesen…',
    'Muster werden abgeglichen…',
    'Dein Ergebnis ist bereit.',
  ];
  static const _statusLinesEn = [
    'Reading the signals…',
    'Matching the patterns…',
    'Your result is ready.',
  ];

  @override
  Widget build(BuildContext context) {
    final isDe = Localizations.localeOf(context).languageCode == 'de';
    final statusLines = isDe ? _statusLinesDe : _statusLinesEn;

    return SafeArea(
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value;
            // Zwei volle Puls-Schwingungen über die Gesamtdauer
            final pulse = 0.5 + 0.5 * math.sin(t * math.pi * 4);
            final statusIndex = math.min((t * 3).floor(), 2);

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${widget.personAName} × ${widget.personBName}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 40),
                Transform.scale(
                  scale: 1 + 0.06 * pulse,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryAccent.withValues(
                          alpha: 0.5 + 0.4 * pulse,
                        ),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryAccent.withValues(
                            alpha: 0.25 + 0.25 * pulse,
                          ),
                          blurRadius: 32 + 16 * pulse,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      size: 32,
                      color: AppColors.primaryAccent.withValues(
                        alpha: 0.7 + 0.3 * pulse,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    statusLines[statusIndex],
                    key: ValueKey(statusIndex),
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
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

  @override
  Widget build(BuildContext context) {
    final attraction = attractionCompositeScore(profile);
    final friction = frictionCompositeScore(profile);
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    final screenW = MediaQuery.of(context).size.width;

    return SizedBox(
      width: screenW,
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 16),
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
          const SizedBox(height: 24),
          // Dual score rings
          _DualScoreHero(
            attractionScore: attraction,
            frictionScore: friction,
            isGerman: isGerman,
          ),
          const SizedBox(height: 20),
          _ScoreSummaryLine(
            attractionScore: attraction,
            frictionScore: friction,
            isGerman: isGerman,
          ),
          const SizedBox(height: 28),
          // Radar chart
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 4),
                  child: Text(
                    isGerman ? 'Signal-Profil' : 'Signal Profile',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.secondaryAccent,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 10),
                  child: Text(
                    isGerman
                        ? 'Sechs Dimensionen dieser Verbindung auf einen Blick.'
                        : 'Six dimensions of how this connection is working right now.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textMuted,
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
    );
  }
}

// ─── Dual Score Hero ─────────────────────────────────────────────────────────

class _DualScoreHero extends StatefulWidget {
  const _DualScoreHero({
    required this.attractionScore,
    required this.frictionScore,
    required this.isGerman,
  });
  final int attractionScore;
  final int frictionScore;
  final bool isGerman;

  @override
  State<_DualScoreHero> createState() => _DualScoreHeroState();
}

class _DualScoreHeroState extends State<_DualScoreHero>
    with TickerProviderStateMixin {
  late final AnimationController _ctrlA;
  late final AnimationController _ctrlF;
  // sequence controller: runs A (1800ms) + gap (500ms) + F (1800ms) = 4100ms total
  late final AnimationController _ctrlSeq;
  late final Animation<double> _animA;
  late final Animation<double> _animF;

  @override
  void initState() {
    super.initState();
    const aDuration = 1800;
    const gap = 500;
    const fDuration = 1800;
    const total = aDuration + gap + fDuration;

    _ctrlA = AnimationController(vsync: this, duration: const Duration(milliseconds: aDuration));
    _ctrlF = AnimationController(vsync: this, duration: const Duration(milliseconds: fDuration));
    _ctrlSeq = AnimationController(vsync: this, duration: const Duration(milliseconds: total));

    _animA = CurvedAnimation(parent: _ctrlA, curve: Curves.easeOutCubic);
    _animF = CurvedAnimation(parent: _ctrlF, curve: Curves.easeOutCubic);

    // drive A directly; use seq controller status to start F after gap
    _ctrlA.forward();
    _ctrlSeq.forward();
    _ctrlSeq.addListener(() {
      final elapsed = _ctrlSeq.value * total;
      if (elapsed >= aDuration + gap && _ctrlF.status == AnimationStatus.dismissed) {
        _ctrlF.forward();
      }
    });
  }

  @override
  void dispose() {
    _ctrlSeq.dispose();
    _ctrlA.dispose();
    _ctrlF.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final labelA = widget.isGerman ? 'Anziehung' : 'Attraction';
    final labelF = widget.isGerman ? 'Reibung' : 'Friction';

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ScoreRing(
          animation: _animA,
          score: widget.attractionScore,
          label: labelA,
          color: AppColors.primaryAccent,
          isFriction: false,
        ),
        const SizedBox(width: 32),
        _ScoreRing(
          animation: _animF,
          score: widget.frictionScore,
          label: labelF,
          color: const Color(0xFFE8A045),
          isFriction: true,
        ),
      ],
    );
  }
}

class _ScoreRing extends StatelessWidget {
  const _ScoreRing({
    required this.animation,
    required this.score,
    required this.label,
    required this.color,
    required this.isFriction,
  });
  final Animation<double> animation;
  final int score;
  final String label;
  final Color color;
  final bool isFriction;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final displayed = (animation.value * score).round();
        return Column(
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(120, 120),
                    painter: _ArcPainter(
                      progress: animation.value,
                      score: score,
                      color: color,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$displayed',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                          height: 1,
                        ),
                      ),
                      Text(
                        '/ 100',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textMuted,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isFriction)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Icon(Icons.arrow_downward_rounded, size: 11, color: color),
                  ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color.withValues(alpha: 0.85),
                    letterSpacing: 1.2,
                    fontSize: 10,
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
    // clip strictly to canvas bounds so blur never bleeds outside
    canvas.clipRect(Offset.zero & size);

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    const startAngle = -math.pi / 2;

    // track ring
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0,
      2 * math.pi,
      false,
      Paint()
        ..color = AppColors.cardBorder.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    final sweepAngle = 2 * math.pi * (score / 100) * progress;
    if (sweepAngle <= 0) return;

    // glow layer — contained within clipRect
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color.withValues(alpha: 0.30 * progress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // solid arc on top
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.progress != progress || old.score != score || old.color != color;
}

// ─── Score Summary Line ──────────────────────────────────────────────────────

class _ScoreSummaryLine extends StatelessWidget {
  const _ScoreSummaryLine({
    required this.attractionScore,
    required this.frictionScore,
    required this.isGerman,
  });

  final int attractionScore;
  final int frictionScore;
  final bool isGerman;

  String _summaryText() {
    if (attractionScore > frictionScore + 15) {
      return isGerman
          ? 'Die Anziehung überwiegt die Reibung.'
          : 'The pull is stronger than the friction here.';
    } else if (frictionScore > attractionScore + 15) {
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        _summaryText(),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.textMuted,
          fontStyle: FontStyle.italic,
          height: 1.5,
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
