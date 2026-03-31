import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(formattedValue ?? label),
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
