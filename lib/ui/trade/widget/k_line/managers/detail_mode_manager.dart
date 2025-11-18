import 'dart:ui';

import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/int_ext.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:flutter/material.dart';

import '../utils/price_formatter.dart';

/// 详情模式管理器
class DetailModeManager {
  DetailModeManager({
    required this.onStateChanged,
    required this.onFocusPriceChanged,
    this.decimal,
  });

  final VoidCallback onStateChanged;
  final Function(double?)? onFocusPriceChanged;
  int? decimal;

  // 详情模式状态
  bool _isDetailMode = false;
  int? _selectedCandleIndex;
  Offset? _detailPosition;
  Offset? _crosshairPosition;

  // Getters
  bool get isDetailMode => _isDetailMode;

  int? get selectedCandleIndex => _selectedCandleIndex;

  Offset? get detailPosition => _detailPosition;

  Offset? get crosshairPosition => _crosshairPosition;

  /// 更新小数位数
  void updateDecimal(int? newDecimal) {
    decimal = newDecimal;
    // 触发状态变化回调，确保UI重新构建
    onStateChanged();
  }

  /// 获取当前焦点对应的价格
  double? _getCurrentFocusPrice(List<KLineItem> data) {
    if (_selectedCandleIndex == null || _selectedCandleIndex! < 0 || _selectedCandleIndex! >= data.length) {
      return null;
    }
    return data[_selectedCandleIndex!].close;
  }

  /// 进入详细信息模式
  void enterDetailMode(Offset position, List<KLineItem> data, double candleWidth, double candleSpacing,
      double currentScrollOffset, double padding) {
    // 根据点击位置计算对应的K线索引
    final int? candleIndex =
        _getCandleIndexFromPosition(position, data, candleWidth, candleSpacing, currentScrollOffset, padding);
    if (candleIndex == null || candleIndex < 0 || candleIndex >= data.length) {
      return;
    }

    // 动态计算坐标转换
    final Offset adjustedPosition = position;

    _isDetailMode = true;
    _selectedCandleIndex = candleIndex;
    _detailPosition = adjustedPosition;
    _crosshairPosition = adjustedPosition;

    // 触发焦点价格变化回调
    final double? focusPrice = _getCurrentFocusPrice(data);
    debugPrint('进入详情模式: 索引=$candleIndex, 价格=$focusPrice');
    onFocusPriceChanged?.call(focusPrice);

    onStateChanged();
  }

  /// 更新详情模式下的焦点位置（用于手指跟随）
  void updateDetailModePosition(Offset position, List<KLineItem> data, double candleWidth, double candleSpacing,
      double currentScrollOffset, double padding) {
    // 根据新位置计算对应的K线索引
    final int? candleIndex =
        _getCandleIndexFromPosition(position, data, candleWidth, candleSpacing, currentScrollOffset, padding);

    if (candleIndex == null || candleIndex < 0 || candleIndex >= data.length) {
      return;
    }

    // 检查是否选中了新的K线
    final bool candleChanged = _selectedCandleIndex != candleIndex;

    // 使用相同的坐标转换
    final Offset adjustedPosition = position;

    _selectedCandleIndex = candleIndex;
    _detailPosition = adjustedPosition;
    _crosshairPosition = adjustedPosition;

    // 如果选中的K线发生变化，触发焦点价格变化回调
    if (candleChanged) {
      final double? focusPrice = _getCurrentFocusPrice(data);
      debugPrint('K线焦点切换: 索引=$_selectedCandleIndex, 价格=$focusPrice');
      onFocusPriceChanged?.call(focusPrice);
    }

    onStateChanged();
  }

