import '../domain/scan_input.dart';
import '../domain/scan_input_validator.dart';

class ScannerFormState {
  const ScannerFormState({
    this.input = const ScanInput(),
    this.validationResult = const ScanInputValidationResult({}),
    this.hasSubmitted = false,
  });

  final ScanInput input;
  final ScanInputValidationResult validationResult;
  final bool hasSubmitted;

  bool get showErrors => hasSubmitted;

  ScannerFormState copyWith({
    ScanInput? input,
    ScanInputValidationResult? validationResult,
    bool? hasSubmitted,
  }) {
    return ScannerFormState(
      input: input ?? this.input,
      validationResult: validationResult ?? this.validationResult,
      hasSubmitted: hasSubmitted ?? this.hasSubmitted,
    );
  }
}
