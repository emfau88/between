import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:love_insight_scanner/app/app.dart';

void main() {
  testWidgets('app boots and shows localized home shell', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: LoveInsightScannerApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Love Insight Scanner'), findsWidgets);
    expect(find.text('Scan a new connection'), findsOneWidget);
  });
}
