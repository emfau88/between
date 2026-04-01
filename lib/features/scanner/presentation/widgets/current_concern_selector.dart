import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/current_concern.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

class CurrentConcernSelector extends StatelessWidget {
  const CurrentConcernSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final CurrentConcern? value;
  final ValueChanged<CurrentConcern?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ScanChipQuestion<CurrentConcern>(
      label: l10n.scanConcernLabel,
      options: CurrentConcern.values,
      selectedValue: value,
      labelBuilder: (concern) => concern.localizedLabel(l10n),
      onChanged: onChanged,
    );
  }
}
