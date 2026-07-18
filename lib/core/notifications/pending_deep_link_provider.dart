import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Routen-Name, zu dem nach einem Notification-Tap navigiert werden soll.
/// Gesetzt in main.dart, konsumiert von Router (Kaltstart) bzw. App (laufend).
final pendingDeepLinkProvider = StateProvider<String?>((ref) => null);
