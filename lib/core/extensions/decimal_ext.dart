import 'package:decimal/decimal.dart';

extension DecimalExt on Decimal {
  Decimal truncateTo(int precision) {
    if (precision < 0) {
      throw ArgumentError('fractionDigits must be non-negative');
    }

    final str = toString();
    final parts = str.split('.');
    if (parts.length == 1 || precision == 0) {
      return Decimal.parse(parts[0]);
    }

    final intPart = parts[0];
    final fracPart = parts[1];
    final truncatedFrac =
        fracPart.length > precision ? fracPart.substring(0, precision) : fracPart.padRight(precision, '0');

    return Decimal.parse('$intPart.$truncatedFrac');
  }

  int getDecimalPlaces() {
    String str = toString();
    str = str.replaceAll(RegExp(r'0*$'), '');
    if (str.contains('.')) {
      return str.split('.')[1].length;
    }
    return 0;
  }

  int toInt({bool round = false}) {
    if (round) {
      return (this + Decimal.parse('0.5')).toBigInt().toInt();
    } else {
      return toBigInt().toInt();
    }
  }
}
