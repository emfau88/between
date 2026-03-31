class ScanInputSanitizer {
  const ScanInputSanitizer();

  String sanitizeName(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
