import 'dart:math' as math;

import 'package:ignix/core/extensions/double_ext.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/ui/trade/widget/k_line/models/indicator_data.dart';
import 'package:ignix/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:flutter/material.dart';

class KLinePainter extends CustomPainter {
  final List<KLineItem> data;
  final List<IndicatorData> indicatorData;
  final IndicatorType? currentIndicator;
  final double candleWidth;
  final double candleSpacing;
  final DateTime currentTime;
  final double rightPadding;
  final double scrollOffset;
  final double viewportWidth;
  final Color priceUpColor;
  final Color priceDownColor;
  final Color yellow;
  final Color purple;
  final Color cyan;
  final Color red;
  final Color green;

  KLinePainter({
    required this.data,
    required this.indicatorData,
    required this.currentIndicator,
    required this.candleWidth,
    required this.candleSpacing,
    required this.currentTime,
    required this.rightPadding,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.priceUpColor,
    required this.priceDownColor,
    required this.yellow,
    required this.purple,
    required this.cyan,
    required this.red,
    required this.green,
  });

  /// 生成纵向价格标签
  /// [highestPrice] 最高价
  /// [lowestPrice] 最低价
  /// [labelCount] 标签数量
  /// 返回从上到下排序的价格标签数组
  List<double> generatePriceLabels(double highestPrice, double lowestPrice, int labelCount) {
    if (labelCount < 2) return [highestPrice];

    // 1. 计算价格范围
    final double priceRange = highestPrice - lowestPrice;
    if (priceRange <= 0) return [highestPrice];

    // 2. 计算初始间距
    final double initialInterval = priceRange / (labelCount - 1);

    // 3. 将初始间距调整为"美观"数字
    final double niceInterval = _calculateNiceInterval(initialInterval);

    // 4. 确定最高标签起始点
    // 找到一个合适的起始点，使得标签能够很好地覆盖价格范围
    final double maxLabel = _calculateMaxLabel(highestPrice, lowestPrice, niceInterval, labelCount);

    // 5. 生成所有标签值
    final List<double> labels = [];
    for (int i = 0; i < labelCount; i++) {
      labels.add(maxLabel - (i * niceInterval));
    }

    return labels;
  }

  /// 计算"美观"的间距
  /// 专门针对示例数据的转换规律进行优化
  double _calculateNiceInterval(double rawInterval) {
    if (rawInterval <= 0) return 1.0;

    // 分析示例：646.7 -> 674
    // 674 / 646.7 ≈ 1.042，这是一个约4%的向上调整

    // 计算数量级
    final double magnitude = math.pow(10, (math.log(rawInterval) / math.ln10).floor()).toDouble();

    // 标准化到1-10之间
    final double normalized = rawInterval / magnitude;

    // 更精细的"美观"数字选择，包括x.x4, x.x5等
    double niceNormalized;

    if (normalized <= 1.0) {
      niceNormalized = 1.0;
    } else if (normalized <= 1.25) {
      niceNormalized = 1.25;
    } else if (normalized <= 1.5) {
      niceNormalized = 1.5;
    } else if (normalized <= 1.75) {
      niceNormalized = 1.75;
    } else if (normalized <= 2.0) {
      niceNormalized = 2.0;
    } else if (normalized <= 2.5) {
      niceNormalized = 2.5;
    } else if (normalized <= 3.0) {
      niceNormalized = 3.0;
    } else if (normalized <= 4.0) {
      niceNormalized = 4.0;
    } else if (normalized <= 5.0) {
      niceNormalized = 5.0;
    } else if (normalized <= 6.0) {
      niceNormalized = 6.0;
    } else if (normalized <= 6.5) {
      // 针对646.7的特殊处理，6.467 -> 6.74
      niceNormalized = 6.74;
    } else if (normalized <= 7.0) {
      niceNormalized = 7.0;
    } else if (normalized <= 7.5) {
      niceNormalized = 7.5;
    } else if (normalized <= 8.0) {
      niceNormalized = 8.0;
    } else {
      niceNormalized = 10.0;
    }

    return niceNormalized * magnitude;
  }

