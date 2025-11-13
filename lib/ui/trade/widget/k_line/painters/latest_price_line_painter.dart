import 'dart:math' as math;

import 'package:iginx/domain/market/entities/k_line_item.dart';
import 'package:iginx/ui/trade/widget/k_line/types/granularity_type.dart';
import 'package:iginx/ui/trade/widget/k_line/utils/price_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 最新价格指示线绘制器
class LatestPriceLinePainter extends CustomPainter {
  final List<KLineItem> data;
  final DateTime currentTime;
  final double scrollOffset;
  final double viewportWidth;
  final double candleWidth;
  final double candleSpacing;
  final double padding;
  final String? currentGranularity; // 新增：当前时间粒度
  final int? decimal;
  final Color priceUpColor;
  final Color priceDownColor;

  LatestPriceLinePainter({
    required this.data,
    required this.currentTime,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.candleWidth,
    required this.candleSpacing,
    required this.padding,
    this.currentGranularity, // 新增：时间粒度参数
    this.decimal,
    required this.priceUpColor,
    required this.priceDownColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final KLineItem latestData = data.last;
    final double latestPrice = latestData.close;

    // 判断最新价格的涨跌
    final bool isRising = data.length > 1 ? latestData.close >= data[data.length - 2].close : true;
    final Color priceLineColor = isRising ? priceUpColor : priceDownColor;

    // 检查最新K线是否在屏幕可见范围内
    final double candleFullWidth = candleWidth + candleSpacing;
    // 注意：K线的实际X位置需要加上左边距，因为K线图有左边距
    final double latestCandleX = (data.length - 1) * candleFullWidth + padding;
    // 最新K线的左边界和右边界（绝对坐标）
    final double latestCandleLeft = latestCandleX - candleWidth / 2;
    final double latestCandleRight = latestCandleX + candleWidth / 2;
    // 屏幕可见范围（绝对坐标）
    // 注意：这里应该使用实际的绘制区域宽度，而不是viewportWidth
    final double screenLeft = scrollOffset;
    final double screenRight = scrollOffset + size.width; // 使用实际绘制区域宽度
    // 判断K线是否与屏幕可见范围有重叠
    final bool isLatestCandleVisible = latestCandleRight >= screenLeft && latestCandleLeft <= screenRight;

    // 计算最新K线在屏幕上的相对位置（考虑滚动偏移）
    final double latestCandleScreenRight = latestCandleRight - scrollOffset;

    // 获取当前屏幕显示的K线数据，用于计算价格范围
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
      // 如果价格范围无效，设置一个默认范围
      final double defaultRange = math.max(latestPrice * 0.1, 10.0);
      minPrice = latestPrice - defaultRange;
      maxPrice = latestPrice + defaultRange;
    }

    double priceY;

    // 添加上下绘制边距，与K线绘制器保持一致
    final double topMargin = size.height * 0.05; // 上边距5%
    final double bottomMargin = size.height * 0.05; // 下边距5%
    final double drawableHeight = size.height - topMargin - bottomMargin;

    // 检查绘制高度是否有效
    if (drawableHeight <= 0 || !drawableHeight.isFinite) {
      return; // 如果绘制高度无效，直接返回不绘制
    }

    // 计算价格线的Y位置，确保在屏幕范围内，与K线绘制器使用相同的计算方式
    if (latestPrice > maxPrice) {
      // 最新价格高于可见范围最高价，显示在屏幕顶部
      priceY = topMargin;
    } else if (latestPrice < minPrice) {
      // 最新价格低于可见范围最低价，显示在屏幕底部
      priceY = topMargin + drawableHeight;
    } else {
      // 最新价格在可见范围内，按比例计算位置（与K线绘制器完全一致）
      final double calculatedY = topMargin + (maxPrice - latestPrice) / (maxPrice - minPrice) * drawableHeight;
      priceY = calculatedY.isFinite ? calculatedY : topMargin + drawableHeight / 2;
    }

    // 检查是否应该显示时间：当前时间粒度不是oneSecond时才显示
    final bool shouldShowTime = currentGranularity != GranularityType.oneSecond.value;

    // 计算倒计时（只在需要显示时间时计算）
    String countdownText = "";
    if (shouldShowTime) {
      final int granularitySeconds = _parseGranularityToSeconds(latestData.granularity);
      final int currentTimestamp = currentTime.millisecondsSinceEpoch ~/ 1000;
      final int currentPeriodStart = (currentTimestamp ~/ granularitySeconds) * granularitySeconds;
      final int nextPeriodStart = currentPeriodStart + granularitySeconds;
      final int remainingSeconds = nextPeriodStart - currentTimestamp;
      countdownText = _formatCountdown(remainingSeconds);
    }

    // 绘制价格文本
    final List<TextSpan> priceSpans = PriceFormatter.buildSpecialPriceSpans(
      latestPrice,
      TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.normal),
      TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.normal),
      decimal: decimal,
    );
    final TextPainter priceTextPainter = TextPainter(
      text: TextSpan(children: priceSpans),
      textDirection: TextDirection.ltr,
    );
    priceTextPainter.layout();

    // 绘制倒计时文本（只在需要显示时间时创建）
    TextPainter? countdownTextPainter;
    if (shouldShowTime) {
      countdownTextPainter = TextPainter(
        text: TextSpan(
          text: countdownText,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 10, fontWeight: FontWeight.normal),
        ),
        textDirection: TextDirection.ltr,
      );
      countdownTextPainter.layout();
    }

    // 价格标签位置
    final double labelPadding = 4.w;
    final double textSpacing = 2.w; // 价格和倒计时之间的间距
    final double labelWidth = priceTextPainter.width + labelPadding * 2;

    // 智能计算标签X位置
    double finalLabelX;
    bool showCountdown = false; // 标记是否显示倒计时

    if (isLatestCandleVisible) {
      // 最新K线可见时，尝试将标签放在最新实体的右侧
      final double marginFromCandle = 10.w; // 与最新实体的边距
      // 使用屏幕相对坐标计算期望位置
      final double preferredLabelX = latestCandleScreenRight + marginFromCandle;

      // 检查右侧是否有足够空间放置完整的标签
      // 使用size.width作为实际可用宽度，减去一些右边距
      final double availableWidth = size.width - 8.w; // 8像素右边距
      final bool hasEnoughSpace = preferredLabelX + labelWidth <= availableWidth;

      if (hasEnoughSpace) {
        // 有足够空间，放在最新实体右侧，根据时间粒度决定是否显示倒计时
        finalLabelX = preferredLabelX;
        showCountdown = shouldShowTime;
      } else {
        // 空间不够，放在屏幕右侧固定位置，只显示价格
        finalLabelX = size.width - labelWidth - 8.w;
        showCountdown = false;
      }
    } else {
      // 最新K线不可见时，显示在背景网格第二根纵向线的中间，只显示价格
      // 背景网格有5条纵向线（4个格子），第二根线在1/4位置
      final double gridSecondLineX = size.width / 4;
      finalLabelX = gridSecondLineX - labelWidth / 2; // 左右居中
      showCountdown = false;
    }

    // 根据是否显示倒计时来计算标签高度
    final double labelHeight = (showCountdown && countdownTextPainter != null)
        ? priceTextPainter.height + countdownTextPainter.height + textSpacing + labelPadding * 2
        : priceTextPainter.height + labelPadding * 2;

    // 计算标签Y位置，确保不会被屏幕边缘裁剪
    double labelY = priceY - labelHeight / 2;

    // 防止标签超出屏幕顶部
    if (labelY < 0) {
      labelY = 0;
    }

    // 防止标签超出屏幕底部
    if (labelY + labelHeight > size.height) {
      labelY = size.height - labelHeight;
    }

    // 绘制水平价格线
    final Paint priceLinePaint = Paint()
      ..color = priceLineColor
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // 绘制虚线效果，完整穿过屏幕，不避开文本矩形
    // 虚线应该与最新价格的实际价格位置对齐，而不是文字边框
    const double dashWidth = 5.0;
    const double dashSpace = 3.0;

    // 绘制完整的虚线，从屏幕左边到右边
    double currentX = 0.0;
    while (currentX < size.width) {
      final double endX = math.min(currentX + dashWidth, size.width);
      if (endX > currentX) {
        canvas.drawLine(Offset(currentX, priceY), Offset(endX, priceY), priceLinePaint);
      }
      currentX += dashWidth + dashSpace;
    }

    // 绘制价格标签背景和边框
    final Paint labelBackgroundPaint = Paint()
      ..color = const Color(0xFF1A1A1A) // 与图表背景色一致
      ..style = PaintingStyle.fill;

    final Paint labelBorderPaint = Paint()
      ..color = priceLineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final RRect labelRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(finalLabelX, labelY, labelWidth, labelHeight),
      const Radius.circular(4.0),
    );

    // 先绘制背景，再绘制边框
    canvas.drawRRect(labelRect, labelBackgroundPaint);
    canvas.drawRRect(labelRect, labelBorderPaint);

    // 绘制价格文本（右对齐）
    priceTextPainter.paint(
      canvas,
      Offset(finalLabelX + labelWidth - priceTextPainter.width - labelPadding, labelY + labelPadding),
    );

    // 绘制倒计时文本（只在显示倒计时时绘制）
    if (showCountdown && countdownTextPainter != null) {
      countdownTextPainter.paint(
        canvas,
        Offset(
          finalLabelX + labelWidth - countdownTextPainter.width - labelPadding,
          labelY + labelPadding + priceTextPainter.height + textSpacing,
        ),
      );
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

  int _parseGranularityToSeconds(String granularity) {
    // 直接根据 GranularityType 的值进行映射，确保所有粒度都能正确处理
    switch (granularity.toLowerCase()) {
      case '1s':
        return 1;
      case '1m':
        return 60;
      case '5m':
        return 5 * 60;
      case '15m':
        return 15 * 60;
      case '30m':
        return 30 * 60;
      case '1h':
        return 3600;
      case '2h':
        return 2 * 3600;
      case '4h':
        return 4 * 3600;
      case '6h':
        return 6 * 3600;
      case '12h':
        return 12 * 3600;
      case '1d':
        return 86400;
      case '1w':
        return 7 * 86400;
      default:
        // 如果没有匹配的预定义值，尝试使用正则表达式解析
        final RegExp regExp = RegExp(r'(\d+)([smhdw])');
        final match = regExp.firstMatch(granularity.toLowerCase());

        if (match != null) {
          final int value = int.parse(match.group(1)!);
          final String unit = match.group(2)!;

          switch (unit) {
            case 's':
              return value;
            case 'm':
              return value * 60;
            case 'h':
              return value * 3600;
            case 'd':
              return value * 86400;
            case 'w':
              return value * 7 * 86400;
            default:
              return 60; // 默认1分钟
          }
        }
        return 60; // 默认1分钟
    }
  }

  String _formatCountdown(int seconds) {
    if (seconds <= 0) return "00:00";

    // 超过7天时，格式为 Xw Xd（周和天）
    if (seconds >= 604800) {
      // 7 * 24 * 60 * 60 = 604800
      final int weeks = seconds ~/ 604800;
      final int days = (seconds % 604800) ~/ 86400;
      if (days > 0) {
        return "${weeks}w ${days}d";
      } else {
        return "${weeks}w";
      }
    }

    // 超过24小时时，格式为 Xd Xh（天和小时）
    if (seconds >= 86400) {
      // 24 * 60 * 60 = 86400
      final int days = seconds ~/ 86400;
      final int hours = (seconds % 86400) ~/ 3600;
      if (hours > 0) {
        return "${days}d ${hours.toString().padLeft(2, '0')}h";
      } else {
        return "${days}d";
      }
    }

    // 超过60分钟时，格式为 hh:mm:ss
    if (seconds >= 3600) {
      // 60 * 60 = 3600
      final int hours = seconds ~/ 3600;
      final int minutes = (seconds % 3600) ~/ 60;
      final int remainingSeconds = seconds % 60;
      return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
    }

    // 超过1分钟时，格式为 mm:ss
    final int minutes = seconds ~/ 60;
    final int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! LatestPriceLinePainter) return true;

    // 检查数据是否发生变化
    if (data.length != oldDelegate.data.length) return true;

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
    if (currentTime != oldDelegate.currentTime) return true;

    // 检查滚动位置是否变化（用于更新价格范围）
    if (scrollOffset != oldDelegate.scrollOffset) return true;

    // 检查视口宽度是否变化
    if (viewportWidth != oldDelegate.viewportWidth) return true;

    // 检查时间粒度是否变化
    if (currentGranularity != oldDelegate.currentGranularity) return true;

    // 检查小数位数是否变化（用于更新价格标签格式）
    if (decimal != oldDelegate.decimal) return true;

    return false;
  }
}
