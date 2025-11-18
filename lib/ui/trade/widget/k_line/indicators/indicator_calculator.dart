import 'dart:math' as math;

import 'package:ignix/domain/market/entities/k_line_item.dart';

import '../models/indicator_data.dart';

/// 指标计算器类
class IndicatorCalculator {
  IndicatorCalculator._(); // 私有构造函数，禁止实例化

  /// 计算所有指标数据
  static List<IndicatorData> calculateIndicators(List<KLineItem> data) {
    if (data.isEmpty) return [];

    List<IndicatorData> indicatorData = [];

    for (int index = 0; index < data.length; index++) {
      indicatorData.add(IndicatorData(
        index: index,
        ma5: _calculateMA(data, indicatorData, index, 5),
        ma10: _calculateMA(data, indicatorData, index, 10),
        ma20: _calculateMA(data, indicatorData, index, 20),
        ema5: _calculateEMA(data, indicatorData, index, 5),
        ema10: _calculateEMA(data, indicatorData, index, 10),
        ema20: _calculateEMA(data, indicatorData, index, 20),
        bollUpper: _calculateBollUpper(data, indicatorData, index, 20),
        bollMiddle: _calculateBollMiddle(data, indicatorData, index, 20),
        bollLower: _calculateBollLower(data, indicatorData, index, 20),
        ema12: _calculateEMAForPeriod(data, indicatorData, index, 12),
        ema26: _calculateEMAForPeriod(data, indicatorData, index, 26),
        macd: _calculateMACD(data, indicatorData, index),
        macdSignal: _calculateMACDSignal(data, indicatorData, index),
        macdHistogram: _calculateMACDHistogram(data, indicatorData, index),
        kdjK: _calculateKDJK(data, indicatorData, index),
        kdjD: _calculateKDJD(data, indicatorData, index),
        kdjJ: _calculateKDJJ(data, indicatorData, index),
        rsi6: _calculateRSI(data, indicatorData, index, 6),
        rsi12: _calculateRSI(data, indicatorData, index, 12),
        rsi24: _calculateRSI(data, indicatorData, index, 24),
        wr: _calculateWR(data, indicatorData, index, 14),
      ));
    }

    return indicatorData;
  }

  /// 计算移动平均线 (MA)
  static double? _calculateMA(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    if (index < period - 1) return null;

    double sum = 0;
    for (int i = index - period + 1; i <= index; i++) {
      sum += data[i].close;
    }
    return sum / period;
  }

  /// 计算指数移动平均线 (EMA)
  static double? _calculateEMA(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    if (index < period - 1) return null;

    final double multiplier = 2.0 / (period + 1);

    // 使用第一个MA值作为EMA的初始值
    if (index == period - 1) {
      return _calculateMA(data, indicatorData, index, period);
    }

    // 从缓存中获取前一个EMA值，如果没有则计算
    double? previousEMA;
    if (index > 0 && indicatorData.length > index - 1) {
      switch (period) {
        case 5:
          previousEMA = indicatorData[index - 1].ema5;
          break;
        case 10:
          previousEMA = indicatorData[index - 1].ema10;
          break;
        case 20:
          previousEMA = indicatorData[index - 1].ema20;
          break;
      }
    }

    // 如果没有前一个EMA值，从头开始计算
    if (previousEMA == null) {
      double ema = _calculateMA(data, indicatorData, period - 1, period)!;
      for (int i = period; i <= index; i++) {
        ema = (data[i].close * multiplier) + (ema * (1 - multiplier));
      }
      return ema;
    }

    return (data[index].close * multiplier) + (previousEMA * (1 - multiplier));
  }

  /// 计算布林带上轨
  static double? _calculateBollUpper(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    final double? middle = _calculateBollMiddle(data, indicatorData, index, period);
    final double? stdDev = _calculateStandardDeviation(data, index, period);

    if (middle == null || stdDev == null) return null;
    return middle + (2 * stdDev);
  }

  /// 计算布林带中轨 (实际上就是MA)
  static double? _calculateBollMiddle(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    return _calculateMA(data, indicatorData, index, period);
  }

  /// 计算布林带下轨
  static double? _calculateBollLower(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    final double? middle = _calculateBollMiddle(data, indicatorData, index, period);
    final double? stdDev = _calculateStandardDeviation(data, index, period);

    if (middle == null || stdDev == null) return null;
    return middle - (2 * stdDev);
  }

  /// 计算标准差
  static double? _calculateStandardDeviation(List<KLineItem> data, int index, int period) {
    if (index < period - 1) return null;

    final double? mean = _calculateMA(data, [], index, period);
    if (mean == null) return null;

    double sumSquaredDifferences = 0;
    for (int i = index - period + 1; i <= index; i++) {
      final double difference = data[i].close - mean;
      sumSquaredDifferences += difference * difference;
    }

    return math.sqrt(sumSquaredDifferences / period);
  }

