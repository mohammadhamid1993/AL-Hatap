import 'iraqi_phone.dart';

const minPasswordLength = 8;

/// The address Supabase Auth knows a phone number by: people only ever see and
/// type the number. Null when [phone] is not an Iraqi mobile number.
///
/// Every spelling of a number gives the same address. The database refuses any
/// other form, and the server never sends mail to these addresses.
String? loginAddress(String phone) {
  final normalized = normalizeIraqiPhone(phone);
  return normalized == null ? null : '${localIraqiPhone(normalized)}@gmail.com';
}

/// `+9647701234567` as people write it: `07701234567`.
String localIraqiPhone(String e164) => e164.replaceFirst('+964', '0');
