import 'package:ignix/core/extensions/int_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// 数字输入类型枚举
enum NumberInputType {
  positive, // 正数（支持小数）
  negative, // 负数（支持小数，自动添加负号）
}

/// 值限制错误类型枚举
enum ValueLimitError {
  exceedsMaximum, // 超过最大值
  belowMinimum, // 低于最小值
  normal, // 正常值
}

/// 自定义过滤格式化器
/// 当输入不匹配正则表达式时，保持原有值不变而不是清空
class CustomFilteringFormatter extends TextInputFormatter {
  final String pattern;

  CustomFilteringFormatter(this.pattern);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 如果新值匹配正则表达式，允许输入
    if (RegExp(pattern).hasMatch(newValue.text)) {
      return newValue;
    }

    // 如果不匹配，保持原有值不变
    return oldValue;
  }
}

/// 千位分隔符格式化器
/// 自动为数字添加千位分隔符（逗号）
class ThousandsSeparatorFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // 如果输入为空，返回原值
    if (text.isEmpty) {
      return newValue;
    }

    // 移除所有逗号，只保留数字、小数点和负号
    final cleanText = text.replaceAll(',', '');

    // 分离负号、整数部分和小数部分
    final isNegative = cleanText.startsWith('-');
    final workingText = isNegative ? cleanText.substring(1) : cleanText;

    final parts = workingText.split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '';

    // 为整数部分添加千位分隔符
    String formattedInteger = '';
    if (integerPart.isNotEmpty) {
      final formatter = NumberFormat('#,###');
      final number = int.tryParse(integerPart);
      if (number != null) {
        formattedInteger = formatter.format(number);
      } else {
        formattedInteger = integerPart;
      }
    }

    // 重新组合文本
    String formattedText = '';
    if (isNegative) formattedText += '-';
    formattedText += formattedInteger;
    if (decimalPart.isNotEmpty || workingText.endsWith('.')) {
      formattedText += '.';
      formattedText += decimalPart;
    }

    // 计算新的光标位置
    final oldCursorPos = newValue.selection.baseOffset;
    final oldCommaCount =
        oldValue.text.substring(0, oldCursorPos.safeClamp(0, oldValue.text.length)).split(',').length - 1;
    final newCommaCount =
        formattedText.substring(0, oldCursorPos.safeClamp(0, formattedText.length)).split(',').length - 1;
    final newCursorPos = (oldCursorPos + (newCommaCount - oldCommaCount)).safeClamp(
      0,
      formattedText.length,
    );

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: newCursorPos),
    );
  }
}

/// 值限制格式化器
/// 检查输入值是否在指定的最大值和最小值范围内
class ValueLimitFormatter extends TextInputFormatter {
  final double? minValue;
  final double? maxValue;
  final ValueChanged<ValueLimitError>? onValueExceeded;

  ValueLimitFormatter({this.minValue, this.maxValue, this.onValueExceeded});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // 如果输入为空，允许
    if (text.isEmpty) {
      return newValue;
    }

    // 移除逗号和负号来获取纯数字
    final cleanText = text.replaceAll(',', '').replaceAll('-', '');

    // 如果不是有效数字，返回新值（让其他格式化器处理）
    final value = double.tryParse(cleanText);
    if (value == null) {
      return newValue;
    }

    // 考虑负号
    final actualValue = text.startsWith('-') ? -value : value;

    // 检查最小值限制
    if (minValue != null && actualValue < minValue!) {
      onValueExceeded?.call(ValueLimitError.belowMinimum);
      return newValue; // 允许输入但触发错误回调
    }

    // 检查最大值限制
    if (maxValue != null && actualValue > maxValue!) {
      onValueExceeded?.call(ValueLimitError.exceedsMaximum);
      return newValue; // 允许输入但触发错误回调
    }

    // 如果值在正常范围内，通知调用方
    onValueExceeded?.call(ValueLimitError.normal);
    return newValue;
  }
}

/// 负数格式化器
/// 自动为输入的数字添加负号，并处理负号的清理
class NegativeNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // 如果输入为空，返回原值
    if (text.isEmpty) {
      return newValue;
    }

    // 如果只剩下负号（没有数字），清空输入框
    if (text == '-') {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // 移除逗号来检查纯数字内容
    final cleanText = text.replaceAll(',', '');

    // 如果只有负号和小数点，清空输入框
    if (cleanText == '-.' || cleanText == '-.') {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // 如果已经有负号，直接返回
    if (text.startsWith('-')) {
      return newValue;
    }

    // 如果输入的是数字或小数点，自动添加负号
    if (RegExp(r'^[\d.]').hasMatch(text)) {
      final newText = '-$text';
      return TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }

    return newValue;
  }
}

/// 精度格式化器
/// 限制小数位数，超过的部分直接截断（不四舍五入）
class PrecisionFormatter extends TextInputFormatter {
  final int precision;