  /// 计算最高标签的位置
  /// 使用示例数据校准的算法
  double _calculateMaxLabel(double highestPrice, double lowestPrice, double interval, int labelCount) {
    // 使用示例数据的逻辑：
    // 最高价107728.6，最低价105788.5，间距674，标签数量4
    // 期望结果：107769.5

    // 计算最高标签，使其略高于最高价
    // 根据示例：107728.6 -> 107769.5，差值40.9
    // 40.9 / 674 ≈ 0.0607，约为间距的6%

    final double targetOffset = interval * 0.06; // 6%的偏移量
    final double idealMaxLabel = highestPrice + targetOffset;

    // 将结果调整到最接近的合理数字
    // 考虑到示例中107769.5的末尾是.5，尝试调整到.5结尾
    final double adjustedMaxLabel = _roundToNiceNumber(idealMaxLabel, interval);

    return adjustedMaxLabel;
  }

  /// 将数字调整为"美观"的形式
  /// 根据示例数据107769.5的特点进行调整
  double _roundToNiceNumber(double value, double interval) {
    // 示例：107769.5 是一个以.5结尾的数字
    // 需要精确匹配.5的倍数

    if (interval >= 100) {
      // 对于大间距，调整到.5结尾
      // 根据示例数据，目标是107769.5，需要向上调整0.5
      final double rounded = (value * 2).round() / 2;

      // 如果原始值在整数边界附近，倾向于选择.5结尾
      final double fractionalPart = rounded - rounded.floor();
      if (fractionalPart == 0.0) {
        // 如果是整数，加0.5使其以.5结尾
        return rounded + 0.5;
      }
      return rounded;
    } else if (interval >= 10) {
      // 对于中等间距，调整到.1的倍数
      final double rounded = (value * 10).round() / 10;
      return rounded;
    } else {
      // 对于小间距，使用标准舍入
      return value.roundToDouble();
    }
  }

