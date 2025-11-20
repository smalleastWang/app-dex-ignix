import 'dart:async';
import 'dart:math' as math;

import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/double_ext.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/trade/bottomsheet/change_granularity/change_k_line_granularity_type_bottom_sheet.dart';
import 'package:ignix/ui/trade/widget/k_line/bottom_sheet/candlestick_style_settings_bottom_sheet.dart';
import 'package:ignix/ui/trade/widget/k_line/controllers/scroll_controller.dart';
import 'package:ignix/ui/trade/widget/k_line/indicators/indicator_calculator.dart';
import 'package:ignix/ui/trade/widget/k_line/managers/detail_mode_manager.dart';
import 'package:ignix/ui/trade/widget/k_line/mixins/gesture_mixin.dart';
import 'package:ignix/ui/trade/widget/k_line/models/indicator_data.dart';
import 'package:ignix/ui/trade/widget/k_line/overlays/crosshair_overlay.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/grid_background_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/k_line_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/latest_price_line_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/sub_chart_grid_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/sub_chart_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/painters/sub_chart_price_label_painter.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/granularity_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:ignix/ui/trade/widget/k_line/utils/ui_builder.dart';
import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class KLineChartWidget extends StatefulWidget {
  final List<KLineItem> data;
  final String? currentGranularity;
  final Function(String)? onGranularityChanged;
  final IndicatorType? currentMainIndicator;
  final Function(IndicatorType?)? onMainIndicatorChanged;
  final SubChartType? currentSubIndicator;
  final Function(SubChartType?)? onSubIndicatorChanged;
  final CandlestickStyleType? currentCandlestickStyle;
  final Function(CandlestickStyleType?)? onCandlestickStyleChanged;
  final Function(double?)? onFocusPriceChanged;
  final int? decimal;

  const KLineChartWidget({
    super.key,
    required this.data,
    this.currentGranularity,
    this.onGranularityChanged,
    this.currentMainIndicator,
    this.onMainIndicatorChanged,
    this.currentSubIndicator,
    this.onSubIndicatorChanged,
    this.currentCandlestickStyle,
    this.onCandlestickStyleChanged,
    this.onFocusPriceChanged,
    this.decimal,
  });

  @override
  State<KLineChartWidget> createState() => _KLineChartWidgetState();
}

class _KLineChartWidgetState extends State<KLineChartWidget> with TickerProviderStateMixin, GestureMixin {
  late ScrollController _scrollController;
  late ScrollController _subChartScrollController;
  late AnimationController _animationController;
  late AnimationController _countdownAnimationController;
  late KLineScrollController _klineScrollController;
  late DetailModeManager _detailModeManager;

  // 缩放相关变量
  double _candleWidth = 8.0;
  double _candleSpacing = 2.0;
  final double _minCandleWidth = 2.0;
  final double _maxCandleWidth = 20.0;
  final double _minCandleSpacing = 1.0;
  final double _maxCandleSpacing = 8.0;

  final double _padding = 20.0;
  final double _rightPadding = 120.0;

  // 数据状态管理
  int _lastDataLength = 0;
  String _lastDataHash = '';

  // 指标相关状态
  IndicatorType? _currentIndicator;
  SubChartType? _currentSubChart;
  List<IndicatorData> _indicatorData = [];
  late CandlestickStyleType _currentCandlestickStyle;

  // 滚动同步标志
  bool _isScrollSyncing = false;

  // GlobalKey 用于获取组件实际高度
  final GlobalKey _timePickerKey = GlobalKey();
  final GlobalKey _indicatorPickerKey = GlobalKey();

  // 时间选择器"More"选项状态
  GranularityType? _selectedMoreOption;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _subChartScrollController = ScrollController();
    _animationController = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
    _countdownAnimationController = AnimationController(duration: const Duration(seconds: 1), vsync: this);

    // 初始化滚动控制器
    _klineScrollController = KLineScrollController(
      onScrollUpdate: () => setState(() {}),
      vsync: this,
    );

    // 初始化详情模式管理器
    _detailModeManager = DetailModeManager(
      onStateChanged: () => setState(() {}),
      onFocusPriceChanged: widget.onFocusPriceChanged,
      decimal: widget.decimal,
    );

