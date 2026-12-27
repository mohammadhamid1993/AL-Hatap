import 'package:test/test.dart';
import 'package:validators/validators.dart';

void main() {
  test('normalizes every accepted form to the same number', () {
    for (final input in [
      '07701234567',
      '7701234567',
      '+9647701234567',
      '009647701234567',
      '9647701234567',
      '+964 0770 123 4567',
      '0770-123-4567',
      '٠٧٧٠١٢٣٤٥٦٧',
      '۰۷۷۰۱۲۳۴۵۶۷',
      '\u202a07701234567\u202c',
    ]) {
      expect(normalizeIraqiPhone(input), '+9647701234567', reason: input);
    }
  });

  test('rejects anything that is not an Iraqi mobile number', () {
    for (final input in [
      '',
      '0770123456',
      '077012345678',
      '06701234567',
      '+15551234567',
      '0770123456a',
    ]) {
      expect(normalizeIraqiPhone(input), isNull, reason: input);
    }
  });
}