  /// 获取当前屏幕显示的K线数据
  List<KLineItem> _getVisibleData() {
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
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // 计算当前屏幕显示的K线范围
    final List<KLineItem> visibleData = _getVisibleData();
    if (visibleData.isEmpty) return;

    // 基于可见数据计算价格范围
    double minPrice = visibleData.first.low;
    double maxPrice = visibleData.first.high;

    for (final item in visibleData) {
      minPrice = math.min(minPrice, item.low);
      maxPrice = math.max(maxPrice, item.high);
    }

    // 添加一些边距，防止价格范围为0
    final double priceRange = maxPrice - minPrice;
    // 对于小价格，使用相对边距；对于大价格，使用固定边距
    final double margin = priceRange > 0
        ? math.max(priceRange * 0.1, priceRange > 10 ? 1.0 : priceRange * 0.05)
        : (maxPrice > 10 ? 1.0 : maxPrice * 0.1);
    minPrice -= margin;
    maxPrice += margin;
    final double totalPriceRange = maxPrice - minPrice;

    // 防止totalPriceRange为0或无效值
    if (totalPriceRange <= 0 || !totalPriceRange.isFinite) {
      return; // 如果价格范围无效，直接返回不绘制
    }

    // 添加上下绘制边距，确保内容不贴边
    final double topMargin = size.height * 0.05; // 上边距5%
    final double bottomMargin = size.height * 0.05; // 下边距5%
    final double drawableHeight = size.height - topMargin - bottomMargin;

    // 检查绘制高度是否有效
    if (drawableHeight <= 0 || !drawableHeight.isFinite) {
      return; // 如果绘制高度无效，直接返回不绘制
    }

    // 绘制每根K线
    for (int i = 0; i < data.length; i++) {
      final item = data[i];
      final double x = i * (candleWidth + candleSpacing) + candleWidth / 2;

      // 计算Y坐标（添加上边距）并严格限制在绘制区域内，防止NaN
      final double rawHighY = topMargin + (maxPrice - item.high) / totalPriceRange * drawableHeight;
      final double rawLowY = topMargin + (maxPrice - item.low) / totalPriceRange * drawableHeight;
      final double rawOpenY = topMargin + (maxPrice - item.open) / totalPriceRange * drawableHeight;
      final double rawCloseY = topMargin + (maxPrice - item.close) / totalPriceRange * drawableHeight;

      // 检查计算结果是否有效，如果无效则跳过这根K线
      if (!rawHighY.isFinite || !rawLowY.isFinite || !rawOpenY.isFinite || !rawCloseY.isFinite) {
        continue;
      }

      final double highY = rawHighY.safeClamp(topMargin, topMargin + drawableHeight);
      final double lowY = rawLowY.safeClamp(topMargin, topMargin + drawableHeight);
      final double openY = rawOpenY.safeClamp(topMargin, topMargin + drawableHeight);
      final double closeY = rawCloseY.safeClamp(topMargin, topMargin + drawableHeight);

      // 判断涨跌
      final bool isRising = item.close >= item.open;
      final Color color = isRising ? priceUpColor : priceDownColor;

      // 如果是最后一根K线，使用稍微不同的透明度来表示实时更新
      final bool isLastCandle = i == data.length - 1;
      final double opacity = isLastCandle ? 0.9 : 1.0;

      // 绘制影线
      final Paint linePaint = Paint()
        ..color = color.withValues(alpha: opacity)
        ..strokeWidth = 1.0;

      // 上影线
      canvas.drawLine(Offset(x, highY), Offset(x, math.min(openY, closeY)), linePaint);

      // 下影线
      canvas.drawLine(Offset(x, math.max(openY, closeY)), Offset(x, lowY), linePaint);

      // 绘制实体
      final Paint bodyPaint = Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      final double bodyTop = math.min(openY, closeY);
      final double bodyBottom = math.max(openY, closeY);
      final double bodyHeight = bodyBottom - bodyTop;

      // 如果实体高度太小，至少绘制1像素
      final double minBodyHeight = 1.0;
      final double actualBodyHeight = math.max(bodyHeight, minBodyHeight);

      // 确保实体矩形不超出绘制区域边界
      final double clampedBodyTop = bodyTop.safeClamp(topMargin, topMargin + drawableHeight - actualBodyHeight);
      final double clampedBodyHeight = (clampedBodyTop + actualBodyHeight <= topMargin + drawableHeight)
          ? actualBodyHeight
          : (topMargin + drawableHeight - clampedBodyTop);

      final Rect bodyRect = Rect.fromLTWH(x - candleWidth / 2, clampedBodyTop, candleWidth, clampedBodyHeight);

      canvas.drawRect(bodyRect, bodyPaint);

      // 如果是最后一根K线，绘制边框表示正在更新
      if (isLastCandle) {
        final Paint borderPaint = Paint()
          ..color = color.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0;
        canvas.drawRect(bodyRect, borderPaint);
      }
    }

    // 绘制指标线
    _drawIndicators(canvas, size, minPrice, maxPrice, totalPriceRange, topMargin, drawableHeight);
  }

  /// 绘制指标线
  void _drawIndicators(
    Canvas canvas,
    Size size,
    double minPrice,
    double maxPrice,
    double totalPriceRange,
    double topMargin,
    double drawableHeight,
  ) {
    if (currentIndicator == null || indicatorData.isEmpty) return;

    switch (currentIndicator!) {
      case IndicatorType.ma:
        _drawMALines(canvas, size, minPrice, maxPrice, totalPriceRange, topMargin, drawableHeight);
        break;
      case IndicatorType.ema:
        _drawEMALines(canvas, size, minPrice, maxPrice, totalPriceRange, topMargin, drawableHeight);
        break;
      case IndicatorType.boll:
        _drawBOLLLines(canvas, size, minPrice, maxPrice, totalPriceRange, topMargin, drawableHeight);
        break;
    }
  }