    // 初始化指标状态
    _currentIndicator = widget.currentMainIndicator;
    _currentSubChart = widget.currentSubIndicator;
    _currentCandlestickStyle = widget.currentCandlestickStyle ?? CandlestickStyleType.classic;

    // 初始化_selectedMoreOption状态
    _initializeSelectedMoreOption();

    // 设置滚动同步
    _setupScrollSync();

    // 启动倒计时动画循环
    _startCountdownAnimation();

    // 初始化数据状态
    _updateDataState();

    // 在下一帧滚动到最新数据
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToLatest();
    });
  }

  /// 初始化选中的More选项
  void _initializeSelectedMoreOption() {
    if (widget.currentGranularity != null) {
      final currentGranularity =
          GranularityType.values.firstWhereOrNull((granularity) => granularity.value == widget.currentGranularity);
      if (currentGranularity != null && !currentGranularity.isShowOutSideTime) {
        _selectedMoreOption = currentGranularity;
      }
    }
  }

  void _startCountdownAnimation() {
    _countdownAnimationController.repeat();
  }

  /// 设置主图和副图的滚动同步
  void _setupScrollSync() {
    _scrollController.addListener(() {
      if (!_isScrollSyncing && _subChartScrollController.hasClients && _scrollController.hasClients) {
        if (_subChartScrollController.offset != _scrollController.offset) {
          _isScrollSyncing = true;
          _subChartScrollController.jumpTo(_scrollController.offset);
          _isScrollSyncing = false;
        }
      }
    });

    _subChartScrollController.addListener(() {
      if (!_isScrollSyncing && _scrollController.hasClients && _subChartScrollController.hasClients) {
        if (_scrollController.offset != _subChartScrollController.offset) {
          _isScrollSyncing = true;
          _scrollController.jumpTo(_subChartScrollController.offset);
          _isScrollSyncing = false;
        }
      }
    });
  }

  /// 显示时间粒度更多选项的底部弹窗
  Future<void> _showMoreOptionsBottomSheet() async {
    final List<GranularityType> moreOptions =
        GranularityType.values.where((granularity) => !granularity.isShowOutSideTime).toList();

    final selectedMoreOption = await ChangeKLineGranularityTypeBottomSheet.show(
      context: context,
      moreOptions: moreOptions,
      currentSelectedMoreOption: _selectedMoreOption,
    );

    if (selectedMoreOption != null) {
      // 如果处于详情模式，先退出详情模式
      if (_detailModeManager.isDetailMode) {
        _detailModeManager.exitDetailMode();
      }
      setState(() {
        _selectedMoreOption = selectedMoreOption;
      });
      widget.onGranularityChanged?.call(selectedMoreOption.value);
    }
  }

  /// 计算最大滚动范围
  double _calculateMaxScrollExtent() {
    if (widget.data.isEmpty) return 0.0;

    final double totalWidth = widget.data.length * (_candleWidth + _candleSpacing);
    final double viewportWidth = MediaQuery.of(context).size.width - _rightPadding;
    final double maxExtent = math.max(0.0, totalWidth - viewportWidth);

    return maxExtent;
  }

  void _updateDataState() {
    _lastDataLength = widget.data.length;
    _lastDataHash = _generateDataHash();
    _indicatorData = IndicatorCalculator.calculateIndicators(widget.data);
  }

  String _generateDataHash() {
    if (widget.data.isEmpty) return '';
    final lastKLine = widget.data.last;
    return '${lastKLine.open}_${lastKLine.high}_${lastKLine.low}_${lastKLine.close}_${lastKLine.timestamp}';
  }

  void _scrollToLatest() {
    _klineScrollController.scrollToLatest(
      dataLength: widget.data.length,
      viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
      candleWidth: _candleWidth,
      candleSpacing: _candleSpacing,
      padding: _padding,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _subChartScrollController.dispose();
    _animationController.dispose();
    _countdownAnimationController.dispose();
    _klineScrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(KLineChartWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 当时间粒度变化时，更新More选项状态
    if (oldWidget.currentGranularity != widget.currentGranularity) {
      _initializeSelectedMoreOption();
    }

    // 更新其他指标状态
    if (oldWidget.currentMainIndicator != widget.currentMainIndicator) {
      _currentIndicator = widget.currentMainIndicator;
    }

    if (oldWidget.currentSubIndicator != widget.currentSubIndicator) {
      _currentSubChart = widget.currentSubIndicator;
    }

    if (oldWidget.currentCandlestickStyle != widget.currentCandlestickStyle) {
      _currentCandlestickStyle = widget.currentCandlestickStyle ?? CandlestickStyleType.ignix;
    }

    // 当小数位数变化时，更新DetailModeManager中的decimal
    if (oldWidget.decimal != widget.decimal) {
      _detailModeManager.updateDecimal(widget.decimal);
    }

    final currentDataLength = widget.data.length;
    final currentDataHash = _generateDataHash();

    // 检查是否有新的K线添加
    if (currentDataLength > _lastDataLength) {
      // 有新K线添加
      if (_detailModeManager.isDetailMode) {
        // 在详情模式下，不自动滚动，保持当前选中的K线
        if (_detailModeManager.selectedCandleIndex != null &&
            _detailModeManager.selectedCandleIndex! >= currentDataLength) {
          // 如果当前选中的索引超出范围，选择最后一根K线
          _detailModeManager.updateDetailModeForNewData(
              widget.data, _candleWidth, _candleSpacing, _klineScrollController.currentScrollOffset, _padding);
        }
      } else {
        // 非详情模式下，只有在用户没有主动滚动或者滚动位置接近最新位置时才自动跳转
        if (!_klineScrollController.userHasScrolled ||
            _klineScrollController.isNearLatestPosition(
              dataLength: widget.data.length,
              viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
              candleWidth: _candleWidth,
              candleSpacing: _candleSpacing,
              padding: _padding,
            )) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _scrollToLatest();
          });
        }
      }
    } else if (currentDataLength == _lastDataLength && currentDataHash != _lastDataHash) {
      // 数据长度没变但内容变了，说明最后一根K线被更新了
      if (_detailModeManager.isDetailMode && _detailModeManager.selectedCandleIndex == currentDataLength - 1) {
        // 如果在详情模式下且选中的是最后一根K线，更新详情信息
        _detailModeManager.updateDetailModeForNewData(
            widget.data, _candleWidth, _candleSpacing, _klineScrollController.currentScrollOffset, _padding);
      }
    }

    _updateDataState();
  }

  // GestureMixin 实现方法
  @override
  Offset convertGlobalToLocal(Offset globalPosition) {
    final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      return renderBox.globalToLocal(globalPosition);
    }
    return globalPosition;
  }

  @override
  void handleSingleFingerGesture(ScaleUpdateDetails details, Offset delta, Offset currentPosition) {
    if (_detailModeManager.isDetailMode) {
      _detailModeManager.updateDetailModePosition(currentPosition, widget.data, _candleWidth, _candleSpacing,
          _klineScrollController.currentScrollOffset, _padding);
      return;
    }

    // 非详情模式下的单指手势
    if (!isDragging && !isVerticalDrag) {
      // 检查是否在缩放结束后的冷却期内
      if (lastScaleEndTime != null) {
        final Duration sinceScaleEnd = DateTime.now().difference(lastScaleEndTime!);
        if (sinceScaleEnd < const Duration(milliseconds: 200)) {
          return;
        }
      }

      // 累积移动距离
      accumulatedDx += delta.dx.abs();
      accumulatedDy += delta.dy.abs();

      // 优化的手势方向识别逻辑
      if (accumulatedDx > 0 || accumulatedDy > 0) {
        // 降低阈值，更早地识别手势方向
        if (accumulatedDx + accumulatedDy > 5.0) {
          // 计算横向和纵向的比例
          final double horizontalRatio = accumulatedDx / (accumulatedDx + accumulatedDy);
          final double verticalRatio = accumulatedDy / (accumulatedDx + accumulatedDy);

          // 放宽横向识别条件：只要横向分量达到30%以上就认为是横向滑动
          // 这样可以识别有角度的横向滑动
          if (horizontalRatio >= 0.3 && accumulatedDx >= 3.0) {
            // 横向移动占主导或有显著横向分量，进入水平拖拽模式
            if (_klineScrollController.isInertiaScrolling) {
              _klineScrollController.stopInertiaScroll();
              _klineScrollController.resetVelocityTracking();
            }
            isDragging = true;
            debugPrint(
                '识别为横向滑动: 横向比例=${(horizontalRatio * 100).toStringAsFixed(1)}%, dx=${accumulatedDx.toStringAsFixed(1)}, dy=${accumulatedDy.toStringAsFixed(1)}');
          } else if (verticalRatio >= 0.7 && accumulatedDy >= 8.0) {
            // 纵向移动明显占主导，标记为垂直拖拽
            isVerticalDrag = true;
            debugPrint('识别为纵向滑动: 纵向比例=${(verticalRatio * 100).toStringAsFixed(1)}%');
            return;
          }
          // 如果都不满足条件，继续累积移动距离等待更明确的方向
        }
      }
    }

    if (isDragging) {
      // 水平拖拽模式，移动K线
      // 对于有角度的滑动，主要使用横向分量
      final double effectiveDeltaX = delta.dx;
      _klineScrollController.handleDragDelta(effectiveDeltaX, _calculateMaxScrollExtent());
    }
  }

  @override
  void handleMultiFingerGesture(ScaleUpdateDetails details, Offset currentPosition) {
    // 退出详情模式
    if (_detailModeManager.isDetailMode) {
      _detailModeManager.exitDetailMode();
    }

    if (!isScaling) {
      _enterScaleMode(details);
    }

    // 处理缩放
    _handleScaleGesture(details);
  }

  @override
  void enterScaleModeFromStart(ScaleStartDetails details) {
    _klineScrollController.stopInertiaScroll();

    isScaling = true;
    isDragging = false;
    isVerticalDrag = false;
    scaleStartValue = 1.0;
    initialCandleWidth = _candleWidth;
    initialCandleSpacing = _candleSpacing;
  }

  void _enterScaleMode(ScaleUpdateDetails details) {
    _klineScrollController.stopInertiaScroll();

    isScaling = true;
    isDragging = false;
    isVerticalDrag = false;
    scaleStartValue = details.scale;
    initialCandleWidth = _candleWidth;
    initialCandleSpacing = _candleSpacing;
  }

  @override
  void handleQuickTap(Offset position) {
    if (_klineScrollController.isInertiaScrolling) {
      _klineScrollController.stopInertiaScroll();
      return;
    }

    if (_detailModeManager.isDetailMode) {
      _detailModeManager.exitDetailMode();
    } else {
      _detailModeManager.enterDetailMode(
          position, widget.data, _candleWidth, _candleSpacing, _klineScrollController.currentScrollOffset, _padding);
    }
  }

  @override
  void onTapHandled(Offset position) {
    if (_detailModeManager.isDetailMode) {
      _detailModeManager.exitDetailMode();
    } else {
      _detailModeManager.enterDetailMode(
          position, widget.data, _candleWidth, _candleSpacing, _klineScrollController.currentScrollOffset, _padding);
    }
  }

  @override
  void startInertiaScroll() {
    _klineScrollController.startInertiaScroll(_calculateMaxScrollExtent());
  }

  @override
  void stopInertiaScroll() {
    _klineScrollController.stopInertiaScroll();
  }

  @override
  bool isInertiaScrolling() {
    return _klineScrollController.isInertiaScrolling;
  }

  @override
  void resetVelocityTracking() {
    _klineScrollController.resetVelocityTracking();
  }

  @override
  double getCurrentCandleWidth() => _candleWidth;

  @override
  double getCurrentCandleSpacing() => _candleSpacing;

  /// 处理双指缩放手势
  void _handleScaleGesture(ScaleUpdateDetails details) {
    final double relativeScale = details.scale / scaleStartValue;

    if ((relativeScale - 1.0).abs() < 0.01) {
      return;
    }

    final double proposedCandleWidth = initialCandleWidth * relativeScale;
    final double proposedCandleSpacing = initialCandleSpacing * relativeScale;

    const double tolerance = 0.01;
    final bool reachedLimits = proposedCandleWidth <= (_minCandleWidth + tolerance) ||
        proposedCandleWidth >= (_maxCandleWidth - tolerance) ||
        proposedCandleSpacing <= (_minCandleSpacing + tolerance) ||
        proposedCandleSpacing >= (_maxCandleSpacing - tolerance);

    if (reachedLimits) {
      final bool currentlyAtLimits = _candleWidth <= (_minCandleWidth + tolerance) ||
          _candleWidth >= (_maxCandleWidth - tolerance) ||
          _candleSpacing <= (_minCandleSpacing + tolerance) ||
          _candleSpacing >= (_maxCandleSpacing - tolerance);

      if (currentlyAtLimits) {
        return;
      }
    }

    final double newCandleWidth = proposedCandleWidth.safeClamp(_minCandleWidth, _maxCandleWidth);
    final double newCandleSpacing = proposedCandleSpacing.safeClamp(_minCandleSpacing, _maxCandleSpacing);

    if ((newCandleWidth - _candleWidth).abs() < 0.1 && (newCandleSpacing - _candleSpacing).abs() < 0.05) {
      return;
    }

    // 计算缩放中心点
    final double focalPointX = convertGlobalToLocal(details.focalPoint).dx;
    final double oldCandleFullWidth = _candleWidth + _candleSpacing;
    final double focalPointRelativeToScroll = focalPointX + _klineScrollController.currentScrollOffset - _padding;
    final double focalCandleIndex = focalPointRelativeToScroll / oldCandleFullWidth;

    setState(() {
      _candleWidth = newCandleWidth;
      _candleSpacing = newCandleSpacing;
    });

    // 计算缩放后的新滚动位置
    final double newCandleFullWidth = _candleWidth + _candleSpacing;
    final double newFocalPointRelativeToScroll = focalCandleIndex * newCandleFullWidth;
    final double newScrollOffset = newFocalPointRelativeToScroll - focalPointX + _padding;

    final double maxScrollExtent = _calculateMaxScrollExtent();
    final double clampedOffset = newScrollOffset.safeClamp(0.0, maxScrollExtent);

    _klineScrollController.updateScrollOffset(clampedOffset);
    _klineScrollController.markUserScrolled();
  }

  @override
  Map<Type, GestureRecognizerFactory> buildGestureRecognizers() {
    final Map<Type, GestureRecognizerFactory> gestures = {};

    // 统一的Scale手势识别器处理所有手势
    gestures[ScaleGestureRecognizer] = GestureRecognizerFactoryWithHandlers<ScaleGestureRecognizer>(
      () => ScaleGestureRecognizer(),
      (ScaleGestureRecognizer instance) {
        instance
          ..onStart = handleUnifiedGestureStart
          ..onUpdate = handleUnifiedGestureUpdate
          ..onEnd = handleUnifiedGestureEnd;
      },
    );

    // 添加长按手势识别器
    gestures[LongPressGestureRecognizer] = GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
      () => LongPressGestureRecognizer(duration: const Duration(milliseconds: 500)),
      (LongPressGestureRecognizer instance) {
        instance
          ..onLongPressStart = (LongPressStartDetails details) {
            if (!isScaling && !wasMultiFingerGesture && !isInMultiFingerSession) {
              longPressTriggered = true;
              _detailModeManager.enterDetailMode(details.localPosition, widget.data, _candleWidth, _candleSpacing,
                  _klineScrollController.currentScrollOffset, _padding);
            }
          }
          ..onLongPressMoveUpdate = (LongPressMoveUpdateDetails details) {
            if (_detailModeManager.isDetailMode && longPressTriggered) {
              _detailModeManager.updateDetailModePosition(details.localPosition, widget.data, _candleWidth,
                  _candleSpacing, _klineScrollController.currentScrollOffset, _padding);
            }
          }
          ..onLongPressEnd = (LongPressEndDetails details) {
            // 长按结束，保持详情模式
          };
      },
    );

    // 添加单击手势识别器
    gestures[TapGestureRecognizer] = GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
      () => TapGestureRecognizer(),
      (TapGestureRecognizer instance) {
        instance.onTapUp = (TapUpDetails details) {
          if (!isScaling && !isDragging && !wasMultiFingerGesture && !isInMultiFingerSession) {
            handleDirectTap(details.localPosition);
          }
        };
      },
    );

    return gestures;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        children: [
          // 主体内容：K线图表和副图
          Column(
            children: [
              // 时间粒度选择器
              Row(
                key: _timePickerKey,
                children: [
                  SizedBox(width: 8.w),
                  ...GranularityType.values.where((granularity) => granularity.isShowOutSideTime).map((granularity) {
                    final bool isSelected = widget.currentGranularity == granularity.value;
                    return GestureDetector(
                      onTap: () {
                        // 如果处于详情模式，先退出详情模式
                        if (_detailModeManager.isDetailMode) {
                          _detailModeManager.exitDetailMode();
                        }

                        // 当选择isShowOutSideTime==true的选项时，清除More选项
                        if (_selectedMoreOption != null) {
                          setState(() {
                            _selectedMoreOption = null;
                          });
                        }

                        if (widget.onGranularityChanged != null) {
                          widget.onGranularityChanged!(granularity.value);
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                        child: Text(
                          granularity.getDisplayName(context),
                          style: TextStyle(
                              color: isSelected ? context.themeColors.labelValue : context.themeColors.label,
                              fontSize: 12.sp),
                        ),
                      ),
                    );
                  }),
                  GestureDetector(
                    onTap: () async {
                      await _showMoreOptionsBottomSheet();
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                      child: Row(
                        children: [
                          Text(
                            _selectedMoreOption != null
                                ? _selectedMoreOption!.getDisplayName(context)
                                : context.text.trade_kline_select_granularity_more,
                            style: TextStyle(
                              color: _selectedMoreOption != null
                                  ? context.themeColors.labelValue
                                  : context.themeColors.label,
                              fontSize: 12.sp,
                            ),
                          ),
                          Assets.images_icons_ic_trade_arrow_down.svg(
                            width: 16.w,
                            height: 16.w,
                            colorFilter: ColorFilter.mode(
                              _selectedMoreOption != null ? context.themeColors.labelValue : context.themeColors.label,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    child: Assets.images_icons_ic_trade_kline_settings.svg(
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(context.themeColors.label, BlendMode.srcIn),
                    ),
                    onTap: () async {
                      final selectedStyle = await CandlestickStyleSettingsBottomSheet.show(
                        context,
                        _currentCandlestickStyle,
                      );

                      if (selectedStyle != null) {
                        setState(() {
                          _currentCandlestickStyle = selectedStyle;
                        });
                        widget.onCandlestickStyleChanged?.call(selectedStyle);
                      }
                    },
                  ),
                  UiSizeBox.gapHorizontal(16.w),
                ],
              ),

              if (widget.data.isEmpty) ...[
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(context.themeColors.main)),
                        SizedBox(height: 16.w),
                        UiText.text(
                          context.text.loading,
                          context.themeColors.labelValue,
                          14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (widget.data.isNotEmpty) ...[
                // K线图表
                Expanded(
                  flex: _currentSubChart != null ? 2 : 3,
                  child: RawGestureDetector(
                    gestures: buildGestureRecognizers(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      color: context.themeColors.background,
                      child: Stack(
                        children: [
                          // 固定的网格背景
                          Positioned.fill(
                            child: AnimatedBuilder(
                              animation: _countdownAnimationController,
                              builder: (context, child) {
                                return LayoutBuilder(
                                  builder: (context, constraints) {
                                    return CustomPaint(
                                      painter: GridBackgroundPainter(
                                        data: widget.data,
                                        currentTime: DateTime.now(),
                                        scrollOffset: _klineScrollController.currentScrollOffset,
                                        viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                        candleWidth: _candleWidth,
                                        candleSpacing: _candleSpacing,
                                        decimal: widget.decimal,
                                        gridColor: context.themeColors.klineGrid,
                                      ),
                                      size: Size(constraints.maxWidth, constraints.maxHeight),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          // K线图内容容器
                          Positioned.fill(
                            child: AnimatedBuilder(
                              animation: _countdownAnimationController,
                              builder: (context, child) {
                                return Transform.translate(
                                  offset: Offset(-_klineScrollController.currentScrollOffset, 0),
                                  child: Container(
                                    width:
                                        widget.data.length * (_candleWidth + _candleSpacing) + _padding + _rightPadding,
                                    padding: EdgeInsets.only(left: _padding, right: _rightPadding),
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        return CustomPaint(
                                          painter: KLinePainter(
                                            data: widget.data,
                                            indicatorData: _indicatorData,
                                            currentIndicator: _currentIndicator,
                                            candleWidth: _candleWidth,
                                            candleSpacing: _candleSpacing,
                                            currentTime: DateTime.now(),
                                            rightPadding: _rightPadding,
                                            scrollOffset: _klineScrollController.currentScrollOffset,
                                            viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                            priceUpColor: _currentCandlestickStyle.upColor,
                                            priceDownColor: _currentCandlestickStyle.downColor,
                                            yellow: context.themeColors.yellow,
                                            purple: Colors.purple,
                                            cyan: Colors.cyan,
                                            red: context.themeColors.red,
                                            green: Colors.green,
                                          ),
                                          size: Size(constraints.maxWidth, constraints.maxHeight),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          // 固定的最新价格指示线
                          Positioned.fill(
                            child: IgnorePointer(
                              child: AnimatedBuilder(
                                animation: _countdownAnimationController,
                                builder: (context, child) {
                                  return LayoutBuilder(
                                    builder: (context, constraints) {
                                      return CustomPaint(
                                        painter: LatestPriceLinePainter(
                                          data: widget.data,
                                          currentTime: DateTime.now(),
                                          scrollOffset: _klineScrollController.currentScrollOffset,
                                          viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                          candleWidth: _candleWidth,
                                          candleSpacing: _candleSpacing,
                                          padding: _padding,
                                          currentGranularity: widget.currentGranularity,
                                          decimal: widget.decimal,
                                          priceUpColor: _currentCandlestickStyle.upColor,
                                          priceDownColor: _currentCandlestickStyle.downColor,
                                        ),
                                        size: Size(constraints.maxWidth, constraints.maxHeight),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                          // 指标数值显示
                          if (_currentIndicator != null && widget.data.isNotEmpty)
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 20,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: UIBuilder.buildIndicatorValues(
                                  _indicatorData,
                                  _currentIndicator,
                                  decimal: widget.decimal,
                                  yellow: context.themeColors.yellow,
                                  purple: Colors.purple,
                                  cyan: Colors.cyan,
                                  red: context.themeColors.red,
                                  green: Colors.green,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                // 副图区域
                if (_currentSubChart != null)
                  Expanded(
                    flex: 1,
                    child: RawGestureDetector(
                      gestures: buildGestureRecognizers(),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        color: context.themeColors.background,
                        child: Stack(
                          children: [
                            // 副图网格背景
                            Positioned.fill(
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return CustomPaint(
                                    painter: SubChartGridPainter(
                                      data: widget.data,
                                      scrollOffset: _klineScrollController.currentScrollOffset,
                                      viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                      candleWidth: _candleWidth,
                                      candleSpacing: _candleSpacing,
                                      gridColor: context.themeColors.klineGrid,
                                    ),
                                    size: Size(constraints.maxWidth, constraints.maxHeight),
                                  );
                                },
                              ),
                            ),
                            // 副图内容容器
                            Positioned.fill(
                              child: AnimatedBuilder(
                                animation: _countdownAnimationController,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(-_klineScrollController.currentScrollOffset, 0),
                                    child: Container(
                                      width: widget.data.length * (_candleWidth + _candleSpacing) +
                                          _padding +
                                          _rightPadding,
                                      padding: EdgeInsets.only(left: _padding, right: _rightPadding),
                                      child: LayoutBuilder(
                                        builder: (context, constraints) {
                                          return CustomPaint(
                                            painter: SubChartPainter(
                                              data: widget.data,
                                              indicatorData: _indicatorData,
                                              currentSubChart: _currentSubChart!,
                                              candleWidth: _candleWidth,
                                              candleSpacing: _candleSpacing,
                                              rightPadding: _rightPadding,
                                              scrollOffset: _klineScrollController.currentScrollOffset,
                                              viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                              priceUpColor: _currentCandlestickStyle.upColor,
                                              priceDownColor: _currentCandlestickStyle.downColor,
                                              white: context.themeColors.labelValue,
                                              yellow: context.themeColors.yellow,
                                              purple: Colors.purple,
                                            ),
                                            size: Size(constraints.maxWidth, constraints.maxHeight),
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // 副图数值显示
                            if (widget.data.isNotEmpty)
                              Positioned(
                                top: 0,
                                left: 0,
                                right: 20,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: UIBuilder.buildSubChartValues(
                                    _indicatorData,
                                    _currentSubChart,
                                    decimal: widget.decimal,
                                    white: context.themeColors.labelValue,
                                    yellow: context.themeColors.yellow,
                                    red: context.themeColors.red,
                                    purple: Colors.purple,
                                  ),
                                ),
                              ),
                            // 固定的副图价格标签
                            Positioned.fill(
                              child: IgnorePointer(
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    return CustomPaint(
                                      painter: SubChartPriceLabelPainter(
                                        data: widget.data,
                                        indicatorData: _indicatorData,
                                        currentSubChart: _currentSubChart!,
                                        scrollOffset: _klineScrollController.currentScrollOffset,
                                        viewportWidth: MediaQuery.of(context).size.width - _rightPadding,
                                        candleWidth: _candleWidth,
                                        candleSpacing: _candleSpacing,
                                        decimal: widget.decimal,
                                        labelColor: context.themeColors.labelValue,
                                      ),
                                      size: Size(constraints.maxWidth, constraints.maxHeight),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
              // 指标选择器
              Container(
                key: _indicatorPickerKey,
                color: context.themeColors.background,
                child: Column(
                  children: [
                    Divider(color: context.themeColors.divider, height: 0.5.w),
                    Row(
                      children: [
                        SizedBox(width: 8.w),
                        ...IndicatorType.values.map(
                          (indicator) {
                            final bool isSelected = _currentIndicator == indicator;
                            return GestureDetector(
                              onTap: () {
                                final IndicatorType? newIndicator = isSelected ? null : indicator;
                                setState(() {
                                  _currentIndicator = newIndicator;
                                });
                                widget.onMainIndicatorChanged?.call(newIndicator);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                                child: Text(
                                  indicator.displayName,
                                  style: TextStyle(
                                    color: isSelected ? context.themeColors.labelValue : context.themeColors.label,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          width: 1.w,
                          height: 10.w,
                          color: context.themeColors.divider,
                        ),
                        SizedBox(width: 8.w),
                        ...SubChartType.values.map(
                          (subChart) {
                            final bool isSelected = _currentSubChart == subChart;
                            return GestureDetector(
                              onTap: () {
                                final bool wasNull = _currentSubChart == null;
                                final SubChartType? newSubChart = isSelected ? null : subChart;
                                setState(() {
                                  _currentSubChart = newSubChart;

                                  if (wasNull && _currentSubChart != null) {
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      if (_scrollController.hasClients && _subChartScrollController.hasClients) {
                                        _subChartScrollController.jumpTo(_scrollController.offset);
                                      }
                                    });
                                  }
                                });
                                widget.onSubIndicatorChanged?.call(newSubChart);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Text(
                                  subChart.displayName,
                                  style: TextStyle(
                                    color: isSelected ? context.themeColors.labelValue : context.themeColors.label,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    Divider(color: context.themeColors.divider, height: 0.5.w),
                  ],
                ),
              ),
            ],
          ),

          // 十字线绘制
          if (_detailModeManager.isDetailMode && _detailModeManager.crosshairPosition != null)
            Positioned(
              left: 0,
              top: 0,
              right: 0,
              bottom: 0,
              child: ClipRect(
                child: IgnorePointer(
                  child: CrosshairOverlay(
                    crosshairPosition: _detailModeManager.crosshairPosition!,
                    selectedCandleIndex: _detailModeManager.selectedCandleIndex,
                    candleWidth: _candleWidth,
                    candleSpacing: _candleSpacing,
                    scrollOffset: _klineScrollController.currentScrollOffset,
                    padding: _padding,
                    hasSubChart: _currentSubChart != null,
                    timePickerKey: _timePickerKey,
                    indicatorPickerKey: _indicatorPickerKey,
                  ),
                ),
              ),
            ),

          // 详细信息悬浮窗
          if (_detailModeManager.isDetailMode &&
              _detailModeManager.selectedCandleIndex != null &&
              _detailModeManager.detailPosition != null)
            _detailModeManager.buildDetailWindow(
              context,
              widget.data,
              MediaQuery.of(context).size,
              32.0, // timePickerHeight
              32.0, // indicatorPickerHeight
              _currentSubChart != null,
            ),
        ],
      ),
    );
  }
}
