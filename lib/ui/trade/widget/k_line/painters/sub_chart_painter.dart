import 'dart:math' as math;

import 'package:iginx/core/extensions/double_ext.dart';
import 'package:iginx/domain/market/entities/k_line_item.dart';
import 'package:iginx/ui/trade/widget/k_line/models/indicator_data.dart';
import 'package:iginx/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:flutter/material.dart';

/// 副图内容绘制器
class SubChartPainter extends CustomPainter {
  final List<KLineItem> data;
  final List<IndicatorData> indicatorData;
  final SubChartType currentSubChart;
  final double candleWidth;
  final double candleSpacing;
  final double rightPadding;
  final double scrollOffset;
  final double viewportWidth;
  final Color priceUpColor;
  final Color priceDownColor;
  final Color white;
  final Color yellow;
  final Color purple;

  SubChartPainter({
    required this.data,
    required this.indicatorData,
    required this.currentSubChart,
    required this.candleWidth,
    required this.candleSpacing,
    required this.rightPadding,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.priceUpColor,
    required this.priceDownColor,
    required this.white,
    required this.yellow,
    required this.purple,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty || indicatorData.isEmpty) return;

    switch (currentSubChart) {
      case SubChartType.macd:
        _drawMACD(canvas, size);
        break;
      case SubChartType.kdj:
        _drawKDJ(canvas, size);
        break;
      case SubChartType.rsi:
        _drawRSI(canvas, size);
        break;
      case SubChartType.wr:
        _drawWR(canvas, size);
        break;
    }
  }

  /// 绘制MACD
  void _drawMACD(Canvas canvas, Size size) {
    // 获取当前屏幕显示的K线数据范围（与主图保持一致）
    final List<KLineItem> visibleKLineData = _getVisibleKLineData();
    if (visibleKLineData.isEmpty) return;

    // 计算对应的指标数据索引范围
    final double candleFullWidth = candleWidth + candleSpacing;
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    // 计算MACD范围（仅基于可见范围对应的指标数据）
    double maxValue = double.negativeInfinity;
    double minValue = double.infinity;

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

    // 如果没有有效数据，返回
    if (maxValue == double.negativeInfinity || minValue == double.infinity) return;

    // 添加一些边距
    final double priceRange = maxValue - minValue;
    final double margin = priceRange * 0.1;
    maxValue += margin;
    minValue -= margin;
    final double range = maxValue - minValue;
    if (range == 0) return;

    // 添加上下绘制边距，确保内容不贴边
    final double topMargin = size.height * 0.05; // 上边距5%
    final double bottomMargin = size.height * 0.05; // 下边距5%
    final double drawableHeight = size.height - topMargin - bottomMargin;

    // 绘制MACD柱状图（绘制所有数据，但确保在边界范围内）
    final Paint histogramPaint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < indicatorData.length; i++) {
      final histogram = indicatorData[i].macdHistogram;
      if (histogram == null) continue;

      final double x = i * (candleWidth + candleSpacing);
      final double centerY = topMargin + drawableHeight / 2;

      // 计算柱状图高度，但确保不超出绘制范围
      double height = (histogram.abs() / range) * drawableHeight * 0.8;
      // 限制最大高度，确保不超出边界
      final double maxHeight = drawableHeight / 2;
      height = math.min(height, maxHeight);

      histogramPaint.color =
          histogram >= 0 ? priceDownColor.withValues(alpha: 0.7) : priceUpColor.withValues(alpha: 0.7);

      if (histogram >= 0) {
        // 确保正值柱状图不超出上边界
        final double rectTop = math.max(topMargin, centerY - height);
        final double rectHeight = centerY - rectTop;
        final Rect rect = Rect.fromLTWH(x, rectTop, candleWidth, rectHeight);
        canvas.drawRect(rect, histogramPaint);
      } else {
        // 确保负值柱状图不超出下边界
        final double rectBottom = math.min(topMargin + drawableHeight, centerY + height);
        final double rectHeight = rectBottom - centerY;
        final Rect rect = Rect.fromLTWH(x, centerY, candleWidth, rectHeight);
        canvas.drawRect(rect, histogramPaint);
      }
    }

