import 'package:flutter/material.dart';

/// 覆盖层十字线绘制器
class OverlayCrosshairPainter extends CustomPainter {
  final Offset crosshairPosition;
  final int? selectedCandleIndex;
  final double candleWidth;
  final double candleSpacing;
  final double scrollOffset;
  final double padding;
  final double chartAreaTop;
  final double chartAreaBottom;
  final double mainChartHeight;
  final double? subChartHeight;
  final Color crosshairColor;

  OverlayCrosshairPainter({
    required this.crosshairPosition,
    required this.selectedCandleIndex,
    required this.candleWidth,
    required this.candleSpacing,
    required this.scrollOffset,
    required this.padding,
    required this.chartAreaTop,
    required this.chartAreaBottom,
    required this.mainChartHeight,
    this.subChartHeight,
    required this.crosshairColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (selectedCandleIndex == null) return;

    final Paint crosshairPaint = Paint()
      ..color = crosshairColor.withValues(alpha: 0.8)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // 计算选中K线的中心X位置（考虑滚动偏移）
    final double candleFullWidth = candleWidth + candleSpacing;
    final double selectedCandleCenterX =
        selectedCandleIndex! * candleFullWidth + candleWidth / 2 + padding - scrollOffset;

    // 检查手指Y位置是否在图表区域内
    bool isInChartArea = crosshairPosition.dy >= chartAreaTop && crosshairPosition.dy <= chartAreaBottom;

    // 只在图表区域内绘制水平线
    if (isInChartArea) {
      canvas.drawLine(Offset(0, crosshairPosition.dy), Offset(size.width, crosshairPosition.dy), crosshairPaint);
    }

    // 只有当K线在可见范围内时才绘制竖直线
    if (selectedCandleCenterX >= 0 && selectedCandleCenterX <= size.width) {
      // 绘制完整的竖直线，从图表区域顶部到底部
      canvas.drawLine(
          Offset(selectedCandleCenterX, chartAreaTop), Offset(selectedCandleCenterX, chartAreaBottom), crosshairPaint);

      // 只在图表区域内绘制交叉点圆点
      if (isInChartArea) {
        canvas.drawCircle(
          Offset(selectedCandleCenterX, crosshairPosition.dy),
          3.0,
          Paint()
            ..color = crosshairColor
            ..style = PaintingStyle.fill,
        );
      }
    } else if (isInChartArea) {
      // 如果K线不在可见范围内，但手指在图表区域内，仍然在手指位置绘制圆点
      canvas.drawCircle(
        crosshairPosition,
        3.0,
        Paint()
          ..color = crosshairColor
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! OverlayCrosshairPainter) return true;
    return crosshairPosition != oldDelegate.crosshairPosition ||
        selectedCandleIndex != oldDelegate.selectedCandleIndex ||
        scrollOffset != oldDelegate.scrollOffset ||
        chartAreaTop != oldDelegate.chartAreaTop ||
        chartAreaBottom != oldDelegate.chartAreaBottom ||
        crosshairColor != oldDelegate.crosshairColor;
  }
}
