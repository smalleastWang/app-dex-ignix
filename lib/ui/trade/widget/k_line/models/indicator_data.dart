/// 指标数据实体
class IndicatorData {
  final int index;
  final double? ma5;
  final double? ma10;
  final double? ma20;
  final double? ema5;
  final double? ema10;
  final double? ema20;
  final double? bollUpper;
  final double? bollMiddle;
  final double? bollLower;

  // 副图指标数据
  final double? ema12; // 用于MACD计算
  final double? ema26; // 用于MACD计算
  final double? macd;
  final double? macdSignal;
  final double? macdHistogram;
  final double? kdjK;
  final double? kdjD;
  final double? kdjJ;
  final double? rsi6;
  final double? rsi12;
  final double? rsi24;
  final double? wr;

  IndicatorData({
    required this.index,
    this.ma5,
    this.ma10,
    this.ma20,
    this.ema5,
    this.ema10,
    this.ema20,
    this.bollUpper,
    this.bollMiddle,
    this.bollLower,
    this.ema12,
    this.ema26,
    this.macd,
    this.macdSignal,
    this.macdHistogram,
    this.kdjK,
    this.kdjD,
    this.kdjJ,
    this.rsi6,
    this.rsi12,
    this.rsi24,
    this.wr,
  });
}
