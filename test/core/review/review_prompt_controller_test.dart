import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/review/review_prompt_controller.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeLauncher implements InAppReviewLauncher {
  _FakeLauncher({this.available = true});

  final bool available;
  int requestCount = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<void> requestReview() async {
    requestCount++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(ProviderContainer, _FakeLauncher)> createContainer({
    bool available = true,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final launcher = _FakeLauncher(available: available);
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        inAppReviewLauncherProvider.overrideWithValue(launcher),
      ],
    );
    addTearDown(container.dispose);
    return (container, launcher);
  }

  test('first scan does not prompt, second scan prompts once', () async {
    final (container, launcher) = await createContainer();
    final controller = container.read(reviewPromptControllerProvider);

    await controller.registerScanCompleted();
    expect(launcher.requestCount, 0);

    await controller.registerScanCompleted();
    expect(launcher.requestCount, 1);

    await controller.registerScanCompleted();
    await controller.registerScanCompleted();
    expect(launcher.requestCount, 1);
  });

  test('unlock prompts immediately but never twice', () async {
    final (container, launcher) = await createContainer();
    final controller = container.read(reviewPromptControllerProvider);

    await controller.promptAfterUnlock();
    expect(launcher.requestCount, 1);

    await controller.promptAfterUnlock();
    await controller.registerScanCompleted();
    await controller.registerScanCompleted();
    expect(launcher.requestCount, 1);
  });

  test('unavailable store API keeps the prompt unspent', () async {
    final (container, launcher) = await createContainer(available: false);
    final controller = container.read(reviewPromptControllerProvider);

    await controller.registerScanCompleted();
    await controller.registerScanCompleted();
    expect(launcher.requestCount, 0);

    // Verfügbarkeit kommt später (z. B. nach Play-Update): Prompt darf noch feuern
    final prefs = await SharedPreferences.getInstance();
    final retryContainer = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        inAppReviewLauncherProvider.overrideWithValue(_FakeLauncher()),
      ],
    );
    addTearDown(retryContainer.dispose);
    await retryContainer.read(reviewPromptControllerProvider).promptAfterUnlock();
    expect(
      (retryContainer.read(inAppReviewLauncherProvider) as _FakeLauncher)
          .requestCount,
      1,
    );
  });
}
