import 'dart:math' as math;

import 'package:iginx/domain/market/entities/k_line_item.dart';
import 'package:iginx/ui/trade/widget/k_line/utils/price_formatter.dart';
import 'package:flutter/material.dart';

/// 网格背景绘制器
class GridBackgroundPainter extends CustomPainter {
  final List<KLineItem> data;
  final DateTime currentTime;
  final double scrollOffset;
  final double viewportWidth;
  final double candleWidth;
  final double candleSpacing;
  final int? decimal;
  final Color gridColor;

  GridBackgroundPainter({
    required this.data,
    required this.currentTime,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.candleWidth,
    required this.candleSpacing,
    this.decimal,
    required this.gridColor,
  });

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

    // 绘制网格
    _drawGrid(canvas, size, minPrice, maxPrice, totalPriceRange);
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

  /// 绘制网格背景
  void _drawGrid(Canvas canvas, Size size, double minPrice, double maxPrice, double totalPriceRange) {
    const int verticalSections = 3; // 纵向3个格子（4条横线）
    const int horizontalSections = 4; // 横向4个格子（5条竖线）

    final Paint gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.1)
      ..strokeWidth = 0.5;

    // 计算时间标签的高度，为其预留空间
    final TextPainter timeTextPainter = TextPainter(
      text: TextSpan(
        text: "00:00", // 示例时间文本
        style: TextStyle(color: gridColor.withValues(alpha: 0.7), fontSize: 10, fontWeight: FontWeight.normal),
      ),
      textDirection: TextDirection.ltr,
    );
    timeTextPainter.layout();

    // 为时间标签预留的空间（文本高度 + 上下间距）
    final double timeAreaHeight = timeTextPainter.height + 10; // 5像素上间距 + 5像素下间距

    // 调整网格绘制区域，底部预留时间标签空间
    final double gridHeight = size.height - timeAreaHeight;

    // 绘制横向网格线和价格标签（纵向4个格子需要5条横线）
    for (int i = 0; i <= verticalSections; i++) {
      final double y = (gridHeight / verticalSections) * i;

      // 绘制横线
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);

      // 计算对应的价格
      final double price = maxPrice - (totalPriceRange / verticalSections) * i;

      // 绘制价格标签（在右侧上方）
      final List<TextSpan> priceSpans = PriceFormatter.buildSpecialPriceSpans(
        price,
        TextStyle(color: gridColor.withValues(alpha: 0.7), fontSize: 10, fontWeight: FontWeight.normal),
        TextStyle(color: gridColor.withValues(alpha: 0.7), fontSize: 8, fontWeight: FontWeight.normal),
        decimal: decimal,
      );
      final TextPainter textPainter = TextPainter(
        text: TextSpan(children: priceSpans),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      // 价格标签位置（右侧，线的上方）
      final double textX = size.width - textPainter.width - 8;
      final double textY = math.max(0, y - textPainter.height - 2);

      textPainter.paint(canvas, Offset(textX, textY));
    }

    // 绘制纵向网格线（横向4个格子需要5条竖线）
    for (int i = 0; i <= horizontalSections; i++) {
      final double x = (size.width / horizontalSections) * i;
      // 绘制竖线（只绘制到网格区域）
      canvas.drawLine(Offset(x, 0), Offset(x, gridHeight), gridPaint);
    }

    // 绘制时间标签（只有前4条网格线有时间标签，第5条最右侧线没有）
    if (data.isNotEmpty) {
      // 只为前4条网格线绘制时间标签（i = 0, 1, 2, 3）
      for (int i = 0; i < horizontalSections; i++) {
        // 计算网格线的X位置（与网格线绘制逻辑一致）
        final double gridLineX = (size.width / horizontalSections) * i;

        // 根据网格线位置找到对应的K线索引
        // 将网格线X位置转换为滚动空间中的绝对位置
        final double absoluteX = gridLineX + scrollOffset;

        // 计算对应的K线索引
        final double candleFullWidth = candleWidth + candleSpacing;
        final int candleIndex = math.max(0, ((absoluteX - 20.0 - candleWidth / 2) / candleFullWidth).round());
        final int clampedCandleIndex = math.min(candleIndex, data.length - 1);

        // 获取对应K线的时间
        final DateTime time = DateTime.fromMillisecondsSinceEpoch(data[clampedCandleIndex].timestamp * 1000);
        final String timeText =
            "${time.month.toString().padLeft(2, '0')}/${time.day.toString().padLeft(2, '0')} ${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";

        final TextPainter textPainter = TextPainter(
          text: TextSpan(
            text: timeText,
            style: TextStyle(color: gridColor.withValues(alpha: 0.7), fontSize: 10, fontWeight: FontWeight.normal),
          ),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();

        // 时间标签位置（与网格线对齐，居中对齐）
        final double textX = gridLineX - textPainter.width / 2;

        // 计算时间标签的Y位置，放在预留的时间区域内
        final double bottomGridLineY = gridHeight;
        double textY = bottomGridLineY + 5; // 在最底部网格线下方5像素处

        // 确保文本不超出边界
        final double clampedTextX = math.max(0, math.min(textX, size.width - textPainter.width));

        textPainter.paint(canvas, Offset(clampedTextX, textY));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! GridBackgroundPainter) return true;

    // 检查数据是否发生变化
    if (data.length != oldDelegate.data.length) return true;

    // 检查时间是否变化（用于更新时间标签）
    if (currentTime != oldDelegate.currentTime) return true;

    // 检查滚动位置是否变化（用于更新价格范围）
    if (scrollOffset != oldDelegate.scrollOffset) return true;

    // 检查视口宽度是否变化
    if (viewportWidth != oldDelegate.viewportWidth) return true;

    // 检查网格颜色是否变化
    if (gridColor != oldDelegate.gridColor) return true;

    // 检查小数位数是否变化（用于更新价格标签格式）
    if (decimal != oldDelegate.decimal) return true;

    return false;
  }
}
