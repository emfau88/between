import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../features/results/domain/signal_profile.dart';

class SignalRadarChart extends StatefulWidget {
  const SignalRadarChart({super.key, required this.profile});

  final SignalProfile profile;

  @override
  State<SignalRadarChart> createState() => _SignalRadarChartState();
}

class _SignalRadarChartState extends State<SignalRadarChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    final axes = _buildAxes(widget.profile, isGerman);

    return Column(
      children: [
        AnimatedBuilder(
          animation: _progress,
          builder: (context, _) {
            return CustomPaint(
              size: const Size(double.infinity, 240),
              painter: _RadarPainter(
                axes: axes,
                progress: _progress.value,
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _ScoreChips(axes: axes, progress: _progress),
      ],
    );
  }

  List<_RadarAxis> _buildAxes(SignalProfile p, bool de) => [
    _RadarAxis(
      label: de ? 'Anziehung' : 'Attraction',
      value: p.attraction,
    ),
    _RadarAxis(
      label: de ? 'Emotionale\nAusrichtung' : 'Emotional\nAlign',
      value: p.emotionalAlignment,
    ),
    _RadarAxis(
      label: de ? 'Spannung' : 'Tension',
      value: p.tension,
    ),
    _RadarAxis(
      label: de ? 'Unsicherheit' : 'Uncertainty',
      value: p.trustFriction,
    ),
    _RadarAxis(
      label: de ? 'Zukunft' : 'Future\nPull',
      value: p.futurePull,
    ),
    _RadarAxis(
      label: de ? 'Ungleich-\ngewicht' : 'Imbalance',
      value: p.imbalance,
    ),
  ];
}

class _RadarAxis {
  const _RadarAxis({required this.label, required this.value});
  final String label;
  final int value;
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({required this.axes, required this.progress});

  final List<_RadarAxis> axes;
  final double progress;

  static const _levels = 4;
  static const _labelPadding = 32.0;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - _labelPadding;
    final count = axes.length;

    _drawGrid(canvas, center, radius, count);
    _drawDataShape(canvas, center, radius, count);
    _drawLabels(canvas, center, radius, count, size);
  }

  void _drawGrid(Canvas canvas, Offset center, double radius, int count) {
    final gridPaint = Paint()
      ..color = AppColors.cardBorder.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    for (var level = 1; level <= _levels; level++) {
      final r = radius * (level / _levels);
      final path = Path();
      for (var i = 0; i < count; i++) {
        final angle = _angleFor(i, count);
        final point = Offset(
          center.dx + r * math.cos(angle),
          center.dy + r * math.sin(angle),
        );
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    final spokePaint = Paint()
      ..color = AppColors.cardBorder.withValues(alpha: 0.4)
      ..strokeWidth = 0.6;

    for (var i = 0; i < count; i++) {
      final angle = _angleFor(i, count);
      canvas.drawLine(
        center,
        Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle)),
        spokePaint,
      );
    }
  }

  void _drawDataShape(Canvas canvas, Offset center, double radius, int count) {
    final fillPaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.18 * progress)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.85 * progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeJoin = StrokeJoin.round;

    final glowPaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.08 * progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeJoin = StrokeJoin.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    final path = Path();
    for (var i = 0; i < count; i++) {
      final angle = _angleFor(i, count);
      final r = radius * (axes[i].value / 100.0) * progress;
      final point = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, strokePaint);

    // Dot at each vertex
    final dotPaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: progress)
      ..style = PaintingStyle.fill;

    for (var i = 0; i < count; i++) {
      final angle = _angleFor(i, count);
      final r = radius * (axes[i].value / 100.0) * progress;
      final point = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      canvas.drawCircle(point, 3.5, dotPaint);
    }
  }

  void _drawLabels(
    Canvas canvas,
    Offset center,
    double radius,
    int count,
    Size size,
  ) {
    for (var i = 0; i < count; i++) {
      final angle = _angleFor(i, count);
      final labelRadius = radius + _labelPadding - 4;
      final labelCenter = Offset(
        center.dx + labelRadius * math.cos(angle),
        center.dy + labelRadius * math.sin(angle),
      );

      final tp = TextPainter(
        text: TextSpan(
          text: axes[i].label,
          style: TextStyle(
            color: AppColors.textMuted.withValues(alpha: 0.9),
            fontSize: 9,
            fontWeight: FontWeight.w500,
            height: 1.3,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 64);

      tp.paint(
        canvas,
        Offset(labelCenter.dx - tp.width / 2, labelCenter.dy - tp.height / 2),
      );
    }
  }

  double _angleFor(int index, int count) {
    return (2 * math.pi * index / count) - math.pi / 2;
  }

  @override
  bool shouldRepaint(_RadarPainter old) =>
      old.progress != progress || old.axes != axes;
}

class _ScoreChips extends StatelessWidget {
  const _ScoreChips({required this.axes, required this.progress});

  final List<_RadarAxis> axes;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < axes.length; i++)
          _AnimatedChip(
            axis: axes[i],
            axisIndex: i,
            progress: progress,
            isGerman: isGerman,
          ),
      ],
    );
  }
}

