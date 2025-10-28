import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 价格格式化工具类
class PriceFormatter {
  PriceFormatter._(); // 私有构造函数，禁止实例化

  /// 特殊的价格格式化函数，用于处理小数点后连续0超过4个的价格
  /// 例如：0.0000000001 -> "0.0" + 下标显示"(8)" + "1"
  static String formatSpecialPrice(double price, {int? decimal}) {
    // 处理无效数值
    if (!price.isFinite) {
      return price.isNaN ? 'NaN' : (price.isNegative ? '-∞' : '∞');
    }

    if (price == 0) return '0';

    // 处理负数
    bool isNegative = price < 0;
    double absPrice = price.abs();

    // 处理科学计数法表示的小数
    String priceStr;
    if (absPrice.toString().contains('e')) {
      // 对于科学计数法，使用toStringAsFixed来展开为完整的小数形式
      // 使用一个足够大的精度来确保不丢失信息
      priceStr = absPrice.toStringAsFixed(20);
      // 移除末尾的0
      priceStr = priceStr.replaceAll(RegExp(r'0+$'), '');
      if (priceStr.endsWith('.')) {
        priceStr = priceStr.substring(0, priceStr.length - 1);
      }
    } else {
      priceStr = absPrice.toString();
    }

    // 如果没有小数点，直接返回
    if (!priceStr.contains('.')) {
      return isNegative ? '-$priceStr' : priceStr;
    }

    List<String> parts = priceStr.split('.');
    String intPart = parts[0];
    String decimalPart = parts[1];

    // 如果不是0.0开头的小数，根据价格动态确定精度
    if (intPart != '0' || !decimalPart.startsWith('0')) {
      // 使用传入的精度参数，或者根据价格动态确定精度
      int decimalPlaces;
      if (decimal != null) {
        decimalPlaces = decimal;
      } else if (absPrice >= 1.0) {
        decimalPlaces = 2;
      } else {
        decimalPlaces = _calculateOptimalDecimalPlaces(absPrice);
      }
      String formattedPrice = absPrice.toStringAsFixed(decimalPlaces);
      return isNegative ? '-$formattedPrice' : formattedPrice;
    }

    // 计算连续的0的个数
    int consecutiveZeros = 0;
    for (int i = 0; i < decimalPart.length; i++) {
      if (decimalPart[i] == '0') {
        consecutiveZeros++;
      } else {
        break;
      }
    }

    // 如果连续的0个数小于等于3，使用常规格式化
    if (consecutiveZeros <= 3) {
      // 使用传入的精度参数，或者根据情况自动计算
      int decimalPlaces;
      if (decimal != null) {
        decimalPlaces = decimal;
      } else {
        decimalPlaces = math.max(2, consecutiveZeros + 2);
      }
      String formattedPrice = absPrice.toStringAsFixed(decimalPlaces);
      return isNegative ? '-$formattedPrice' : formattedPrice;
    }

    // 获取第一个非0数字及其后的数字
    String nonZeroPart = decimalPart.substring(consecutiveZeros);
    if (nonZeroPart.isEmpty) {
      return isNegative ? '-0' : '0';
    }

    // 如果指定了精度，使用指定的精度
    if (decimal != null) {
      // 计算需要显示的非零部分长度
      int nonZeroLength = decimal - consecutiveZeros;
      if (nonZeroLength > 0) {
        // 如果非零部分长度不够，补零
        if (nonZeroPart.length < nonZeroLength) {
          nonZeroPart = nonZeroPart.padRight(nonZeroLength, '0');
        } else {
          nonZeroPart = nonZeroPart.substring(0, nonZeroLength);
        }
      } else {
        nonZeroPart = '';
      }
    }

    String formattedPrice = '0.0($consecutiveZeros)$nonZeroPart';
    return isNegative ? '-$formattedPrice' : formattedPrice;
  }

