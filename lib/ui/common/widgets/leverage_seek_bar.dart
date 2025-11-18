import 'package:ignix/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/core/extensions/string_ext.dart';

class LeverageSeekBar extends StatefulWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final int minValue;
  final int maxValue;

  const LeverageSeekBar({
    super.key,
    this.value = 1,
    required this.onChanged,
    this.minValue = 1,
    this.maxValue = 1000,
  });

  @override
  State<LeverageSeekBar> createState() => _LeverageSeekBarState();
}

class _LeverageSeekBarState extends State<LeverageSeekBar> {
  late int _currentValue;
  late double _sliderValue;

  // 杠杆区间点
  static const List<int> _leveragePoints = [1, 10, 100, 500, 1000];

  @override
  void initState() {
    super.initState();
    // 如果 initialValue 超过了 maxValue，则使用 maxValue
    _currentValue = widget.value > widget.maxValue ? widget.maxValue : widget.value;

    // 将初始值转换为滑动条位置
    if (_currentValue <= _leveragePoints[0]) {
      _sliderValue = 0.0;
    } else if (_currentValue >= _leveragePoints.last) {
      _sliderValue = 1.0;
    } else {
      // 找到初始值所在的区间
      int segmentIndex = 0;
      for (int i = 0; i < _leveragePoints.length - 1; i++) {
        if (_currentValue >= _leveragePoints[i] && _currentValue <= _leveragePoints[i + 1]) {
          segmentIndex = i;
          break;
        }
      }

      // 计算在该区间内的进度
      double segmentStart = _leveragePoints[segmentIndex].toDouble();
      double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
      double segmentProgress = (_currentValue - segmentStart) / (segmentEnd - segmentStart);

      // 计算在滑动条上的位置
      _sliderValue = (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
    }
  }

  @override
  void didUpdateWidget(covariant LeverageSeekBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _currentValue = widget.value > widget.maxValue ? widget.maxValue : widget.value;
      // 重新计算 _sliderValue，复制 initState 里的逻辑
      if (_currentValue <= _leveragePoints[0]) {
        _sliderValue = 0.0;
      } else if (_currentValue >= _leveragePoints.last) {
        _sliderValue = 1.0;
      } else {
        int segmentIndex = 0;
        for (int i = 0; i < _leveragePoints.length - 1; i++) {
          if (_currentValue >= _leveragePoints[i] && _currentValue <= _leveragePoints[i + 1]) {
            segmentIndex = i;
            break;
          }
        }
        double segmentStart = _leveragePoints[segmentIndex].toDouble();
        double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
        double segmentProgress = (_currentValue - segmentStart) / (segmentEnd - segmentStart);
        _sliderValue = (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
      }
      setState(() {});
    }
  }

  // 获取当前可拖动的范围（与高亮范围计算保持一致）
  double get _minSliderValue {
    if (widget.minValue <= _leveragePoints[0]) {
      return 0.0;
    } else if (widget.minValue >= _leveragePoints.last) {
      return 1.0;
    } else {
      // 找到 minValue 所在的区间
      int segmentIndex = 0;
      for (int i = 0; i < _leveragePoints.length - 1; i++) {
        if (widget.minValue >= _leveragePoints[i] && widget.minValue <= _leveragePoints[i + 1]) {
          segmentIndex = i;
          break;
        }
      }

      // 计算在该区间内的进度
      double segmentStart = _leveragePoints[segmentIndex].toDouble();
      double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
      double segmentProgress = (widget.minValue - segmentStart) / (segmentEnd - segmentStart);

      // 计算在滑动条上的位置
      return (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
    }
  }

  double get _maxSliderValue {
    if (widget.maxValue <= _leveragePoints[0]) {
      return 0.0;
    } else if (widget.maxValue >= _leveragePoints.last) {
      return 1.0;
    } else {
      // 找到 maxValue 所在的区间
      int segmentIndex = 0;
      for (int i = 0; i < _leveragePoints.length - 1; i++) {
        if (widget.maxValue >= _leveragePoints[i] && widget.maxValue <= _leveragePoints[i + 1]) {
          segmentIndex = i;
          break;
        }
      }

      // 计算在该区间内的进度
      double segmentStart = _leveragePoints[segmentIndex].toDouble();
      double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
      double segmentProgress = (widget.maxValue - segmentStart) / (segmentEnd - segmentStart);

      // 计算在滑动条上的位置
      return (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
    }
  }

  void _onSliderChanged(double value) {
    // 限制拖动范围
    double clampedValue = value.clamp(_minSliderValue, _maxSliderValue);

    // 将 0.0-1.0 的值转换为杠杆值
    int intValue = _convertSliderValueToLeverage(clampedValue);

    setState(() {
      _sliderValue = clampedValue;
      _currentValue = intValue;
    });
    widget.onChanged(_currentValue);
  }

  // 将 0.0-1.0 的滑动条值转换为杠杆值
  int _convertSliderValueToLeverage(double sliderValue) {
    if (sliderValue <= 0.0) {
      return _leveragePoints[0];
    }
    if (sliderValue >= 1.0) {
      return _leveragePoints.last;
    }

    double segmentIndex = sliderValue * (_leveragePoints.length - 1);
    int segment = segmentIndex.floor();
    double segmentProgress = segmentIndex - segment;

    if (segment >= _leveragePoints.length - 1) {
      return _leveragePoints.last;
    }

    double segmentStart = _leveragePoints[segment].toDouble();
    double segmentEnd = _leveragePoints[segment + 1].toDouble();
    double value = segmentStart + (segmentEnd - segmentStart) * segmentProgress;
    return value.round();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 滑动条
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 滑动条轨道
              Container(
                height: 4.w,
                decoration: BoxDecoration(
                  color: context.themeColors.bgTradeSeekBar,
                  borderRadius: BorderRadius.circular(2.w),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2.w),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final totalWidth = constraints.maxWidth;

                      // 计算 maxValue 在滑动条上的位置
                      double maxSliderValue;
                      if (widget.maxValue <= _leveragePoints[0]) {
                        maxSliderValue = 0.0;
                      } else if (widget.maxValue >= _leveragePoints.last) {
                        maxSliderValue = 1.0;
                      } else {
                        // 找到 maxValue 所在的区间
                        int segmentIndex = 0;
                        for (int i = 0; i < _leveragePoints.length - 1; i++) {
                          if (widget.maxValue >= _leveragePoints[i] && widget.maxValue <= _leveragePoints[i + 1]) {
                            segmentIndex = i;
                            break;
                          }
                        }

                        // 计算在该区间内的进度
                        double segmentStart = _leveragePoints[segmentIndex].toDouble();
                        double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
                        double segmentProgress = (widget.maxValue - segmentStart) / (segmentEnd - segmentStart);

                        // 计算在滑动条上的位置
                        maxSliderValue = (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
                      }

                      // 计算 minValue 在滑动条上的位置
                      double minSliderValue;
                      if (widget.minValue <= _leveragePoints[0]) {
                        minSliderValue = 0.0;
                      } else if (widget.minValue >= _leveragePoints.last) {
                        minSliderValue = 1.0;
                      } else {
                        // 找到 minValue 所在的区间
                        int segmentIndex = 0;
                        for (int i = 0; i < _leveragePoints.length - 1; i++) {
                          if (widget.minValue >= _leveragePoints[i] && widget.minValue <= _leveragePoints[i + 1]) {
                            segmentIndex = i;
                            break;
                          }
                        }

                        // 计算在该区间内的进度
                        double segmentStart = _leveragePoints[segmentIndex].toDouble();
                        double segmentEnd = _leveragePoints[segmentIndex + 1].toDouble();
                        double segmentProgress = (widget.minValue - segmentStart) / (segmentEnd - segmentStart);

                        // 计算在滑动条上的位置
                        minSliderValue = (segmentIndex + segmentProgress) / (_leveragePoints.length - 1.0);
                      }

                      return Stack(
                        children: [
                          // 整个滑动条背景（灰色）
                          Container(
                            width: totalWidth,
                            color: context.themeColors.bgTradeSeekBar,
                          ),
                          // 可拖动范围的高亮背景（主色）
                          Positioned(
                            left: totalWidth * minSliderValue,
                            right: totalWidth * (1 - maxSliderValue),
                            top: 0,
                            bottom: 0,
                            child: Container(
                              color: context.themeColors.bgTradeSeekBar,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              // 滑动条
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: context.themeColors.bgTradeSeekBar,
                  inactiveTrackColor: Colors.transparent,
                  thumbColor: context.themeColors.tradeSeekBarPoint,
                  trackHeight: 4.w,
                  padding: EdgeInsets.zero,
                  thumbSize: WidgetStateProperty.all(Size(16.w, 16.w)),
                  overlayShape: RoundSliderOverlayShape(overlayRadius: 8.w),
                ),
                child: Slider(
                  min: 0.0,
                  max: 1.0,
                  divisions: 100, // 使用100个divisions来保证平滑滑动
                  value: _sliderValue.clamp(_minSliderValue, _maxSliderValue),
                  onChanged: _onSliderChanged,
                ),
              ),
              // 指示点
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final barWidth = constraints.maxWidth;
                    return Stack(
                      children: List.generate(_leveragePoints.length, (index) {
                        final left = barWidth * index / (_leveragePoints.length - 1) - 1.5.w;
                        return Positioned(
                          left: left,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: Container(
                              width: 3.w,
                              height: 3.w,
                              decoration: BoxDecoration(
                                color: context.themeColors.tradeSeekBarPoint,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.w),
        // 指示点标签
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SizedBox(
            height: 20.w,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barWidth = constraints.maxWidth;
                return Stack(
                  children: List.generate(_leveragePoints.length, (index) {
                    double left;
                    if (index == 0) {
                      // 第一个文字，左边贴在widget最左边
                      left = 0;
                    } else if (index == _leveragePoints.length - 1) {
                      // 最后一个文字，右边贴在widget最右边
                      left = barWidth - 40; // 40是文字宽度
                    } else {
                      // 中间文字，与indicator点居中对齐
                      left = barWidth * index / (_leveragePoints.length - 1) - 20;
                    }
                    return Positioned(
                      left: left,
                      child: SizedBox(
                        width: 40,
                        child: index == 0
                            ? Align(
                                alignment: Alignment.centerLeft,
                                child: "${_leveragePoints[index]}x".toText(
                                  context.themeColors.tradeSeekBarPointText,
                                  12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            : index == _leveragePoints.length - 1
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: "${_leveragePoints[index]}x".toText(
                                      context.themeColors.tradeSeekBarPointText,
                                      12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )
                                : Center(
                                    child: "${_leveragePoints[index]}x".toText(
                                      context.themeColors.tradeSeekBarPointText,
                                      12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
