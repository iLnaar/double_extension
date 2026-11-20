import 'package:decimal/decimal.dart';
import 'package:decimal_extension/decimal_extension.dart';
import 'package:int_extension/int_extension.dart';
import 'package:rational/rational.dart';
import 'package:rational_extension/rational_extension.dart';

/// Converts [dynamicValue] to `double` when its type is supported.
///
/// Supported types are [double], [int], [String], and [Decimal]. Strings are
/// parsed using [double.tryParse].
///
/// Returns [defaultValue] if a string cannot be parsed. Returns `null` for
/// `null` and values of all other types.
double? doubleFromDynamic(dynamic dynamicValue, [double? defaultValue]) {
  if (dynamicValue is double) return dynamicValue;
  if (dynamicValue is int) return dynamicValue.toDouble();
  if (dynamicValue is String) {
    return double.tryParse(dynamicValue) ?? defaultValue;
  }
  if (dynamicValue is Decimal) return dynamicValue.toDouble();
  return null;
}

/// The largest finite positive value representable by a `double`.
const double doubleMax = double.maxFinite;

/// The smallest finite value representable by a `double` (the negative of
/// [doubleMax]).
const double doubleMin = -doubleMax;

/// Adds conversions from `double` to rational and decimal numbers.
extension DoubleExtn on double {
  /// Parses this value's string representation as a [Rational].
  ///
  /// A [FormatException] is thrown if the representation is not a decimal
  /// literal accepted by [Rational.parse].
  Rational toRational() => Rational.parse(toString());

  /// Converts this value to a [Decimal].
  ///
  /// The finite extreme values and positive or negative infinity are mapped to
  /// [decimalMax] or [decimalMin], respectively. Other values are parsed from
  /// their string representation.
  Decimal toDecimal() {
    if (this == doubleMax || this == double.infinity) return decimalMax;
    if (this == doubleMin || this == double.negativeInfinity) return decimalMin;
    return Decimal.parse(toString());
  }

  /// Converts this value to a [Decimal] rounded to [digits] decimal places.
  ///
  /// Uses [toRational] and the rational rounding extension; the default scale
  /// is [intMaxDigits] minus one.
  Decimal toRoundDecimal([int digits = intMaxDigits - 1]) =>
      toRational().toRoundDecimal(digits);
}
