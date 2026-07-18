import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

/// Skeleton-Ladezustand mit endlichem Puls (3 Zyklen, dann statisch),
/// damit `pumpAndSettle` in Tests nie hängen bleibt.
class LoadingState extends StatefulWidget {
  const LoadingState({super.key, required this.label});

  final String label;

  @override
  State<LoadingState> createState() => _LoadingStateState();
}

class _LoadingStateState extends State<LoadingState>
    with SingleTickerProviderStateMixin {
  static const _maxPulseCycles = 3;

  late final AnimationController _pulseController;
  var _pulseCycles = 0;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _pulseController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _pulseCycles++;
        if (_pulseCycles < _maxPulseCycles) {
          _pulseController.reverse();
        }
      } else if (status == AnimationStatus.dismissed) {
        _pulseController.forward();
      }
    });
    _pulseController.forward();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, _) {
                final opacity = 0.4 + 0.5 * _pulseController.value;
                return Opacity(
                  opacity: opacity,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SkeletonBar(widthFactor: 0.55, height: 16),
                      SizedBox(height: 10),
                      _SkeletonBar(widthFactor: 0.9, height: 12),
                      SizedBox(height: 8),
                      _SkeletonBar(widthFactor: 0.75, height: 12),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            Text(
              widget.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.widthFactor, required this.height});

  final double widthFactor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: const Color(0x1FFFFFFF),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}
