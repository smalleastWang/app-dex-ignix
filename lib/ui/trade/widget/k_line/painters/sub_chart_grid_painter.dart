import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:flutter/material.dart';

/// 副图网格背景绘制器
class SubChartGridPainter extends CustomPainter {
  final List<KLineItem> data;
  final double scrollOffset;
  final double viewportWidth;
  final double candleWidth;
  final double candleSpacing;
  final Color gridColor;

  SubChartGridPainter({
    required this.data,
    required this.scrollOffset,
    required this.viewportWidth,
    required this.candleWidth,
    required this.candleSpacing,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    const int verticalSections = 2; // 副图纵向2个格子（3条横线）
    const int horizontalSections = 4; // 横向4个格子（5条竖线）

    final Paint gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.1)
      ..strokeWidth = 0.5;

    // 绘制横向网格线
    for (int i = 0; i <= verticalSections; i++) {
      final double y = (size.height / verticalSections) * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // 绘制纵向网格线
    for (int i = 0; i <= horizontalSections; i++) {
      final double x = (size.width / horizontalSections) * i;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! SubChartGridPainter) return true;
    return scrollOffset != oldDelegate.scrollOffset || viewportWidth != oldDelegate.viewportWidth;
  }
}
