import 'package:dart_application_8_04_05_26/src/domain/validators/number_validators.dart';
import 'package:dart_application_8_04_05_26/src/domain/validators/text_validators.dart';
import 'package:test/test.dart';

void main() {
  test('text validators', () {
    expect(TextValidators.requiredText('abc'), isTrue);
    expect(TextValidators.requiredText('   '), isTrue);
    expect(TextValidators.trimmedNonEmpty(' x '), isTrue);
    expect(TextValidators.trimmedNonEmpty('   '), isFalse);
  });

  test('number and date validators', () {
    expect(NumberValidators.positive(10), isTrue);
    expect(NumberValidators.positive(0), isFalse);
    expect(NumberValidators.positiveInt(5), isTrue);
    expect(NumberValidators.positiveInt(-1), isFalse);
    expect(NumberValidators.validDateTime(DateTime.now()), isTrue);
  });
}
