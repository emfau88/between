import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/current_concern.dart';
import '../scan_option_localizations.dart';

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

    return DropdownButtonFormField<CurrentConcern>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.scanConcernLabel),
      items: [
        DropdownMenuItem<CurrentConcern>(
          value: null,
          child: Text(l10n.scanOptionalSelectionLabel),
        ),
        ...CurrentConcern.values.map(
          (concern) => DropdownMenuItem<CurrentConcern>(
            value: concern,
            child: Text(concern.localizedLabel(l10n)),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}
