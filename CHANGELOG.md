## 1.1.0

Added:
- `doubleFromDynamic` converts `double`, `int`, `Decimal`, and `String` values; an optional fallback applies to unparseable strings, while null and unsupported values return null.
- `DoubleExtn` converts `double` values to `Rational` and `Decimal`, handles infinities and finite extremes, and supports rounding to positive or negative decimal places.
- `doubleMax` and `doubleMin` expose the finite `double` bounds.

## 1.0.0

- Initial version.
