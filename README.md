# double_extension

Extensions and helpers for Dart's built-in `double` type, including conversions
to `Decimal` and `Rational`, decimal rounding, and conversion from dynamic
values.

## Installation

Add `double_extension` to your dependencies:

```sh
dart pub add double_extension
```

Or add it to `pubspec.yaml`:

```yaml
dependencies:
  double_extension: ^1.1.0
```

## Usage

Import the package to use its top-level helpers and `DoubleExtn` extension:

```dart
import 'package:double_extension/double_extension.dart';

void main() {
  final rational = 1.25.toRational();
  final decimal = 1.25.toDecimal();
  final rounded = 1.235.toRoundDecimal(2);

  print(rational); // 5/4
  print(decimal); // 1.25
  print(rounded); // 1.24

  print(doubleFromDynamic('3.14')); // 3.14
  print(doubleFromDynamic('invalid', -1)); // -1.0
}
```

## API

### `doubleFromDynamic`

`doubleFromDynamic(dynamic value, [double? defaultValue])` converts supported
values to `double`:

- `double` is returned unchanged.
- `int` and `Decimal` are converted to `double`.
- `String` is parsed with `double.tryParse`.
- An invalid string returns `defaultValue` (or `null` if none was provided).
- `null` and unsupported types return `null`.

The fallback is only used for an unparseable string, not for `null` or other
unsupported values.

### `DoubleExtn`

- `toRational()` parses the `double`'s string representation as a `Rational`.
- `toDecimal()` converts the value to `Decimal`. Positive/negative infinity
  and the finite maximum/minimum `double` values map to `decimalMax` and
  `decimalMin`, respectively.
- `toRoundDecimal([digits])` rounds to the specified number of decimal places
  and returns a `Decimal`. `digits` defaults to `intMaxDigits - 1`; negative
  values round to powers of ten (for example, `1234.5.toRoundDecimal(-3)`
  returns `1000`).

`toRational()` and `toRoundDecimal()` throw `FormatException` for infinities
and `NaN`. `toDecimal()` throws `FormatException` for `NaN`.

### Bounds

- `doubleMax` is `double.maxFinite`.
- `doubleMin` is `-double.maxFinite`.

## Requirements

Dart SDK `>=2.19.0 <4.0.0`.

## Tests

Run the package tests with:

```sh
dart test
```

## License

MIT. See [LICENSE](LICENSE).