  /// 计算MACD
  static double? _calculateMACD(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    // 使用缓存的EMA值或直接计算
    double? ema12, ema26;

    if (indicatorData.length > index) {
      ema12 = indicatorData[index].ema12;
      ema26 = indicatorData[index].ema26;
    } else {
      ema12 = _calculateEMAForPeriod(data, indicatorData, index, 12);
      ema26 = _calculateEMAForPeriod(data, indicatorData, index, 26);
    }

    if (ema12 == null || ema26 == null) return null;
    return ema12 - ema26;
  }

  /// 计算MACD信号线 (DEA)
  static double? _calculateMACDSignal(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    // 信号线是MACD的9日EMA
    final double? macd = _calculateMACD(data, indicatorData, index);
    if (macd == null) return null;

    // 如果是第一个有效的MACD值，直接返回作为初始信号线
    if (index == 25) {
      // 26-1，因为MACD从第26个数据开始有值
      return macd;
    }

    // 使用缓存的前一个信号线值
    double? prevSignal;
    if (index > 0 && indicatorData.length > index - 1) {
      prevSignal = indicatorData[index - 1].macdSignal;
    }

    if (prevSignal == null) {
      // 如果没有前一个信号线值，从头开始计算
      double signal = 0;
      int validCount = 0;

      // 找到第一个有效的MACD值作为初始信号线
      for (int i = 25; i <= index; i++) {
        final double? iMacd = _calculateMACD(data, indicatorData, i);
        if (iMacd != null) {
          if (validCount == 0) {
            signal = iMacd; // 第一个MACD值作为初始信号线
          } else {
            // 信号线 = 前一日信号线 × 8/10 + 今日MACD × 2/10
            signal = signal * 0.8 + iMacd * 0.2;
          }
          validCount++;
        }
      }
      return validCount > 0 ? signal : null;
    }

    // 信号线 = 前一日信号线 × 8/10 + 今日MACD × 2/10
    return prevSignal * 0.8 + macd * 0.2;
  }

  /// 计算MACD柱状图
  static double? _calculateMACDHistogram(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    final double? macd = _calculateMACD(data, indicatorData, index);
    final double? signal = _calculateMACDSignal(data, indicatorData, index);

    if (macd == null || signal == null) return null;
    return macd - signal;
  }

  /// 计算KDJ的K值
  static double? _calculateKDJK(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    if (index < 8) return null; // 需要至少9天数据

    // 计算9日内的最高价和最低价
    double highest = data[index].high;
    double lowest = data[index].low;

    for (int i = math.max(0, index - 8); i <= index; i++) {
      highest = math.max(highest, data[i].high);
      lowest = math.min(lowest, data[i].low);
    }

    if (highest == lowest) return 50.0;

    final double rsv = (data[index].close - lowest) / (highest - lowest) * 100;

    // K值 = 2/3 × 前一日K值 + 1/3 × 当日RSV
    // 使用缓存避免递归
    double? prevK;
    if (index > 0 && indicatorData.length > index - 1) {
      prevK = indicatorData[index - 1].kdjK;
    }

    if (prevK == null) {
      // 如果没有前一个K值，从头开始计算
      double k = 50.0; // 初始K值
      for (int i = math.max(0, index - 8); i <= index; i++) {
        double iHighest = data[i].high;
        double iLowest = data[i].low;

        for (int j = math.max(0, i - 8); j <= i; j++) {
          iHighest = math.max(iHighest, data[j].high);
          iLowest = math.min(iLowest, data[j].low);
        }

        if (iHighest != iLowest) {
          final double iRsv = (data[i].close - iLowest) / (iHighest - iLowest) * 100;
          k = (2.0 / 3.0) * k + (1.0 / 3.0) * iRsv;
        }
      }
      return k;
    }

    return (2.0 / 3.0) * prevK + (1.0 / 3.0) * rsv;
  }

  /// 计算KDJ的D值
  static double? _calculateKDJD(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    if (index < 8) return null;

    final double? k = _calculateKDJK(data, indicatorData, index);
    if (k == null) return null;

    // D值 = 2/3 × 前一日D值 + 1/3 × 当日K值
    // 使用缓存避免递归
    double? prevD;
    if (index > 0 && indicatorData.length > index - 1) {
      prevD = indicatorData[index - 1].kdjD;
    }

    if (prevD == null) {
      // 如果没有前一个D值，从头开始计算
      double d = 50.0; // 初始D值
      for (int i = math.max(0, index - 8); i <= index; i++) {
        final double? iK = _calculateKDJK(data, indicatorData, i);
        if (iK != null) {
          d = (2.0 / 3.0) * d + (1.0 / 3.0) * iK;
        }
      }
      return d;
    }

    return (2.0 / 3.0) * prevD + (1.0 / 3.0) * k;
  }

