import 'package:flutter/material.dart';

import '../models/indicator_data.dart';
import '../types/indicator_type.dart';
import '../types/sub_chart_type.dart';
import 'price_formatter.dart';

/// UI构建辅助类
class UIBuilder {
  UIBuilder._(); // 私有构造函数，禁止实例化

  /// 构建指标数值显示组件
  static Widget buildIndicatorValues(
    List<IndicatorData> indicatorData,
    IndicatorType? currentIndicator, {
    int? decimal,
    Color yellow = Colors.yellow,
    Color purple = Colors.purple,
    Color cyan = Colors.cyan,
    Color red = Colors.red,
    Color green = Colors.green,
  }) {
    if (indicatorData.isEmpty || currentIndicator == null) {
      return const SizedBox.shrink();
    }

    // 获取最新的指标数据
    final IndicatorData latestIndicator = indicatorData.last;

    List<Widget> valueWidgets = [];

    switch (currentIndicator) {
      case IndicatorType.ma:
        if (latestIndicator.ma5 != null) {
          valueWidgets.add(_buildIndicatorValueItem('MA5', latestIndicator.ma5!, yellow, decimal: decimal));
        }
        if (latestIndicator.ma10 != null) {
          valueWidgets.add(_buildIndicatorValueItem('MA10', latestIndicator.ma10!, purple, decimal: decimal));
        }
        if (latestIndicator.ma20 != null) {
          valueWidgets.add(_buildIndicatorValueItem('MA20', latestIndicator.ma20!, cyan, decimal: decimal));
        }
        break;

      case IndicatorType.ema:
        if (latestIndicator.ema5 != null) {
          valueWidgets.add(_buildIndicatorValueItem('EMA5', latestIndicator.ema5!, yellow, decimal: decimal));
        }
        if (latestIndicator.ema10 != null) {
          valueWidgets.add(_buildIndicatorValueItem('EMA10', latestIndicator.ema10!, purple, decimal: decimal));
        }
        if (latestIndicator.ema20 != null) {
          valueWidgets.add(_buildIndicatorValueItem('EMA20', latestIndicator.ema20!, cyan, decimal: decimal));
        }
        break;

      case IndicatorType.boll:
        if (latestIndicator.bollMiddle != null) {
          valueWidgets.add(_buildIndicatorValueItem('BOLL', latestIndicator.bollMiddle!, yellow, decimal: decimal));
        }
        if (latestIndicator.bollUpper != null) {
          valueWidgets.add(_buildIndicatorValueItem('UP', latestIndicator.bollUpper!, red, decimal: decimal));
        }
        if (latestIndicator.bollLower != null) {
          valueWidgets.add(_buildIndicatorValueItem('LB', latestIndicator.bollLower!, green, decimal: decimal));
        }
        break;
    }

    if (valueWidgets.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(mainAxisSize: MainAxisSize.min, children: valueWidgets);
  }

  /// 构建副图指标数值显示组件
  static Widget buildSubChartValues(
    List<IndicatorData> indicatorData,
    SubChartType? currentSubChart, {
    int? decimal,
    Color white = Colors.white,
    Color yellow = Colors.yellow,
    Color red = Colors.red,
    Color purple = Colors.purple,
  }) {
    if (indicatorData.isEmpty || currentSubChart == null) {
      return const SizedBox.shrink();
    }

    // 获取最新的指标数据
    final IndicatorData latestIndicator = indicatorData.last;

    List<Widget> valueWidgets = [];

    switch (currentSubChart) {
      case SubChartType.macd:
        if (latestIndicator.macd != null) {
          valueWidgets.add(_buildIndicatorValueItem('MACD', latestIndicator.macd!, white, decimal: decimal));
        }
        if (latestIndicator.macdSignal != null) {
          valueWidgets.add(_buildIndicatorValueItem('SIGNAL', latestIndicator.macdSignal!, yellow, decimal: decimal));
        }
        if (latestIndicator.macdHistogram != null) {
          valueWidgets.add(_buildIndicatorValueItem('HIST', latestIndicator.macdHistogram!, red, decimal: decimal));
        }
        break;

      case SubChartType.kdj:
        if (latestIndicator.kdjK != null) {
          valueWidgets.add(_buildIndicatorValueItem('K', latestIndicator.kdjK!, white, decimal: decimal));
        }
        if (latestIndicator.kdjD != null) {
          valueWidgets.add(_buildIndicatorValueItem('D', latestIndicator.kdjD!, yellow, decimal: decimal));
        }
        if (latestIndicator.kdjJ != null) {
          valueWidgets.add(_buildIndicatorValueItem('J', latestIndicator.kdjJ!, purple, decimal: decimal));
        }
        break;

      case SubChartType.rsi:
        if (latestIndicator.rsi6 != null) {
          valueWidgets.add(_buildIndicatorValueItem('RSI6', latestIndicator.rsi6!, white, decimal: decimal));
        }
        if (latestIndicator.rsi12 != null) {
          valueWidgets.add(_buildIndicatorValueItem('RSI12', latestIndicator.rsi12!, yellow, decimal: decimal));
        }
        if (latestIndicator.rsi24 != null) {
          valueWidgets.add(_buildIndicatorValueItem('RSI24', latestIndicator.rsi24!, purple, decimal: decimal));
        }
        break;

      case SubChartType.wr:
        if (latestIndicator.wr != null) {
          valueWidgets.add(_buildIndicatorValueItem('WR', latestIndicator.wr!, white, decimal: decimal));
        }
        break;
    }

    if (valueWidgets.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(mainAxisSize: MainAxisSize.min, children: valueWidgets);
  }

  /// 构建单个指标数值项
  static Widget _buildIndicatorValueItem(String label, double value, Color color, {int? decimal}) {
    List<TextSpan> valueSpans;
    try {
      valueSpans = PriceFormatter.buildSpecialPriceSpans(
        value,
        TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.normal),
        TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.normal),
        decimal: decimal,
      );
    } catch (e) {
      // 如果特殊格式化失败，使用备用格式化
      valueSpans = [
        TextSpan(
          text: value.toStringAsFixed(2),
          style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.normal),
        ),
      ];
    }

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: '$label: ', style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.normal)),
            ...valueSpans,
          ],
        ),
      ),
    );
  }
}
