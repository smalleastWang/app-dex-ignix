class DecimalAutoCalculator {
  DecimalAutoCalculator._();

  /// 自动计算价格精度
  /// 根据价格数字来解析，默认是8位有效数字（有效数字是全部数字，包括前导零）
  /// 当price为空或解析出错时，默认返回2位小数精度
  ///
  /// 示例:
  /// 101010.00  -> 2  (6位整数 + 2位小数 = 8位有效数字)
  /// 10101.000  -> 3  (5位整数 + 3位小数 = 8位有效数字)
  /// 1010.1000  -> 4  (4位整数 + 4位小数 = 8位有效数字)
  /// 101.01000  -> 5  (3位整数 + 5位小数 = 8位有效数字)
  /// 10.101000  -> 6  (2位整数 + 6位小数 = 8位有效数字)
  /// 1.0101000  -> 7  (1位整数 + 7位小数 = 8位有效数字)
  /// 0.00101000 -> 8  (前导零也算有效数字，总共8位小数)
  /// 0.00000001 -> 8  (前导零也算有效数字，总共8位小数)
  /// ""         -> 2  (空字符串)
  /// "invalid"  -> 2  (解析错误)
  static int calculate(String? price, {int significantDigits = 8}) {
    if (price == null || price.isEmpty) return 2;

    try {
      // 检查是否为有效数字格式
      if (!RegExp(r'^[0-9]*\.?[0-9]*$').hasMatch(price) || price == '.') {
        return 2;
      }

      // 处理纯零的情况
      if (price.replaceAll(RegExp(r'[0.]'), '').isEmpty) {
        if (price.contains('.')) {
          return price.split('.')[1].length;
        }
        return 2;
      }

      // 分离整数和小数部分
      List<String> parts = price.contains('.') ? price.split('.') : [price, ''];

      String integerPart = parts[0];
      String decimalPart = parts.length > 1 ? parts[1] : '';

      // 移除整数部分的前导零
      integerPart = integerPart.replaceAll(RegExp(r'^0+'), '');
      if (integerPart.isEmpty) integerPart = '0';

      // 如果整数部分不是0，计算整数位数
      if (integerPart != '0') {
        int integerDigits = integerPart.length;

        // 如果整数位数已经大于等于目标有效数字，返回0小数位
        if (integerDigits >= significantDigits) {
          return 0;
        }

        // 计算需要的小数位数 = 目标有效数字 - 整数部分位数
        return significantDigits - integerDigits;
      }

      // 整数部分是0，需要查看小数部分
      if (decimalPart.isEmpty) {
        return 2; // 纯零情况
      }

      // 移除小数部分的前导零，找到第一个非零数字
      String trimmedDecimal = decimalPart.replaceAll(RegExp(r'^0+'), '');

      if (trimmedDecimal.isEmpty) {
        // 小数部分全是零
        return decimalPart.length;
      }

      // 前导零也算在有效位数内
      // 如果小数部分总位数小于等于有效数字位数，返回原始位数
      if (decimalPart.length <= significantDigits) {
        return decimalPart.length;
      }

      // 如果小数部分总位数大于有效数字位数，返回有效数字位数
      return significantDigits;
    } catch (e) {
      // 解析出错时返回默认2位小数
      return 2;
    }
  }
}
