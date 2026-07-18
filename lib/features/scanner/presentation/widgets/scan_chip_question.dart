import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/theme/app_colors.dart';

class ScanChipQuestion<T> extends StatelessWidget {
  const ScanChipQuestion({
    super.key,
    required this.label,
    required this.options,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onChanged,
    this.showCard = true,
  });

  final String label;
  final List<T> options;
  final T? selectedValue;
  final String Function(T value) labelBuilder;
  final ValueChanged<T?> onChanged;

  /// false: nur die Chips ohne Card/Label — für den Wizard, wo die Frage
  /// als große Headline über den Chips steht.
  final bool showCard;

  @override
  Widget build(BuildContext context) {
    if (!showCard) {
      return _buildChips();
    }

    return Card(
      color: const Color(0x14FFFFFF),
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                height: 1.25,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            _buildChips(),
          ],
        ),
      ),
    );
  }

  Widget _buildChips() {
    return Wrap(
      spacing: 8,
      runSpacing: 10,
      children: options.map((option) {
        return _ChipOption(
          label: labelBuilder(option),
          isSelected: selectedValue == option,
          onTap: () => onChanged(selectedValue == option ? null : option),
        );
      }).toList(),
    );
  }
}

class _ChipOption extends StatefulWidget {
  const _ChipOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ChipOption> createState() => _ChipOptionState();
}

class _ChipOptionState extends State<_ChipOption> {
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFF9333EA)
                : const Color(0x14FFFFFF),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: widget.isSelected
                  ? const Color(0xFF9333EA)
                  : const Color(0x1AFFFFFF),
              width: 1,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w500,
              color: widget.isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
