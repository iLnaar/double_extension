import 'package:decimal/decimal.dart';
import 'package:double_extension/double_extension.dart';

void main() {
  // Convert a double to Rational or Decimal when you need exact decimal math.
  final rational = 1.25.toRational();
  final decimal = 1.25.toDecimal();
  print('Rational: $rational'); // 5/4
  print('Decimal: $decimal'); // 1.25

  // Round to a chosen number of decimal places. Negative digits round to
  // powers of ten.
  print('Rounded to 2 places: ${1.235.toRoundDecimal(2)}'); // 1.24
  print('Rounded to thousands: ${1234.5.toRoundDecimal(-3)}'); // 1000

  // Convert values of supported types to double.
  print('From int: ${doubleFromDynamic(42)}'); // 42.0
  print('From String: ${doubleFromDynamic('3.14')}'); // 3.14
  print('From Decimal: ${doubleFromDynamic(Decimal.parse('2.75'))}'); // 2.75

  // Supply a fallback for strings that cannot be parsed. Unsupported values
  // (including null) still return null.
  print('With fallback: ${doubleFromDynamic('unknown', -1.0)}'); // -1.0
  print('Unsupported value: ${doubleFromDynamic(true)}'); // null

  // The largest and smallest finite double values are also available.
  print('Double range: $doubleMin to $doubleMax');
}
