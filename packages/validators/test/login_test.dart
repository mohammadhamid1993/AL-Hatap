import 'package:test/test.dart';
import 'package:validators/validators.dart';

void main() {
  test('every spelling of a number signs in to the same account', () {
    for (final input in [
      '07701234567',
      '7701234567',
      '+964 770 123 4567',
      '009647701234567',
      '٠٧٧٠١٢٣٤٥٦٧',
    ]) {
      expect(loginAddress(input), '07701234567@gmail.com', reason: input);
    }
  });

  test('anything else has no address', () {
    for (final input in ['', '0770', 'someone@gmail.com', '+15551234567']) {
      expect(loginAddress(input), isNull, reason: input);
    }
  });
}
