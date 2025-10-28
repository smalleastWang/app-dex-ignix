/// 副图指标类型枚举
enum SubChartType {
  macd('MACD'),
  kdj('KDJ'),
  rsi('RSI'),
  wr('WR');

  const SubChartType(this.displayName);

  final String displayName;
}
