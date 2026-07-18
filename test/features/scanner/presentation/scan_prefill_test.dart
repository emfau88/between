import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/presentation/scan_prefill_provider.dart';
import 'package:love_insight_scanner/features/scanner/presentation/scanner_form_provider.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> createContainer() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('form starts empty without prefill', () async {
    final container = await createContainer();

    final state = container.read(scannerFormProvider);

    expect(state.input.personBName, isEmpty);
    expect(state.input.relationshipType, isNull);
  });

  test('prefill seeds person B and relationship type, then clears', () async {
    final container = await createContainer();
    container.read(scanPrefillProvider.notifier).state = const ScanPrefill(
      personBName: 'Ben',
      relationshipType: RelationshipType.situationship,
    );

    final subscription = container.listen(scannerFormProvider, (_, _) {});
    final state = container.read(scannerFormProvider);

    expect(state.input.personBName, 'Ben');
    expect(state.input.relationshipType, RelationshipType.situationship);

    // Prefill wird nach dem Aufbau geleert — nächster Formular-Aufbau ist leer
    await Future<void>.delayed(Duration.zero);
    expect(container.read(scanPrefillProvider), isNull);

    subscription.close();
    container.invalidate(scannerFormProvider);
    final freshState = container.read(scannerFormProvider);
    expect(freshState.input.personBName, isEmpty);
  });
}
