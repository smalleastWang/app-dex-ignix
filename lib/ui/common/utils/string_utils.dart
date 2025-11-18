import 'package:ignix/core/extensions/double_ext.dart';
import 'package:intl/intl.dart';

extension StringUtils on String? {
  double get toDouble => _toDouble(this);

  String get formatted => _formatNumber(value: this, decimalDigits: -1);

  /// 格式小数点后两位
  String get formatted2 => _formatNumber(value: this);

  String get formatted$2 => _formatNumber(value: this, is$: true);

  String get formatted$2And => _formatNumber(value: this, is$: true, isAdd: true);

  String get formatted$6 => _formatNumber(value: this, is$: true, decimalDigits: 6);

  /// 头+ 乘 100 并显示%
  String get formattedOfPercent => _formatNumber(value: this, isAdd: true, isPercentPattern: true);

  String get formattedOfPercent0 => _formatNumber(value: this, decimalDigits: 0, isPercentPattern: true);

  String get formattedOfPercent1 => _formatNumber(value: this, decimalDigits: 1, isPercentPattern: true);

  String get formattedOfPercent2 => _formatNumber(value: this, isPercentPattern: true);

  String get formattedOfFeeRate => _formatNumber(value: this, decimalDigits: 3, isPercentPattern: true);

  /// 尾部显示 X
  String get formattedEndX => "${_formatNumber(value: this, decimalDigits: 0)}x";

  /// 头部显示 +
  String get formattedAdd => _formatNumber(value: this, isAdd: true);

  /// 头部显示 +$
  String get formattedAdd$ => _formatNumber(value: this, isAdd: true, is$: true);

  /// 转化单位 M
  String get formattedOfUnit => _formatNumberCustom();

  String get formattedOfUnitAt$ => _formatNumberCustom(begin: '\$');

  /// 显示 yyyy-MM-dd HH:mm:ss
  String? get formatIsoDate => _formatIsoDate(this);

  /// 显示 yyyy-MM-dd
  String? get formatIsoDay => _formatIsoDate(this, format: "yyyy-MM-dd");

  String? get formatIsoyyyyMMdd => _formatIsoDate(this, format: "yyyy/MM/dd");

  /// 显示 MM/dd
  String? get formatIsoMMdd => _formatIsoDate(this, format: "MM/dd");

  /// 显示 HH:mm:ss
  String? get formatIsoTime => _formatIsoDate("HH:mm:ss");

  double _toDouble(String? value) {
    try {
      if (value == null) return 0;
      return double.tryParse(value.replaceAll(",", "").trim()) ?? 0;
    } catch (e) {
      return 0;
    }
  }

  String? _formatIsoDate(String? isoDate, {String? format = "yyyy-MM-dd HH:mm:ss"}) {
    if (isoDate == null) return null;
    DateTime? dateTime = DateTime.tryParse(isoDate)?.toLocal();
    if (dateTime == null) return null;
    return DateFormat(format).format(dateTime);
  }

  static String getUtcFormatedDateString() {
    final utcNow = DateTime.now().toUtc();
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    return '${formatter.format(utcNow)}(UTC)';
  }

  String _formatNumberCustom({
    String begin = '',
  }) {
    String numberStr = this ?? "";
    try {
      double number = double.tryParse(numberStr.replaceAll(",", "").trim()) ?? 0;

      if (number >= 1000000000) {
        double value = number / 1000000000;
        return '$begin${_formatNumber(num: value)}B'; // 十亿
      } else if (number >= 1000000) {
        double value = number / 1000000;
        return '$begin${_formatNumber(num: value)}M'; // 百万
      } else if (number >= 1000) {
        double value = number / 1000;
        return '$begin${_formatNumber(num: value)}K'; // 千
      } else {
        return '$begin${_formatNumber(num: number)}'; // 小于1000
      }
    } catch (e) {
      return numberStr;
    }
  }

  // 处理整数情况
  String formatNumber({int decimalDigits = 2}) {
    return _formatNumber(value: this, decimalDigits: decimalDigits);
  }

  // 处理整数情况
  String _formatNumber(
      {double? num,
      String? value,
      double? baseNumOfMultiplication,
      int decimalDigits = 2,
      bool is$ = false,
      bool isAdd = false,
      bool isPercentPattern = false}) {
    double val = 0;
    if (num != null) {
      val = num;
    } else if (value != null) {
      val = value.toDouble;
    }
    if (baseNumOfMultiplication != null) {
      val = val * baseNumOfMultiplication;
    }

    if (decimalDigits < 0) {
      decimalDigits = val.getDecimalPlaces();
    }

    NumberFormat formatter = NumberFormat.currency(
      locale: 'en_US',
      decimalDigits: decimalDigits,
      symbol: is$ ? '\$' : "",
    );

    if (isPercentPattern) {
      formatter = NumberFormat.percentPattern()
        ..minimumFractionDigits = decimalDigits
        ..maximumFractionDigits = decimalDigits;
    }

    int trIndex = decimalDigits + (isPercentPattern ? 2 : 0);
    String tmp = formatter.format(val.truncateTo(trIndex));
    if (isAdd) {
      tmp = "${val >= 0 ? "+" : ""}$tmp";
    }
    return tmp;
  }


  String calculatePnlPercentage(String? vol) {
    final pnlValue = toDouble;
    final volValue = vol.toDouble;
    if (volValue == 0) return '0'.formattedOfPercent;
    return "${pnlValue / volValue}".formattedOfPercent;
  }
}
