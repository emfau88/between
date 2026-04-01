import 'package:flutter/material.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFFA78BCA),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selectedValue == option;
            return GestureDetector(
              onTap: () => onChanged(isSelected ? null : option),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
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
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? Colors.white : const Color(0xFFA78BCA),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