class _AnimatedChip extends StatelessWidget {
  const _AnimatedChip({
    required this.axis,
    required this.axisIndex,
    required this.progress,
    required this.isGerman,
  });

  final _RadarAxis axis;
  final int axisIndex;
  final Animation<double> progress;
  final bool isGerman;

  static const _explanationsEn = [
    ('Attraction', 'How strongly this dynamic pulls toward each other.'),
    ('Emotional Align', 'How well emotional needs and responses match between you.'),
    ('Tension', 'The level of unresolved friction or unspoken pressure.'),
    ('Uncertainty', 'How much uncertainty is holding back openness between you. A high value means more strain.'),
    ('Future Pull', 'How much energy is pointing toward a shared future.'),
    ('Imbalance', 'How uneven the emotional investment appears on both sides.'),
  ];

  static const _explanationsDe = [
    ('Anziehung', 'Wie stark diese Dynamik euch zueinander zieht.'),
    ('Emotionale Ausrichtung', 'Wie gut emotionale Bedürfnisse und Reaktionen übereinstimmen.'),
    ('Spannung', 'Das Ausmaß ungelöster Reibung oder unausgesprochenen Drucks.'),
    ('Unsicherheit', 'Wie stark Unsicherheit die Offenheit zwischen euch bremst. Ein hoher Wert bedeutet mehr Belastung.'),
    ('Zukunft', 'Wie viel Energie auf eine gemeinsame Zukunft gerichtet ist.'),
    ('Ungleichgewicht', 'Wie ungleich das emotionale Investment auf beiden Seiten erscheint.'),
  ];

  void _showExplanation(BuildContext context) {
    final explanations = isGerman ? _explanationsDe : _explanationsEn;
    final (title, body) = explanations[axisIndex];
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1025),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
        content: Text(
          body,
          style: TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              isGerman ? 'Ok' : 'Ok',
              style: TextStyle(color: AppColors.primaryAccent),
            ),
          ),
        ],
      ),
    );
  }

  // indices 2 (Tension), 3 (Uncertainty) and 5 (Imbalance) are friction
  // signals: a higher value means more strain, not more of something good.
  static bool _isFriction(int index) =>
      index == 2 || index == 3 || index == 5;
  static const _frictionColor = Color(0xFFE8A045);

  @override
  Widget build(BuildContext context) {
    final chipLabel = axis.label.replaceAll('-\n', '').replaceAll('\n', ' ');
    final friction = _isFriction(axisIndex);
    final accentColor = friction ? _frictionColor : AppColors.primaryAccent;
    final borderColor = friction
        ? _frictionColor.withValues(alpha: 0.35)
        : AppColors.cardBorder;

    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final displayValue = (axis.value * progress.value).round();
        return GestureDetector(
          onTap: () => _showExplanation(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: borderColor, width: 0.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chipLabel,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '$displayValue',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: accentColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  friction ? Icons.arrow_downward_rounded : Icons.info_outline,
                  size: 11,
                  color: accentColor.withValues(alpha: 0.7),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
