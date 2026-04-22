import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_repository.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await TemplateRepository.instance.load();
  await testMain();
}