  /// 当数据更新时更新详情模式的显示
  void updateDetailModeForNewData(
      List<KLineItem> data, double candleWidth, double candleSpacing, double currentScrollOffset, double padding) {
    if (!_isDetailMode || _selectedCandleIndex == null || data.isEmpty) return;

    // 确保选中的索引在有效范围内
    final int validIndex = _selectedCandleIndex!.safeClamp(0, data.length - 1);
    final bool candleChanged = _selectedCandleIndex != validIndex;

    // 如果索引超出范围，退出详情模式
    if (_selectedCandleIndex! >= data.length) {
      debugPrint('数据更新导致索引无效，退出详情模式: 索引=$_selectedCandleIndex, 数据长度=${data.length}');
      exitDetailMode();
      return;
    }

    // 计算选中K线的中心位置
    final double candleFullWidth = candleWidth + candleSpacing;
    final double selectedCandleCenterX = validIndex * candleFullWidth + candleWidth / 2 + padding;

    // 计算相对于当前滚动位置的屏幕坐标
    final double screenX = selectedCandleCenterX - currentScrollOffset;

    // 保持当前的Y坐标，只更新X坐标以反映K线位置的变化
    final Offset newPosition = Offset(screenX, _crosshairPosition?.dy ?? 0);
    final Offset adjustedPosition = newPosition;

    _selectedCandleIndex = validIndex;
    _detailPosition = adjustedPosition;
    _crosshairPosition = adjustedPosition;

    // 如果K线发生变化或者是数据更新，触发焦点价格变化回调
    if (candleChanged || data.isNotEmpty) {
      final double? focusPrice = _getCurrentFocusPrice(data);
      debugPrint('数据更新: 索引=$validIndex, 价格=$focusPrice');
      onFocusPriceChanged?.call(focusPrice);
    }

    onStateChanged();
  }

  /// 退出详细信息模式
  void exitDetailMode() {
    if (!_isDetailMode) return;

    _isDetailMode = false;
    _selectedCandleIndex = null;
    _detailPosition = null;
    _crosshairPosition = null;

    onStateChanged();
  }

  /// 根据屏幕位置计算对应的K线索引
  int? _getCandleIndexFromPosition(Offset position, List<KLineItem> data, double candleWidth, double candleSpacing,
      double currentScrollOffset, double padding) {
    if (data.isEmpty) return null;

    // 考虑滚动偏移和左边距
    final double adjustedX = position.dx + currentScrollOffset - padding;

    // 计算K线索引
    final double candleFullWidth = candleWidth + candleSpacing;
    // 每个K线的中心位置在 index * candleFullWidth + candleWidth/2
    // 所以给定一个x位置，我们要找最接近的K线中心
    final double exactIndex = (adjustedX - candleWidth / 2) / candleFullWidth;
    final int index = exactIndex.round();

    // 确保索引在有效范围内
    if (index >= 0 && index < data.length) {
      return index;
    }

    return null;
  }

