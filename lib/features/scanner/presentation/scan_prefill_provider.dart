import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/relationship_type.dart';

/// Einmal-Prefill für das Scan-Formular (Verlaufs-Check aus der History).
/// Wird vom Formular-Controller beim Aufbau konsumiert und geleert.
final scanPrefillProvider = StateProvider<ScanPrefill?>((ref) => null);

class ScanPrefill {
  const ScanPrefill({required this.personBName, this.relationshipType});

  final String personBName;
  final RelationshipType? relationshipType;
}