  PrecisionFormatter({required this.precision});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // 如果输入为空，返回原值
    if (text.isEmpty) {
      return newValue;
    }

    // 移除逗号来检查纯数字内容
    final cleanText = text.replaceAll(',', '');

    // 检查是否包含小数点
    if (cleanText.contains('.')) {
      final parts = cleanText.split('.');
      if (parts.length == 2) {
        final decimalPart = parts[1];

        // 如果小数位数超过精度限制，截断到指定精度
        if (decimalPart.length > precision) {
          final truncatedDecimal = decimalPart.substring(0, precision);
          final truncatedCleanText = '${parts[0]}.${truncatedDecimal}';

          // 重新应用千位分隔符
          String formattedText = _addThousandsSeparator(truncatedCleanText);

          // 计算新的光标位置
          final newCursorPos = formattedText.length;

          return TextEditingValue(
            text: formattedText,
            selection: TextSelection.collapsed(offset: newCursorPos),
          );
        }
      }
    }

    return newValue;
  }

  /// 为数字添加千位分隔符
  String _addThousandsSeparator(String text) {
    // 分离负号、整数部分和小数部分
    final isNegative = text.startsWith('-');
    final workingText = isNegative ? text.substring(1) : text;

    final parts = workingText.split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '';

    // 为整数部分添加千位分隔符
    String formattedInteger = '';
    if (integerPart.isNotEmpty) {
      final formatter = NumberFormat('#,###');
      final number = int.tryParse(integerPart);
      if (number != null) {
        formattedInteger = formatter.format(number);
      } else {
        formattedInteger = integerPart;
      }
    }

    // 重新组合文本
    String formattedText = '';
    if (isNegative) formattedText += '-';
    formattedText += formattedInteger;
    if (decimalPart.isNotEmpty || workingText.endsWith('.')) {
      formattedText += '.';
      formattedText += decimalPart;
    }

    return formattedText;
  }
}

/// 数字输入格式化器工厂类
/// 提供便捷的方法来创建不同类型的格式化器组合
class NumberInputFormatters {
  /// 获取正则表达式模式
  static String getRegexPattern(NumberInputType inputType, {int? precision}) {
    String decimalPattern = '';
    if (precision != null && precision > 0) {
      decimalPattern = r'\.?\d{0,' + precision.toString() + r'}';
    } else {
      decimalPattern = r'\.?\d*';
    }

    switch (inputType) {
      case NumberInputType.positive:
        return r'^[\d,]*' + decimalPattern + r'$'; // 正数，允许小数和逗号
      case NumberInputType.negative:
        return r'^-?[\d,]*' + decimalPattern + r'$'; // 负数，允许负号、小数和逗号
    }
  }

  /// 创建格式化器列表
  static List<TextInputFormatter> createFormatters({
    required NumberInputType inputType,
    double? minValue,
    double? maxValue,
    ValueChanged<ValueLimitError>? onValueExceeded,
    int? precision,
  }) {
    final formatters = <TextInputFormatter>[
      CustomFilteringFormatter(getRegexPattern(inputType, precision: precision)),
      ThousandsSeparatorFormatter(),
    ];

    if (inputType == NumberInputType.negative) {
      formatters.add(NegativeNumberFormatter());
    }

    // 添加精度格式化器（在千位分隔符之后但在值限制之前）
    if (precision != null && precision > 0) {
      formatters.add(PrecisionFormatter(precision: precision));
    }

    // 添加值限制格式化器（放在最后，确保在其他格式化后进行验证）
    if (minValue != null || maxValue != null) {
      formatters.add(
        ValueLimitFormatter(
          minValue: minValue,
          maxValue: maxValue,
          onValueExceeded: onValueExceeded,
        ),
      );
    }

    return formatters;
  }

  /// 获取键盘类型
  static TextInputType getKeyboardType(NumberInputType inputType) {
    return const TextInputType.numberWithOptions(decimal: true);
  }
}

class NumberInputFormatter {
  static String formatValue(String value, TextEditingController textEditingController, NumberInputType inputType,
      {int? precision}) {
    TextEditingValue textEditingValue = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );

    final formatters = NumberInputFormatters.createFormatters(inputType: inputType, precision: precision);
    for (final formatter in formatters) {
      textEditingValue = formatter.formatEditUpdate(textEditingController.value, textEditingValue);
    }

    return textEditingValue.text;
  }

  static String formatValueSimple(String value, NumberInputType inputType, {int? precision}) {
    TextEditingValue textEditingValue = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );

    const emptyOldValue = TextEditingValue(
      text: '',
      selection: TextSelection.collapsed(offset: 0),
    );

    final formatters = NumberInputFormatters.createFormatters(inputType: inputType, precision: precision);
    for (final formatter in formatters) {
      textEditingValue = formatter.formatEditUpdate(emptyOldValue, textEditingValue);
    }

    return textEditingValue.text;
  }
}