    // 绘制MACD线和信号线（使用简化的绘制方法）
    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.macd, white);
    _drawSubChartLineSimple(
      canvas,
      size,
      minValue,
      maxValue,
      range,
      (indicator) => indicator.macdSignal,
      yellow,
    );
  }

  /// 绘制KDJ
  void _drawKDJ(Canvas canvas, Size size) {
    // 获取当前屏幕显示的K线数据范围（与主图保持一致）
    final List<KLineItem> visibleKLineData = _getVisibleKLineData();
    if (visibleKLineData.isEmpty) return;

    // 计算对应的指标数据索引范围
    final double candleFullWidth = candleWidth + candleSpacing;
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    // 计算KDJ范围（仅基于可见范围对应的指标数据）
    double maxValue = double.negativeInfinity;
    double minValue = double.infinity;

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

    // 如果没有有效数据，返回
    if (maxValue == double.negativeInfinity || minValue == double.infinity) return;

    // 添加一些边距
    final double priceRange = maxValue - minValue;
    final double margin = priceRange * 0.1;
    maxValue += margin;
    minValue -= margin;
    final double range = maxValue - minValue;
    if (range == 0) return;

    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.kdjK, white);
    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.kdjD, yellow);
    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.kdjJ, purple);
  }

  /// 绘制RSI
  void _drawRSI(Canvas canvas, Size size) {
    // 获取当前屏幕显示的K线数据范围（与主图保持一致）
    final List<KLineItem> visibleKLineData = _getVisibleKLineData();
    if (visibleKLineData.isEmpty) return;

    // 计算对应的指标数据索引范围
    final double candleFullWidth = candleWidth + candleSpacing;
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    // 计算RSI范围（仅基于可见范围对应的指标数据）
    double maxValue = double.negativeInfinity;
    double minValue = double.infinity;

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

    // 如果没有有效数据，返回
    if (maxValue == double.negativeInfinity || minValue == double.infinity) return;

    // 添加一些边距
    final double priceRange = maxValue - minValue;
    final double margin = priceRange * 0.1;
    maxValue += margin;
    minValue -= margin;
    final double range = maxValue - minValue;
    if (range == 0) return;

    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.rsi6, white);
    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.rsi12, yellow);
    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.rsi24, purple);
  }

  /// 绘制WR
  void _drawWR(Canvas canvas, Size size) {
    // 获取当前屏幕显示的K线数据范围（与主图保持一致）
    final List<KLineItem> visibleKLineData = _getVisibleKLineData();
    if (visibleKLineData.isEmpty) return;

    // 计算对应的指标数据索引范围
    final double candleFullWidth = candleWidth + candleSpacing;
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    // 计算WR范围（仅基于可见范围对应的指标数据）
    double maxValue = double.negativeInfinity;
    double minValue = double.infinity;

    for (int i = expandedStartIndex; i <= expandedEndIndex && i < indicatorData.length; i++) {
      final indicator = indicatorData[i];
      if (indicator.wr != null) {
        maxValue = math.max(maxValue, indicator.wr!);
        minValue = math.min(minValue, indicator.wr!);
      }
    }

    // 如果没有有效数据，返回
    if (maxValue == double.negativeInfinity || minValue == double.infinity) return;

    // 添加一些边距
    final double priceRange = maxValue - minValue;
    final double margin = priceRange * 0.1;
    maxValue += margin;
    minValue -= margin;
    final double range = maxValue - minValue;
    if (range == 0) return;

    _drawSubChartLineSimple(canvas, size, minValue, maxValue, range, (indicator) => indicator.wr, white);
  }

  /// 绘制副图线条（简化版本，不需要visibleData参数）
  void _drawSubChartLineSimple(
    Canvas canvas,
    Size size,
    double minValue,
    double maxValue,
    double range,
    double? Function(IndicatorData) getValue,
    Color color,
  ) {
    // 添加上下绘制边距，确保内容不贴边
    final double topMargin = size.height * 0.05; // 上边距5%
    final double bottomMargin = size.height * 0.05; // 下边距5%
    final double drawableHeight = size.height - topMargin - bottomMargin;

    final Paint linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    Path path = Path();
    bool hasStarted = false;

    // 直接绘制所有数据，但确保Y坐标在合理范围内
    for (int i = 0; i < indicatorData.length; i++) {
      final double? value = getValue(indicatorData[i]);
      if (value == null) continue;

      final double x = i * (candleWidth + candleSpacing) + candleWidth / 2;
      // 确保Y坐标在绘制范围内，避免超出边界
      double y = topMargin + (maxValue - value) / range * drawableHeight;
      y = y.safeClamp(topMargin, topMargin + drawableHeight);

      if (!hasStarted) {
        path.moveTo(x, y);
        hasStarted = true;
      } else {
        path.lineTo(x, y);
      }
    }

    if (hasStarted) {
      canvas.drawPath(path, linePaint);
    }
  }

  /// 获取当前屏幕显示的K线数据（与主图保持一致）
  List<KLineItem> _getVisibleKLineData() {
    if (data.isEmpty) return [];

    // 计算每根K线的宽度（包括间距）
    final double candleFullWidth = candleWidth + candleSpacing;

    // 计算当前屏幕显示的K线索引范围
    final int startIndex = math.max(0, (scrollOffset / candleFullWidth).floor());
    final int endIndex = math.min(data.length - 1, ((scrollOffset + viewportWidth) / candleFullWidth).ceil());

    // 为了确保缩放平滑，可以稍微扩展可见范围
    final int expandedStartIndex = math.max(0, startIndex - 5);
    final int expandedEndIndex = math.min(data.length - 1, endIndex + 5);

    return data.sublist(expandedStartIndex, expandedEndIndex + 1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! SubChartPainter) return true;
    return data.length != oldDelegate.data.length ||
        indicatorData.length != oldDelegate.indicatorData.length ||
        currentSubChart != oldDelegate.currentSubChart ||
        scrollOffset != oldDelegate.scrollOffset ||
        viewportWidth != oldDelegate.viewportWidth;
  }
}
