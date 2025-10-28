/// 指标类型枚举
enum IndicatorType {
  ma('MA'),
  ema('EMA'),
  boll('BOLL');

  const IndicatorType(this.displayName);

  final String displayName;
}