  /// 特殊价格的富文本构建器，用于在界面中显示带下标的价格
  static List<TextSpan> buildSpecialPriceSpans(
    double price,
    TextStyle normalStyle,
    TextStyle subscriptStyle, {
    int? decimal,
  }) {
    // 处理无效数值
    if (!price.isFinite) {
      String text = price.isNaN ? 'NaN' : (price.isNegative ? '-∞' : '∞');
      return [TextSpan(text: text, style: normalStyle)];
    }

    if (price == 0) return [TextSpan(text: '0', style: normalStyle)];

    // 处理负数
    bool isNegative = price < 0;
    double absPrice = price.abs();

    // 处理科学计数法表示的小数
    String priceStr;
    if (absPrice.toString().contains('e')) {
      // 对于科学计数法，使用toStringAsFixed来展开为完整的小数形式
      // 使用一个足够大的精度来确保不丢失信息
      priceStr = absPrice.toStringAsFixed(20);
      // 移除末尾的0
      priceStr = priceStr.replaceAll(RegExp(r'0+$'), '');
      if (priceStr.endsWith('.')) {
        priceStr = priceStr.substring(0, priceStr.length - 1);
      }
    } else {
      priceStr = absPrice.toString();
    }

    // 如果没有小数点，直接返回
    if (!priceStr.contains('.')) {
      return [TextSpan(text: isNegative ? '-$priceStr' : priceStr, style: normalStyle)];
    }

    List<String> parts = priceStr.split('.');
    String intPart = parts[0];
    String decimalPart = parts[1];

    // 如果不是0.0开头的小数，根据价格动态确定精度
    if (intPart != '0' || !decimalPart.startsWith('0')) {
      // 使用传入的精度参数，或者根据价格动态确定精度
      int decimalPlaces;
      if (decimal != null) {
        decimalPlaces = decimal;
      } else if (absPrice >= 1.0) {
        decimalPlaces = 2;
      } else {
        decimalPlaces = _calculateOptimalDecimalPlaces(absPrice);
      }
      String formattedPrice = absPrice.toStringAsFixed(decimalPlaces);
      return [TextSpan(text: isNegative ? '-$formattedPrice' : formattedPrice, style: normalStyle)];
    }

    // 计算连续的0的个数
    int consecutiveZeros = 0;
    for (int i = 0; i < decimalPart.length; i++) {
      if (decimalPart[i] == '0') {
        consecutiveZeros++;
      } else {
        break;
      }
    }

    // 如果连续的0个数小于等于3，使用常规格式化
    if (consecutiveZeros <= 3) {
      // 使用传入的精度参数，或者根据情况自动计算
      int decimalPlaces;
      if (decimal != null) {
        decimalPlaces = decimal;
      } else {
        decimalPlaces = math.max(2, consecutiveZeros + 2);
      }
      String formattedPrice = absPrice.toStringAsFixed(decimalPlaces);
      return [TextSpan(text: isNegative ? '-$formattedPrice' : formattedPrice, style: normalStyle)];
    }

    // 获取第一个非0数字及其后的数字
    String nonZeroPart = decimalPart.substring(consecutiveZeros);
    if (nonZeroPart.isEmpty) {
      return [TextSpan(text: isNegative ? '-0' : '0', style: normalStyle)];
    }

    // 如果指定了精度，使用指定的精度
    if (decimal != null) {
      // 计算需要显示的非零部分长度
      int nonZeroLength = decimal - consecutiveZeros;
      if (nonZeroLength > 0) {
        // 如果非零部分长度不够，补零
        if (nonZeroPart.length < nonZeroLength) {
          nonZeroPart = nonZeroPart.padRight(nonZeroLength, '0');
        } else {
          nonZeroPart = nonZeroPart.substring(0, nonZeroLength);
        }
      } else {
        nonZeroPart = '';
      }
    }

    List<TextSpan> spans = [];

    // 添加负号（如果是负数）
    if (isNegative) {
      spans.add(TextSpan(text: '-', style: normalStyle));
    }

    spans.addAll([
      TextSpan(text: '0.0', style: normalStyle),
      TextSpan(text: '($consecutiveZeros)', style: subscriptStyle),
      TextSpan(text: nonZeroPart, style: normalStyle),
    ]);

    return spans;
  }

  /// 根据价格值计算最优的小数位数
  /// 对于小于1的价格，确保显示足够的有效数字
  static int _calculateOptimalDecimalPlaces(double price) {
    if (price >= 1.0) return 2;
    if (price == 0) return 2;

    // 处理负数
    double absPrice = price.abs();

    // 转换为字符串来分析小数位数
    String priceStr = absPrice.toString();
    if (priceStr.contains('e')) {
      // 科学计数法的情况，展开为完整小数
      priceStr = absPrice.toStringAsFixed(20);
      priceStr = priceStr.replaceAll(RegExp(r'0+$'), '');
      if (priceStr.endsWith('.')) {
        priceStr = priceStr.substring(0, priceStr.length - 1);
      }
    }

    if (!priceStr.contains('.')) return 2;

    String decimalPart = priceStr.split('.')[1];

    // 计算有效数字的位置
    int significantDigits = 0;
    int totalDecimals = 0;
    bool foundFirstNonZero = false;

    for (int i = 0; i < decimalPart.length; i++) {
      totalDecimals++;
      if (decimalPart[i] != '0') {
        if (!foundFirstNonZero) {
          foundFirstNonZero = true;
        }
        significantDigits++;

        // 对于小于1的价格，显示到第6位有效数字后停止
        if (foundFirstNonZero && significantDigits >= 6) {
          return totalDecimals;
        }
      }
    }

    // 最少显示4位小数，最多12位小数
    return math.max(4, math.min(12, totalDecimals));
  }
}
