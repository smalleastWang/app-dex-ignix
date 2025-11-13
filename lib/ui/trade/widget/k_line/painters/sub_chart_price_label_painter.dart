import 'dart:math' as math;

import 'package:iginx/domain/market/entities/k_line_item.dart';
import 'package:iginx/ui/trade/widget/k_line/models/indicator_data.dart';
import 'package:iginx/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:iginx/ui/trade/widget/k_line/utils/price_formatter.dart';
import 'package:flutter/material.dart';

/// 副图固定价格标签绘制器
class SubChartPriceLabelPainter extends CustomPainter {
  final List<KLineItem> data;
  final List<IndicatorData> indicatorData;
  final SubChartType currentSubChart;
  final double scrollOffset;
  final double viewportWidth;
  final double candleWidth;
  final double candleSpacing;
  final int? decimal;
  final Color labelColor;

  SubChartPriceLabelPainter({
    required this.data,
    required this.indicatorData,
    required this.currentSubChart,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.candleWidth,
    required this.candleSpacing,
    this.decimal,
    required this.labelColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty || indicatorData.isEmpty) return;

    // 计算对应的指标数据索引范围（与主图保持一致）
    final double candleFullWidth = candleWidth + candleSpacing;
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    double maxValue = double.negativeInfinity;
    double minValue = double.infinity;

    // 根据不同指标类型计算最高值和最低值（基于可见范围对应的指标数据）
    switch (currentSubChart) {
      case SubChartType.macd:
        for (int i = expandedStartIndex; i <= expandedEndIndex && i < indicatorData.length; i++) {
          final indicator = indicatorData[i];
          if (indicator.macd != null) {
            maxValue = math.max(maxValue, indicator.macd!);
            minValue = math.min(minValue, indicator.macd!);
          }
          if (indicator.macdSignal != null) {
            maxValue = math.max(maxValue, indicator.macdSignal!);
            minValue = math.min(minValue, indicator.macdSignal!);
          }
          if (indicator.macdHistogram != null) {
            maxValue = math.max(maxValue, indicator.macdHistogram!);
            minValue = math.min(minValue, indicator.macdHistogram!);
          }
        }
        break;

      case SubChartType.kdj:
        for (int i = expandedStartIndex; i <= expandedEndIndex && i < indicatorData.length; i++) {
          final indicator = indicatorData[i];
          if (indicator.kdjK != null) {
            maxValue = math.max(maxValue, indicator.kdjK!);
            minValue = math.min(minValue, indicator.kdjK!);
          }
          if (indicator.kdjD != null) {
            maxValue = math.max(maxValue, indicator.kdjD!);
            minValue = math.min(minValue, indicator.kdjD!);
          }
          if (indicator.kdjJ != null) {
            maxValue = math.max(maxValue, indicator.kdjJ!);
            minValue = math.min(minValue, indicator.kdjJ!);
          }
        }
        break;

      case SubChartType.rsi:
        for (int i = expandedStartIndex; i <= expandedEndIndex && i < indicatorData.length; i++) {
          final indicator = indicatorData[i];
          if (indicator.rsi6 != null) {
            maxValue = math.max(maxValue, indicator.rsi6!);
            minValue = math.min(minValue, indicator.rsi6!);
          }
          if (indicator.rsi12 != null) {
            maxValue = math.max(maxValue, indicator.rsi12!);
            minValue = math.min(minValue, indicator.rsi12!);
          }
          if (indicator.rsi24 != null) {
            maxValue = math.max(maxValue, indicator.rsi24!);
            minValue = math.min(minValue, indicator.rsi24!);
          }
        }
        break;

      case SubChartType.wr:
        for (int i = expandedStartIndex; i <= expandedEndIndex && i < indicatorData.length; i++) {
          final indicator = indicatorData[i];
          if (indicator.wr != null) {
            maxValue = math.max(maxValue, indicator.wr!);
            minValue = math.min(minValue, indicator.wr!);
          }
        }
        break;
    }

    // 如果没有有效数据，返回
    if (maxValue == double.negativeInfinity || minValue == double.infinity) return;

    // 添加一些边距
    final double range = maxValue - minValue;
    if (range > 0) {
      final double margin = range * 0.1;
      maxValue += margin;
      minValue -= margin;
    }

    // 绘制最高值标签（固定在屏幕右侧顶部）
    _drawFixedValueLabel(canvas, size, maxValue, true);

    // 绘制最低值标签（固定在屏幕右侧底部）
    _drawFixedValueLabel(canvas, size, minValue, false);
  }

  /// 绘制固定位置的数值标签
  void _drawFixedValueLabel(Canvas canvas, Size size, double value, bool isMax) {
    // 使用特殊价格格式化
    final List<TextSpan> valueSpans = PriceFormatter.buildSpecialPriceSpans(
      value,
      TextStyle(color: labelColor.withValues(alpha: 0.7), fontSize: 10, fontWeight: FontWeight.normal),
      TextStyle(color: labelColor.withValues(alpha: 0.7), fontSize: 8, fontWeight: FontWeight.normal),
      decimal: decimal,
    );

    final TextPainter textPainter = TextPainter(
      text: TextSpan(children: valueSpans),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    // 固定在屏幕右侧的位置（不随滚动移动）
    final double textX = size.width - textPainter.width - 8;
    final double textY = isMax ? 2 : size.height - textPainter.height - 2;

    textPainter.paint(canvas, Offset(textX, textY));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! SubChartPriceLabelPainter) return true;
    return data.length != oldDelegate.data.length ||
        indicatorData.length != oldDelegate.indicatorData.length ||
        currentSubChart != oldDelegate.currentSubChart ||
        scrollOffset != oldDelegate.scrollOffset ||
        viewportWidth != oldDelegate.viewportWidth ||
        decimal != oldDelegate.decimal;
  }
}
