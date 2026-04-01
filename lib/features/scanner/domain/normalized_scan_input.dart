import 'scan_input.dart';

class NormalizedScanInput {
  const NormalizedScanInput({
    required this.personAName,
    required this.personBName,
    required this.personABirthday,
    required this.personBBirthday,
    required this.relationshipType,
    required this.currentConcern,
  });

  factory NormalizedScanInput.fromScanInput(ScanInput input) {
    return NormalizedScanInput(
      personAName: _normalizeName(input.personAName),
      personBName: _normalizeName(input.personBName),
      personABirthday: _normalizeDate(input.personABirthday),
      personBBirthday: _normalizeDate(input.personBBirthday),
      relationshipType: input.relationshipType?.name ?? 'none',
      currentConcern: input.currentConcern?.name ?? 'none',
    );
  }

  final String personAName;
  final String personBName;
  final String personABirthday;
  final String personBBirthday;
  final String relationshipType;
  final String currentConcern;

  List<String> seedSegments(String generatorVersion) {
    return [
      'v=$generatorVersion',
      'a=$personAName',
      'b=$personBName',
      'ad=$personABirthday',
      'bd=$personBBirthday',
      'rt=$relationshipType',
      'cc=$currentConcern',
    ];
  }

  static String _normalizeName(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();
  }

  static String _normalizeDate(DateTime? value) {
    if (value == null) {
      return 'none';
    }

    final month = value.month.toString().padLeft(2, '0');
    final day = value.day.toString().padLeft(2, '0');
    return '${value.year}-$month-$day';
  }
}
