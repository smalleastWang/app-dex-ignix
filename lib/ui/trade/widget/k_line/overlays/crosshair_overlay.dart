import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/overlay_crosshair_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 十字线覆盖层组件
class CrosshairOverlay extends StatelessWidget {
  final Offset crosshairPosition;
  final int? selectedCandleIndex;
  final double candleWidth;
  final double candleSpacing;
  final double scrollOffset;
  final double padding;
  final bool hasSubChart;
  final GlobalKey timePickerKey;
  final GlobalKey indicatorPickerKey;

  const CrosshairOverlay({
    super.key,
    required this.crosshairPosition,
    required this.selectedCandleIndex,
    required this.candleWidth,
    required this.candleSpacing,
    required this.scrollOffset,
    required this.padding,
    required this.hasSubChart,
    required this.timePickerKey,
    required this.indicatorPickerKey,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 使用 GlobalKey 获取组件的实际高度
        double timePickerHeight = 0.0;
        double indicatorPickerHeight = 0.0;

        // 获取时间选择器的实际高度
        final timePickerRenderBox = timePickerKey.currentContext?.findRenderObject() as RenderBox?;
        if (timePickerRenderBox != null) {
          timePickerHeight = timePickerRenderBox.size.height;
        }

        // 获取指标选择器的实际高度
        final indicatorPickerRenderBox = indicatorPickerKey.currentContext?.findRenderObject() as RenderBox?;
        if (indicatorPickerRenderBox != null) {
          indicatorPickerHeight = indicatorPickerRenderBox.size.height;
        }

        // 如果无法获取实际高度，使用备用计算
        if (timePickerHeight == 0.0) {
          timePickerHeight = 4.w + 10.sp + 4.w; // 备用计算
        }
        if (indicatorPickerHeight == 0.0) {
          indicatorPickerHeight = 0.5.w + 4.w + 10.sp + 4.w + 0.5.w; // 备用计算
        }

        // 图表区域的实际可用高度
        final double availableHeight = constraints.maxHeight - timePickerHeight - indicatorPickerHeight;

        // 主图和副图的高度分配
        final double mainChartHeight = hasSubChart ? availableHeight * 2 / 3 : availableHeight;
        final double? subChartHeight = hasSubChart ? availableHeight * 1 / 3 : null;

        // 图表区域的起始位置和总高度
        final double chartAreaTop = timePickerHeight;
        final double chartAreaBottom = chartAreaTop + availableHeight;

        return CustomPaint(
          painter: OverlayCrosshairPainter(
            crosshairPosition: crosshairPosition,
            selectedCandleIndex: selectedCandleIndex,
            candleWidth: candleWidth,
            candleSpacing: candleSpacing,
            scrollOffset: scrollOffset,
            padding: padding,
            chartAreaTop: chartAreaTop,
            chartAreaBottom: chartAreaBottom,
            mainChartHeight: mainChartHeight,
            subChartHeight: subChartHeight,
            crosshairColor: context.themeColors.klineCrosshair,
          ),
          size: Size(constraints.maxWidth, constraints.maxHeight),
        );
      },
    );
  }
}
