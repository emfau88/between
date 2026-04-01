import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/relationship_type.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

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

    return ScanChipQuestion<RelationshipType>(
      label: l10n.scanRelationshipTypeLabel,
      options: RelationshipType.values
          .where((type) => type != RelationshipType.undefined)
          .toList(),
      selectedValue: value,
      labelBuilder: (type) => type.localizedLabel(l10n),
      onChanged: onChanged,
    );
  }
}
