import 'package:iginx/core/extensions/decimal_ext.dart';
import 'package:iginx/core/extensions/double_ext.dart';
import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

class NumberUtils {
  NumberUtils._();

  static CompareResult compareStringNumbers(String? a, String? b) {
    try {
      final result = (Decimal.tryParse(a ?? "0") ?? Decimal.zero).compareTo(Decimal.tryParse(b ?? "0") ?? Decimal.zero);

      if (result < 0) {
        return CompareResult.less;
      } else if (result > 0) {
        return CompareResult.greater;
      } else {
        return CompareResult.equal;
      }
    } catch (error) {
      error.log(message: "compareStringNumbers, left: $a, right: $b");
      return CompareResult.equal;
    }
  }

  static bool isLessThanZero(String? number) {
    return (Decimal.tryParse(number.ifNullOrEmpty("")) ?? Decimal.zero) < Decimal.zero;
  }

  static bool isGreaterThanZero(String? number) {
    return (Decimal.tryParse(number.ifNullOrEmpty("")) ?? Decimal.zero) > Decimal.zero;
  }

  static String add(String a, String b) {
    final result = (Decimal.tryParse(a) ?? Decimal.zero) + (Decimal.tryParse(b) ?? Decimal.zero);
    return result.toString();
  }

  static bool isZero(String? number) {
    return (Decimal.tryParse(number.ifNullOrEmpty("")) ?? Decimal.zero) == Decimal.zero;
  }

  static bool isGreaterOrEqualToZero(String? number) {
    return (Decimal.tryParse(number.ifNullOrEmpty("")) ?? Decimal.zero) >= Decimal.zero;
  }

  static String sub(String a, String b) {
    final result = (Decimal.tryParse(a) ?? Decimal.zero) - (Decimal.tryParse(b) ?? Decimal.zero);
    return result.toString();
  }

  static String multiply(String a, String b) {
    final result = (Decimal.tryParse(a) ?? Decimal.zero) * (Decimal.tryParse(b) ?? Decimal.zero);
    return result.toString();
  }

  static String divide(String a, String b, {int scale = 18}) {
    if (b == "0") return "0";

    final result = (Decimal.parse(a) / Decimal.parse(b)).toDecimal(scaleOnInfinitePrecision: scale);
    return result.toString();
  }

  static String pow(String number, String exponent) {
    final numberDecimal = Decimal.tryParse(number) ?? Decimal.zero;
    final exponentDecimal = Decimal.tryParse(exponent) ?? Decimal.zero;
    final result = numberDecimal.pow(exponentDecimal.toInt()).toDecimal(scaleOnInfinitePrecision: 18);
    return result.toString();
  }

  static String abs(String a) {
    final result = (Decimal.tryParse(a) ?? Decimal.zero).abs();
    return result.toString();
  }

  static String round(String value, {int precision = 2}) {
    final decimalValue = Decimal.tryParse(value);
    if (decimalValue == null) return "0";

    final decimalPlaces = decimalValue.getDecimalPlaces();
    if (decimalPlaces == 0) return decimalValue.toString();

    return decimalValue.round(scale: precision).truncateTo(precision).toString();
  }

  static String clearNumberComma(String value) {
    return value.replaceAll(",", "");
  }

  static String formatFixed(
    String? value, {
    int precision = 2,
    bool padWithZero = false,
  }) {
    if (value.isNullOrEmpty()) return "0";
    if (value == "--") return "--";

    final str = value.toString();
    final parts = str.split('.');

    final integerPart = parts[0];
    String decimalPart = parts.length > 1 ? parts[1] : '';

    if (decimalPart.length > precision) {
      decimalPart = decimalPart.substring(0, precision);
    } else if (padWithZero) {
      decimalPart = decimalPart.padRight(precision, '0');
    }

    final result = precision == 0
        ? integerPart
        : '$integerPart.${decimalPart.isEmpty ? ''.padRight(precision, '0') : decimalPart}';

    return result;
  }

  static String simplifyNumber(String? number, {int? fixCount}) {
    if (number.isNullOrEmpty()) return "--";

    final numValue = double.tryParse(number!) ?? 0;

    final isNegativeNumber = numValue < 0;
    final absNumber = numValue.abs();
    final fixCountNum = fixCount ?? 2;

    if (absNumber < 1000) {
      return '${isNegativeNumber ? '-' : ''}${absNumber.toStringAsFixed(0)}';
    } else if (absNumber < 1000000) {
      return '${isNegativeNumber ? '-' : ''}${(absNumber / 1000).toStringAsFixed(fixCountNum)}K';
    } else if (absNumber < 1000000000) {
      return '${isNegativeNumber ? '-' : ''}${(absNumber / 1000000).toStringAsFixed(fixCountNum)}M';
    } else {
      return '${isNegativeNumber ? '-' : ''}${(absNumber / 1000000000).toStringAsFixed(fixCountNum)}B';
    }
  }

  static String formatThousandSeparator(String input, {int decimalDigits = 2, String? symbol = ''}) {
    final number = double.tryParse(input);
    if (number == null) return input;

    return NumberFormat.currency(
      locale: 'en_US',
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(number.truncateTo(decimalDigits)).trim();
  }

  static int getDecimalPlaces(String number) {
    String str = number;
    str = str.replaceAll(RegExp(r'0*$'), '');
    if (str.contains('.')) {
      return str.split('.')[1].length;
    }
    return 0;
  }

  static String max(String? a, String? b) {
    final result =
        (Decimal.tryParse(a ?? "0") ?? Decimal.zero).compareTo(Decimal.tryParse(b ?? "0") ?? Decimal.zero) > 0 ? a : b;
    return result.toString();
  }

  static String min(String? a, String? b) {
    final result =
        (Decimal.tryParse(a ?? "0") ?? Decimal.zero).compareTo(Decimal.tryParse(b ?? "0") ?? Decimal.zero) < 0 ? a : b;
    return result.toString();
  }
}

enum CompareResult { greater, less, equal }
