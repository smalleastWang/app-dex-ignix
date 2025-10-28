extension DoubleExt on double {
  double truncateTo(int decimalDigits) {
    if (decimalDigits < 0) return this;

    final str = toStringAsFixed(11).replaceFirst(RegExp(r'\.?0+$'), '');
    final parts = str.split('.');
    if (parts.length == 1 || decimalDigits == 0) {
      return double.parse(parts[0]);
    }

    final intPart = parts[0];
    final fracPart = parts[1];
    final truncatedFrac = fracPart.length > decimalDigits ? fracPart.substring(0, decimalDigits) : fracPart;

    return double.parse('$intPart.$truncatedFrac');
  }

  int getDecimalPlaces() {
    String str = toString();
    str = str.replaceAll(RegExp(r'0*$'), '');
    if (str.contains('.')) {
      return str.split('.')[1].length;
    }
    return 0;
  }

  double safeClamp(double a, double b) {
    final lower = a < b ? a : b;
    final upper = a > b ? a : b;
    // ignore: unnecessary_this
    return this.clamp(lower, upper);
  }
}
