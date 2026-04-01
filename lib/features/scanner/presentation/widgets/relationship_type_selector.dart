import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/relationship_type.dart';
import '../scan_option_localizations.dart';

class RelationshipTypeSelector extends StatelessWidget {
  const RelationshipTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final RelationshipType? value;
  final ValueChanged<RelationshipType?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DropdownButtonFormField<RelationshipType>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.scanRelationshipTypeLabel),
      items: [
        DropdownMenuItem<RelationshipType>(
          value: null,
          child: Text(l10n.scanOptionalSelectionLabel),
        ),
        ...RelationshipType.values.map(
          (type) => DropdownMenuItem<RelationshipType>(
            value: type,
            child: Text(type.localizedLabel(l10n)),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}
