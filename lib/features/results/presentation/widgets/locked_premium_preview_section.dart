import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/locked_teaser_item.dart';
import 'locked_insight_preview_sheet.dart';

class LockedPremiumPreviewSection extends StatelessWidget {
  const LockedPremiumPreviewSection({
    super.key,
    required this.title,
    required this.body,
    required this.previewItems,
    required this.previewButtonLabel,
    required this.onUnlockPressed,
  });

  final String title;
  final String body;
  final List<LockedTeaserItem> previewItems;
  final String previewButtonLabel;
  final VoidCallback onUnlockPressed;

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';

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
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            ),
            if (previewItems.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                isGerman
                    ? 'Tippe auf eine Kachel für eine Vorschau'
                    : 'Tap a card for a preview',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useTwoColumns = constraints.maxWidth >= 520;
                  final cardWidth = useTwoColumns
                      ? (constraints.maxWidth - 10) / 2
                      : constraints.maxWidth;

                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final item in previewItems)
                        SizedBox(
                          width: cardWidth,
                          child: _LockedPreviewCard(
                            item: item,
                            onTap: () {
                              showModalBottomSheet<void>(
                                context: context,
                                backgroundColor: AppColors.background,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                ),
                                builder: (sheetContext) {
                                  return LockedInsightPreviewSheet(
                                    title: item.title,
                                    previewText: item.previewText,
                                    buttonLabel: previewButtonLabel,
                                    onUnlockPressed: () {
                                      Navigator.of(sheetContext).pop();
                                      onUnlockPressed();
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
            const SizedBox(height: 12),
            PrimaryButton(
              label: previewButtonLabel,
              onPressed: onUnlockPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class _LockedPreviewCard extends StatefulWidget {
  const _LockedPreviewCard({required this.item, required this.onTap});

  final LockedTeaserItem item;
  final VoidCallback onTap;

  @override
  State<_LockedPreviewCard> createState() => _LockedPreviewCardState();
}

class _LockedPreviewCardState extends State<_LockedPreviewCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;
  bool _pressed = false;
  var _pulseCycles = 0;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _pulseController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _pulseController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _pulseCycles += 1;
        if (_pulseCycles < 3) {
          _pulseController.forward();
        }
      }
    });
    _pulseController.forward();
    _pulseScale = Tween<double>(
      begin: 1,
      end: 1.08,
    ).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  String _previewHint(String label) {
    final parts = label.split(RegExp(r'\s+')).where((part) => part.isNotEmpty);
    return parts.take(3).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';
    final previewHint = _previewHint(widget.item.title);

    return SizedBox(
      height: 112,
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            splashColor: const Color(0xFF9333EA).withValues(alpha: 0.2),
            highlightColor: const Color(0xFF9333EA).withValues(alpha: 0.08),
            onTap: widget.onTap,
            onTapDown: (_) => setState(() => _pressed = true),
            onTapCancel: () => setState(() => _pressed = false),
            onTapUp: (_) => setState(() => _pressed = false),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF9333EA).withValues(alpha: 0.6),
                        const Color(0xFFF472B6).withValues(alpha: 0.3),
                        const Color(0xFF9333EA).withValues(alpha: 0.6),
                      ],
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                        child: Container(color: Colors.transparent),
                      ),
                      Positioned.fill(
                        child: Center(
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                previewHint,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.textPrimary.withValues(alpha: 0.25),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedBuilder(
                              animation: _pulseScale,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _pulseScale.value,
                                  child: child,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF9333EA).withValues(alpha: 0.14),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF9333EA).withValues(alpha: 0.18),
                                      blurRadius: 14,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.lock,
                                  size: 16,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.item.title,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: 11,
                                color: AppColors.textPrimary.withValues(alpha: 0.92),
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              isGerman ? 'Tippen zum Ansehen' : 'Tap to preview',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: 9,
                                color: const Color(0xFF9333EA),
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ),
          ),
        ),
      ),
    );
  }
}