  /// 构建详细信息悬浮窗
  Widget buildDetailWindow(
    BuildContext context,
    List<KLineItem> data,
    Size screenSize,
    double timePickerHeight,
    double indicatorPickerHeight,
    bool hasSubChart,
  ) {
    if (_selectedCandleIndex == null || _detailPosition == null || data.isEmpty) {
      return const SizedBox.shrink();
    }

    // 检查索引是否在有效范围内
    if (_selectedCandleIndex! < 0 || _selectedCandleIndex! >= data.length) {
      debugPrint('警告: 选中的K线索引 $_selectedCandleIndex 超出数据范围 [0, ${data.length - 1}]');
      debugPrint('数据长度: ${data.length}, 详情模式状态: $_isDetailMode');
      return const SizedBox.shrink();
    }

    final KLineItem selectedCandle = data[_selectedCandleIndex!];
    final DateTime time = DateTime.fromMillisecondsSinceEpoch(selectedCandle.timestamp * 1000);

    debugPrint('详情浮窗: 索引=$_selectedCandleIndex, Close价格=${selectedCandle.close}');

    // 格式化时间
    final String timeStr = "${time.month.toString().padLeft(2, '0')}/${time.day.toString().padLeft(2, '0')} "
        "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";

    // 计算涨跌幅和涨跌额
    double changeAmount = 0.0;
    double changePercent = 0.0;
    if (_selectedCandleIndex! > 0) {
      final KLineItem prevCandle = data[_selectedCandleIndex! - 1];
      changeAmount = selectedCandle.close - prevCandle.close;
      changePercent = (changeAmount / prevCandle.close) * 100;
    }

    // 判断涨跌
    final bool isRising = changeAmount >= 0;
    final Color changeColor = isRising ? context.themeColors.priceUp : context.themeColors.priceDown;
    final String changeSign = isRising ? "+" : "";

    // 构建详细信息内容
    List<Widget> infoRows = [
      _buildDetailRow(
        context,
        context.text.trade_kline_time,
        timeStr,
        context.themeColors.labelValue,
      ),
      _buildDetailRowWithPrice(
        context,
        context.text.trade_kline_open,
        selectedCandle.open,
        context.themeColors.labelValue,
      ),
      _buildDetailRowWithPrice(
        context,
        context.text.trade_kline_high,
        selectedCandle.high,
        context.themeColors.labelValue,
      ),
      _buildDetailRowWithPrice(
        context,
        context.text.trade_kline_low,
        selectedCandle.low,
        context.themeColors.labelValue,
      ),
      _buildDetailRowWithPrice(
        context,
        context.text.trade_kline_close,
        selectedCandle.close,
        context.themeColors.labelValue,
      ),
      _buildDetailRow(
        context,
        context.text.trade_kline_change_amount,
        '$changeSign${PriceFormatter.formatSpecialPrice(changeAmount, decimal: decimal)}',
        changeColor,
      ),
      _buildDetailRow(
        context,
        context.text.trade_kline_change_percent,
        '$changeSign${changePercent.toStringAsFixed(2)}%',
        changeColor,
      ),
    ];

    // 计算悬浮窗位置
    final double totalChartHeight = screenSize.height - timePickerHeight - indicatorPickerHeight;
    final double mainChartHeight = hasSubChart ? totalChartHeight * 2 / 3 : totalChartHeight;
    final double? subChartHeight = hasSubChart ? totalChartHeight * 1 / 3 : null;

    final double chartAreaTop = timePickerHeight;
    final double chartAreaHeight = hasSubChart ? mainChartHeight + subChartHeight! : mainChartHeight;

    final Size chartAreaSize = Size(screenSize.width, chartAreaHeight);
    const double windowWidth = 140.0;
    const double horizontalMargin = 12.0;

    // 使用十字线位置作为手指位置参考
    final Offset fingerPosition = _crosshairPosition ?? _detailPosition!;

    double left = 0.0;

    // 调整手指位置到图表区域坐标系
    final Offset adjustedFingerPosition = Offset(fingerPosition.dx, fingerPosition.dy - chartAreaTop);

    // 只进行左右闪避，根据手指位置动态选择左侧或右侧
    if (adjustedFingerPosition.dx > chartAreaSize.width / 2) {
      // 手指在右半边，悬浮窗显示在左侧
      left = horizontalMargin;
    } else {
      // 手指在左半边，悬浮窗显示在右侧
      left = chartAreaSize.width - windowWidth - horizontalMargin;
    }

    return Positioned(
      left: left,
      top: chartAreaTop, // 调整回全局坐标系
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
          child: Container(
            width: windowWidth,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            decoration: BoxDecoration(
              color: context.themeColors.background.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: context.themeColors.labelValue.withValues(alpha: 0.2), width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: infoRows,
            ),
          ),
        ),
      ),
    );
  }

  /// 构建详细信息行
  Widget _buildDetailRow(BuildContext context, String label, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:', style: TextStyle(color: context.themeColors.label.withValues(alpha: 0.8), fontSize: 12)),
          Text(value, style: TextStyle(color: valueColor, fontSize: 12, fontWeight: FontWeight.normal)),
        ],
      ),
    );
  }

  /// 构建带有特殊价格格式的详细信息行
  Widget _buildDetailRowWithPrice(BuildContext context, String label, double price, Color valueColor) {
    final List<TextSpan> priceSpans = PriceFormatter.buildSpecialPriceSpans(
      price,
      TextStyle(color: valueColor, fontSize: 12, fontWeight: FontWeight.normal),
      TextStyle(color: valueColor, fontSize: 10, fontWeight: FontWeight.normal),
      decimal: decimal,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:', style: TextStyle(color: context.themeColors.label.withValues(alpha: 0.8), fontSize: 12)),
          RichText(
            text: TextSpan(children: priceSpans),
          ),
        ],
      ),
    );
  }
}