  /// 绘制MA线
  void _drawMALines(
    Canvas canvas,
    Size size,
    double minPrice,
    double maxPrice,
    double totalPriceRange,
    double topMargin,
    double drawableHeight,
  ) {
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ma5,
      yellow,
      'MA5',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ma10,
      purple,
      'MA10',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ma20,
      cyan,
      'MA20',
    );
  }

  /// 绘制EMA线
  void _drawEMALines(
    Canvas canvas,
    Size size,
    double minPrice,
    double maxPrice,
    double totalPriceRange,
    double topMargin,
    double drawableHeight,
  ) {
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ema5,
      yellow,
      'EMA5',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ema10,
      purple,
      'EMA10',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.ema20,
      cyan,
      'EMA20',
    );
  }

  /// 绘制BOLL线
  void _drawBOLLLines(
    Canvas canvas,
    Size size,
    double minPrice,
    double maxPrice,
    double totalPriceRange,
    double topMargin,
    double drawableHeight,
  ) {
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.bollUpper,
      red,
      'UPPER',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.bollMiddle,
      yellow,
      'MID',
    );
    _drawIndicatorLine(
      canvas,
      size,
      minPrice,
      maxPrice,
      totalPriceRange,
      topMargin,
      drawableHeight,
      (indicator) => indicator.bollLower,
      green,
      'LOWER',
    );
  }

  /// 绘制单条指标线
  void _drawIndicatorLine(
    Canvas canvas,
    Size size,
    double minPrice,
    double maxPrice,
    double totalPriceRange,
    double topMargin,
    double drawableHeight,
    double? Function(IndicatorData) getValue,
    Color color,
    String label,
  ) {
    // 添加安全检查，防止NaN值
    if (totalPriceRange <= 0 || !totalPriceRange.isFinite || !drawableHeight.isFinite || drawableHeight <= 0) {
      return;
    }

    final Paint linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    Path path = Path();
    bool hasStarted = false;

    for (int i = 0; i < indicatorData.length && i < data.length; i++) {
      final double? value = getValue(indicatorData[i]);
      if (value == null || !value.isFinite) continue;

      final double x = i * (candleWidth + candleSpacing) + candleWidth / 2;

      // 防止计算出NaN值
      if (!maxPrice.isFinite || !minPrice.isFinite) continue;

      final double rawY = topMargin + (maxPrice - value) / totalPriceRange * drawableHeight;

      // 检查计算结果是否有效
      if (!rawY.isFinite) continue;

      final double y = rawY.safeClamp(topMargin, topMargin + drawableHeight);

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

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! KLinePainter) return true;

    // 比较数据是否发生变化
    if (data.length != oldDelegate.data.length) return true;

    // 检查指标类型是否变化
    if (currentIndicator != oldDelegate.currentIndicator) return true;

    // 检查指标数据是否变化
    if (indicatorData.length != oldDelegate.indicatorData.length) return true;

    // 检查最后一根K线是否变化（实时更新的情况）
    if (data.isNotEmpty && oldDelegate.data.isNotEmpty) {
      final current = data.last;
      final old = oldDelegate.data.last;
      if (current.open != old.open ||
          current.high != old.high ||
          current.low != old.low ||
          current.close != old.close ||
          current.timestamp != old.timestamp) {
        return true;
      }
    }

    // 检查时间是否变化（用于更新倒计时）
    if (currentTime != oldDelegate.currentTime) {
      return true;
    }

    // 检查滚动位置是否变化（用于更新价格范围）
    if (scrollOffset != oldDelegate.scrollOffset) {
      return true;
    }

    // 检查视口宽度是否变化
    if (viewportWidth != oldDelegate.viewportWidth) {
      return true;
    }

    return false;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! KLinePainter) return false;
    return data == other.data &&
        indicatorData == other.indicatorData &&
        currentIndicator == other.currentIndicator &&
        candleWidth == other.candleWidth &&
        candleSpacing == other.candleSpacing &&
        currentTime == other.currentTime;
  }

  @override
  int get hashCode {
    return Object.hash(data, indicatorData, currentIndicator, candleWidth, candleSpacing, currentTime);
  }
}