  /// 计算KDJ的J值
  static double? _calculateKDJJ(List<KLineItem> data, List<IndicatorData> indicatorData, int index) {
    final double? k = _calculateKDJK(data, indicatorData, index);
    final double? d = _calculateKDJD(data, indicatorData, index);

    if (k == null || d == null) return null;
    return 3 * k - 2 * d;
  }

  /// 计算RSI (使用Wilder's平滑方法)
  static double? _calculateRSI(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    if (index < period) return null;

    // 如果是第一个RSI值，使用简单平均
    if (index == period) {
      double gains = 0;
      double losses = 0;

      for (int i = index - period + 1; i <= index; i++) {
        final double change = data[i].close - data[i - 1].close;
        if (change > 0) {
          gains += change;
        } else {
          losses += -change;
        }
      }

      final double avgGain = gains / period;
      final double avgLoss = losses / period;

      if (avgLoss == 0) return 100.0;

      final double rs = avgGain / avgLoss;
      return 100 - (100 / (1 + rs));
    }

    // 对于后续的RSI值，使用Wilder's平滑方法
    final double? prevRSI = _getPreviousRSI(indicatorData, index - 1, period);
    if (prevRSI == null) {
      // 如果没有前一个RSI值，从头开始计算
      return _calculateRSI(data, indicatorData, period, period);
    }

    // 计算当前价格变化
    final double change = data[index].close - data[index - 1].close;
    final double currentGain = change > 0 ? change : 0;
    final double currentLoss = change < 0 ? -change : 0;

    // 获取前一个平均增益和平均损失
    final double prevRS = (100 - prevRSI) / prevRSI;
    final double prevAvgLoss = 1 / (1 + prevRS);
    final double prevAvgGain = prevRS * prevAvgLoss;

    // 使用Wilder's平滑方法计算新的平均增益和平均损失
    final double avgGain = (prevAvgGain * (period - 1) + currentGain) / period;
    final double avgLoss = (prevAvgLoss * (period - 1) + currentLoss) / period;

    if (avgLoss == 0) return 100.0;

    final double rs = avgGain / avgLoss;
    return 100 - (100 / (1 + rs));
  }

  /// 获取前一个RSI值
  static double? _getPreviousRSI(List<IndicatorData> indicatorData, int index, int period) {
    if (index < 0 || indicatorData.length <= index) return null;

    switch (period) {
      case 6:
        return indicatorData[index].rsi6;
      case 12:
        return indicatorData[index].rsi12;
      case 24:
        return indicatorData[index].rsi24;
      default:
        return null;
    }
  }

  /// 计算WR (威廉指标)
  static double? _calculateWR(List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    if (index < period - 1) return null;

    double highest = data[index].high;
    double lowest = data[index].low;

    for (int i = index - period + 1; i <= index; i++) {
      highest = math.max(highest, data[i].high);
      lowest = math.min(lowest, data[i].low);
    }

    if (highest == lowest) return -50.0;

    return (highest - data[index].close) / (highest - lowest) * (-100);
  }

  /// 为特定周期计算EMA (用于MACD计算)
  static double? _calculateEMAForPeriod(
      List<KLineItem> data, List<IndicatorData> indicatorData, int index, int period) {
    if (index < period - 1) return null;

    final double multiplier = 2.0 / (period + 1);

    // 如果是第一个EMA值，使用MA作为初始值
    if (index == period - 1) {
      double sum = 0;
      for (int i = index - period + 1; i <= index; i++) {
        sum += data[i].close;
      }
      return sum / period;
    }

    // 尝试从缓存中获取前一个EMA值
    double? previousEMA;
    if (index > 0 && indicatorData.length > index - 1) {
      switch (period) {
        case 12:
          previousEMA = indicatorData[index - 1].ema12;
          break;
        case 26:
          previousEMA = indicatorData[index - 1].ema26;
          break;
      }
    }

    // 如果没有缓存值，从头开始计算
    if (previousEMA == null) {
      // 计算初始EMA值
      double sum = 0;
      for (int i = 0; i < period; i++) {
        sum += data[i].close;
      }
      double ema = sum / period;

      // 逐步计算到目标索引
      for (int i = period; i <= index; i++) {
        ema = (data[i].close * multiplier) + (ema * (1 - multiplier));
      }
      return ema;
    }

    return (data[index].close * multiplier) + (previousEMA * (1 - multiplier));
  }
}
