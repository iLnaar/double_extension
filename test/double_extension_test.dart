import 'package:decimal/decimal.dart';
import 'package:double_extension/double_extension.dart';
import 'package:rational/rational.dart';
import 'package:test/test.dart';

void main() {
  group('doubleFromDynamic', () {
    test('returns a double unchanged', () {
      expect(doubleFromDynamic(1.25), 1.25);
    });

    test('converts an int to double', () {
      expect(doubleFromDynamic(42), 42.0);
    });

    test('parses a String as double', () {
      expect(doubleFromDynamic('3.14'), 3.14);
    });

    test('converts a Decimal to double', () {
      expect(doubleFromDynamic(Decimal.parse('2.75')), 2.75);
    });

    test('uses the default only when a String cannot be parsed', () {
      expect(doubleFromDynamic('not a number'), isNull);
      expect(doubleFromDynamic('not a number', -1.0), -1.0);
      expect(doubleFromDynamic('3.14', -1.0), 3.14);
    });

    test('returns null for null and unsupported values', () {
      expect(doubleFromDynamic(null), isNull);
      expect(doubleFromDynamic(null, -1.0), isNull);
      expect(doubleFromDynamic(true), isNull);
      expect(doubleFromDynamic(Object()), isNull);
    });
  });

  group('double bounds', () {
    test('exposes the largest and smallest finite double values', () {
      expect(doubleMax, double.maxFinite);
      expect(doubleMin, -double.maxFinite);
      expect(doubleMin, -doubleMax);
    });
  });

  group('DoubleExtn', () {
    group('toRational', () {
      test('converts finite values using their string representation', () {
        expect(1.25.toRational(), Rational.fromInt(5, 4));
        expect((-0.5).toRational(), Rational.fromInt(-1, 2));
      });

      test('throws when the value is not a decimal literal', () {
        expect(() => double.infinity.toRational(), throwsFormatException);
        expect(() => double.nan.toRational(), throwsFormatException);
      });
    });

    group('toDecimal', () {
      test('converts ordinary finite values', () {
        expect(1.25.toDecimal(), Decimal.parse('1.25'));
        expect((-0.5).toDecimal(), Decimal.parse('-0.5'));
      });

      test('maps finite extremes and infinities to decimal bounds', () {
        expect(doubleMax.toDecimal(), Decimal.parse('9223372036854775807'));
        expect(
            double.infinity.toDecimal(), Decimal.parse('9223372036854775807'));
        expect(doubleMin.toDecimal(), Decimal.parse('-9223372036854775808'));
        expect(
          double.negativeInfinity.toDecimal(),
          Decimal.parse('-9223372036854775808'),
        );
      });

      test('throws when NaN cannot be parsed as a Decimal', () {
        expect(() => double.nan.toDecimal(), throwsFormatException);
      });
    });

    group('toRoundDecimal', () {
      test('rounds to the requested number of decimal places', () {
        expect(1.234.toRoundDecimal(2), Decimal.parse('1.23'));
        expect(1.235.toRoundDecimal(2), Decimal.parse('1.24'));
        expect((-1.235).toRoundDecimal(2), Decimal.parse('-1.24'));
      });

      test('supports negative digits to round to powers of ten', () {
        expect(1234.5.toRoundDecimal(-3), Decimal.parse('1000'));
        expect((-1500.0).toRoundDecimal(-3), Decimal.parse('-2000'));
      });

      test('defaults to intMaxDigits minus one decimal places', () {
        expect(1.25.toRoundDecimal(), Decimal.parse('1.25'));
      });

      test('throws when the value cannot be represented as a Rational', () {
        expect(() => double.infinity.toRoundDecimal(2), throwsFormatException);
        expect(() => double.nan.toRoundDecimal(2), throwsFormatException);
      });
    });
  });
}
