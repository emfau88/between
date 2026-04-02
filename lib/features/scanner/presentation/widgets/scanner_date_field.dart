import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_colors.dart';

class ScannerDateField extends StatelessWidget {
  const ScannerDateField({
    super.key,
    required this.label,
    required this.localeName,
    required this.clearLabel,
    required this.value,
    required this.onSelectDate,
    required this.onClear,
  });

  final String label;
  final String localeName;
  final String clearLabel;
  final DateTime? value;
  final Future<void> Function() onSelectDate;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final formattedValue = value == null
        ? null
        : DateFormat.yMMMd(localeName).format(value!);
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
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
            const SizedBox(height: 10),
            Text(
              formattedValue ?? label,
              style: textTheme.bodyMedium?.copyWith(
                color: formattedValue == null
                    ? AppColors.textMuted
                    : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                OutlinedButton(
                  onPressed: onSelectDate,
                  child: Text(formattedValue ?? label),
                ),
                if (value != null)
                  TextButton(onPressed: onClear, child: Text(clearLabel)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
