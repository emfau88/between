import 'scan_input.dart';

enum ScanInputField { personAName, personBName }

enum ScanValidationError { required }

class ScanInputValidationResult {
  const ScanInputValidationResult(this.errors);

  final Map<ScanInputField, ScanValidationError> errors;

  bool get isValid => errors.isEmpty;

  ScanValidationError? errorFor(ScanInputField field) => errors[field];
}

class ScanInputValidator {
  const ScanInputValidator();

  ScanInputValidationResult validate(ScanInput input) {
    final errors = <ScanInputField, ScanValidationError>{};

    if (input.personAName.isEmpty) {
      errors[ScanInputField.personAName] = ScanValidationError.required;
    }

    if (input.personBName.isEmpty) {
      errors[ScanInputField.personBName] = ScanValidationError.required;
    }

    return ScanInputValidationResult(errors);
  }
}
