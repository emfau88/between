import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class ScanChipQuestion<T> extends StatelessWidget {
  const ScanChipQuestion({
    super.key,
    required this.label,
    required this.options,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onChanged,
  });

  final String label;
  final List<T> options;
  final T? selectedValue;
  final String Function(T value) labelBuilder;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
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
            Wrap(
              spacing: 8,
              runSpacing: 10,
              children: options.map((option) {
                final isSelected = selectedValue == option;
                return GestureDetector(
                  onTap: () => onChanged(isSelected ? null : option),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF9333EA)
                          : const Color(0x14FFFFFF),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF9333EA)
                            : const Color(0x1AFFFFFF),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      labelBuilder(option),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
