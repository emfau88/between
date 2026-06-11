import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../../../app/theme/app_colors.dart';

class ScannerNameFieldsSection extends StatelessWidget {
  const ScannerNameFieldsSection({
    super.key,
    required this.personAController,
    required this.personBController,
    required this.personAErrorText,
    required this.personBErrorText,
    required this.personALabel,
    required this.personBLabel,
    required this.onPersonAChanged,
    required this.onPersonBChanged,
  });

  final TextEditingController personAController;
  final TextEditingController personBController;
  final String? personAErrorText;
  final String? personBErrorText;
  final String personALabel;
  final String personBLabel;
  final ValueChanged<String> onPersonAChanged;
  final ValueChanged<String> onPersonBChanged;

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
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
              controller: personAController,
              textInputAction: TextInputAction.next,
              onChanged: onPersonAChanged,
              decoration: InputDecoration(
                labelText: personALabel,
                errorText: personAErrorText,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: personBController,
              textInputAction: TextInputAction.next,
              onChanged: onPersonBChanged,
              decoration: InputDecoration(
                labelText: personBLabel,
                errorText: personBErrorText,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.scanNameMicrocopy,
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
