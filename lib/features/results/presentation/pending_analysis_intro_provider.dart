import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Einmal-Flag: true nach einem frischen Scan-Submit, damit der
/// Ergebnis-Screen den Analyse-Moment zeigt. Beim Wiederöffnen aus der
/// History bleibt es false — alte Scans werden nicht erneut „analysiert".
final pendingAnalysisIntroProvider = StateProvider<bool>((ref) => false);
