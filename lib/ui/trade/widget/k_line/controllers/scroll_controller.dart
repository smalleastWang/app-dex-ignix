import 'dart:math' as math;

import 'package:ignix/core/extensions/double_ext.dart';
import 'package:flutter/material.dart';

// 速度点数据结构
class _VelocityPoint {
  final double velocity;
  final DateTime time;
  final double deltaX;

  _VelocityPoint(this.velocity, this.time, this.deltaX);
}

/// 滚动控制器类
class KLineScrollController {
  KLineScrollController({
    required this.onScrollUpdate,
    required this.vsync,
  }) : _inertiaAnimationController = AnimationController(
          duration: const Duration(milliseconds: 2000),
          vsync: vsync,
        ) {
    _setupInertiaAnimationListener();
  }

  final VoidCallback onScrollUpdate;
  final TickerProvider vsync;
  late final AnimationController _inertiaAnimationController;

  // 滚动状态
  double _currentScrollOffset = 0.0;
  bool _userHasScrolled = false;

  // 惯性滚动相关变量 - 优化参数
  Animation<double>? _inertiaAnimation;
  VoidCallback? _inertiaAnimationListener;
  DateTime? _lastDragTime;
  List<_VelocityPoint> _velocityBuffer = [];
  static const int _velocityBufferSize = 8; // 增加缓冲区大小
  static const double _minInertiaVelocity = 20.0; // 降低最小速度阈值
  static const double _inertiaFriction = 1.2; // 提高惯性距离系数
  static const double _maxInertiaDistance = 2000.0; // 最大惯性距离

  // Getters
  double get currentScrollOffset => _currentScrollOffset;

  bool get userHasScrolled => _userHasScrolled;

  bool get isInertiaScrolling => _inertiaAnimationController.isAnimating;

  /// 设置惯性滚动动画监听器
  void _setupInertiaAnimationListener() {
    _inertiaAnimationController.addStatusListener((status) {
      debugPrint('惯性滚动动画状态变化: $status, isAnimating=${_inertiaAnimationController.isAnimating}');

      if (status == AnimationStatus.completed || status == AnimationStatus.dismissed) {
        if (_inertiaAnimation != null) {
          debugPrint('动画结束，清理资源');
          _inertiaAnimation = null;
          _inertiaAnimationListener = null;
          resetVelocityTracking();
        }
      }
    });
  }

  /// 记录拖拽速度 - 优化版本
  void recordVelocity(double deltaX, DateTime currentTime) {
    if (_lastDragTime != null) {
      final duration = currentTime.difference(_lastDragTime!);

      // 扩大有效时间窗口，更好地捕获快速滑动
      if (duration.inMilliseconds >= 3 && duration.inMilliseconds < 150) {
        final velocity = deltaX / duration.inMilliseconds * 1000;

        // 放宽速度范围，更好地处理各种滑动速度
        if (velocity.abs() > 5 && velocity.abs() < 20000) {
          final velocityPoint = _VelocityPoint(velocity, currentTime, deltaX);
          _velocityBuffer.add(velocityPoint);

          debugPrint('记录速度: ${velocity.toStringAsFixed(2)} px/s, deltaX: ${deltaX.toStringAsFixed(2)}');

          if (_velocityBuffer.length > _velocityBufferSize) {
            _velocityBuffer.removeAt(0);
          }
        }
      }
    }
    _lastDragTime = currentTime;
  }

  /// 计算平均速度 - 智能算法
  double _calculateAverageVelocity() {
    if (_velocityBuffer.isEmpty) return 0.0;

    final DateTime now = DateTime.now();

    // 过滤掉过旧的速度数据（超过200ms的数据权重降低）
    final List<_VelocityPoint> recentPoints =
        _velocityBuffer.where((point) => now.difference(point.time).inMilliseconds < 300).toList();

    if (recentPoints.isEmpty) return 0.0;

    double weightedSum = 0.0;
    double totalWeight = 0.0;

    // 使用时间加权和幅度加权的混合算法
    for (int i = 0; i < recentPoints.length; i++) {
      final point = recentPoints[i];
      final age = now.difference(point.time).inMilliseconds;

      // 时间权重：越新的数据权重越高
      final timeWeight = math.max(0.1, 1.0 - age / 300.0);

      // 位置权重：越靠近最后的数据权重越高
      final positionWeight = (i + 1).toDouble() / recentPoints.length;

      // 幅度权重：适当提高大幅度移动的权重
      final magnitudeBoost = math.min(2.0, 1.0 + point.deltaX.abs() / 50.0);

      final finalWeight = timeWeight * positionWeight * magnitudeBoost;

      weightedSum += point.velocity * finalWeight;
      totalWeight += finalWeight;
    }

    final averageVelocity = totalWeight > 0 ? weightedSum / totalWeight : 0.0;

    debugPrint('智能速度计算: ${recentPoints.length}个样本 -> ${averageVelocity.toStringAsFixed(2)} px/s');

    return averageVelocity;
  }

  /// 停止惯性滚动动画
  void stopInertiaScroll() {
    debugPrint('=== 停止惯性滚动 ===');

    if (!_inertiaAnimationController.isAnimating && _inertiaAnimation == null) {
      debugPrint('没有活动的惯性滚动，跳过停止');
      return;
    }

    final animation = _inertiaAnimation;
    final listener = _inertiaAnimationListener;

    _inertiaAnimation = null;
    _inertiaAnimationListener = null;

    if (_inertiaAnimationController.isAnimating) {
      try {
        _inertiaAnimationController.stop();
      } catch (e) {
        debugPrint('停止动画控制器时出现异常: $e');
      }
    }

    if (animation != null && listener != null) {
      try {
        animation.removeListener(listener);
      } catch (e) {
        debugPrint('清理监听器时出现异常: $e');
      }
    }

    try {
      _inertiaAnimationController.reset();
    } catch (e) {
      debugPrint('重置控制器时出现异常: $e');
    }

    debugPrint('===================');
  }

  /// 启动惯性滚动 - 优化版本
  void startInertiaScroll(double maxScrollExtent) {
    final velocity = _calculateAverageVelocity();
    debugPrint('惯性滚动: 速度=${velocity.toStringAsFixed(2)} px/s');

    if (velocity.abs() < _minInertiaVelocity) {
      debugPrint('速度太小，不启动惯性: ${velocity.abs()} < $_minInertiaVelocity');
      return;
    }

    final currentOffset = _currentScrollOffset;
    final double velocitySign = velocity.sign;
    final double absVelocity = velocity.abs();

    // 更智能的惯性距离计算
    double inertiaDistance;

    if (absVelocity < 100) {
      // 低速：线性响应
      inertiaDistance = absVelocity * _inertiaFriction * 0.8;
    } else if (absVelocity < 300) {
      // 中速：增强响应
      inertiaDistance = absVelocity * _inertiaFriction * 1.2;
    } else if (absVelocity < 800) {
      // 高速：显著增强
      inertiaDistance = absVelocity * _inertiaFriction * 1.8;
    } else {
      // 超高速：最大响应但限制上限
      inertiaDistance = math.min(_maxInertiaDistance, absVelocity * _inertiaFriction * 2.2);
    }

    final double targetOffset = (currentOffset - velocitySign * inertiaDistance).safeClamp(0.0, maxScrollExtent);

    debugPrint('惯性滚动: 距离=${inertiaDistance.toStringAsFixed(2)}, 目标=${targetOffset.toStringAsFixed(2)}');

    // 降低最小滚动距离要求
    if ((targetOffset - currentOffset).abs() < 2.0) {
      debugPrint('滚动距离太小，不启动惯性: ${(targetOffset - currentOffset).abs()}');
      return;
    }

    // 根据速度选择合适的动画曲线和时长
    Curve curve;
    Duration duration;

    if (absVelocity < 200) {
      curve = Curves.fastOutSlowIn;
      duration = const Duration(milliseconds: 800);
    } else if (absVelocity < 600) {
      curve = Curves.decelerate;
      duration = const Duration(milliseconds: 1200);
    } else {
      curve = Curves.fastLinearToSlowEaseIn;
      duration = const Duration(milliseconds: 1800);
    }

    // 重新设置动画控制器的持续时间
    _inertiaAnimationController.duration = duration;

    final curvedAnimation = CurvedAnimation(parent: _inertiaAnimationController, curve: curve);
    _inertiaAnimation = Tween<double>(begin: currentOffset, end: targetOffset).animate(curvedAnimation);

    _inertiaAnimationListener = () {
      if (_inertiaAnimation != null && _inertiaAnimationController.isAnimating) {
        try {
          _currentScrollOffset = _inertiaAnimation!.value;
          onScrollUpdate();
        } catch (e) {
          debugPrint('动画监听器中发生异常: $e');
        }
      }
    };

    try {
      _inertiaAnimation!.addListener(_inertiaAnimationListener!);
    } catch (e) {
      debugPrint('添加动画监听器时发生异常: $e');
      return;
    }

    _inertiaAnimationController.reset();
    _inertiaAnimationController.forward();

    debugPrint('✅ 惯性滚动已启动 - 时长: ${duration.inMilliseconds}ms, 曲线: $curve');
  }

  /// 重置速度缓冲区
  void resetVelocityTracking() {
    if (_velocityBuffer.isNotEmpty) {
      debugPrint('重置速度追踪: ${_velocityBuffer.length}个样本');
    }
    _velocityBuffer.clear();
    _lastDragTime = null;
  }

  /// 为连续滑动保留部分速度信息 - 优化版本
  void preserveVelocityForContinuousSwipe() {
    if (_velocityBuffer.isNotEmpty) {
      // 保留最近的2个高质量速度样本
      final recentPoints = _velocityBuffer.reversed.take(2).toList();
      if (recentPoints.isNotEmpty) {
        final double avgVelocity = recentPoints.map((p) => p.velocity).reduce((a, b) => a + b) / recentPoints.length;

        debugPrint('保留连续滑动速度: ${avgVelocity.toStringAsFixed(2)} px/s');

        _velocityBuffer.clear();
        final now = DateTime.now();
        _velocityBuffer.add(_VelocityPoint(avgVelocity * 0.6, now, avgVelocity * 0.01)); // 保留60%的速度
      }
    } else {
      resetVelocityTracking();
    }
    _lastDragTime = null;
  }

  /// 处理拖拽位移
  void handleDragDelta(double deltaX, double maxScrollExtent) {
    final DateTime now = DateTime.now();

    // 检测快速滑动并给予速度奖励
    if (_lastDragTime != null) {
      final duration = now.difference(_lastDragTime!);
      if (duration.inMilliseconds > 0 && duration.inMilliseconds < 50) {
        final instantSpeed = deltaX.abs() / duration.inMilliseconds * 1000;

        // 对于快速但短距离的滑动，给予额外的速度奖励
        if (instantSpeed > 500 && deltaX.abs() < 20) {
          final enhancedDeltaX = deltaX * 1.3; // 30%的速度增强
          debugPrint('快速短距离滑动增强: 原始=${deltaX.toStringAsFixed(2)}, 增强后=${enhancedDeltaX.toStringAsFixed(2)}');
          recordVelocity(enhancedDeltaX, now);
        } else {
          recordVelocity(deltaX, now);
        }
      } else {
        recordVelocity(deltaX, now);
      }
    } else {
      recordVelocity(deltaX, now);
    }

    final double newOffset = _currentScrollOffset - deltaX;
    final double clampedOffset = newOffset.safeClamp(0.0, maxScrollExtent);

    _currentScrollOffset = clampedOffset;
    _userHasScrolled = true;

    onScrollUpdate();
  }

  /// 滚动到最新位置
  void scrollToLatest({
    required int dataLength,
    required double viewportWidth,
    required double candleWidth,
    required double candleSpacing,
    required double padding,
  }) {
    if (dataLength == 0) return;

    final double targetPositionFromLeft = viewportWidth * 0.75;
    final double candleFullWidth = candleWidth + candleSpacing;
    final double latestCandleAbsoluteX = (dataLength - 1) * candleFullWidth + candleWidth / 2 + padding;
    final double targetScrollOffset = latestCandleAbsoluteX - targetPositionFromLeft;

    final double maxScrollExtent = _calculateMaxScrollExtent(
      dataLength: dataLength,
      candleWidth: candleWidth,
      candleSpacing: candleSpacing,
      viewportWidth: viewportWidth,
    );

    _currentScrollOffset = math.min(targetScrollOffset, maxScrollExtent);
    _currentScrollOffset = math.max(_currentScrollOffset, 0.0);

    _userHasScrolled = false;
    onScrollUpdate();
  }

  /// 检查当前滚动位置是否接近最新K线位置
  bool isNearLatestPosition({
    required int dataLength,
    required double viewportWidth,
    required double candleWidth,
    required double candleSpacing,
    required double padding,
  }) {
    if (dataLength == 0) return true;

    final double targetPositionFromLeft = viewportWidth * 0.75;
    final double candleFullWidth = candleWidth + candleSpacing;
    final double latestCandleAbsoluteX = (dataLength - 1) * candleFullWidth + candleWidth / 2 + padding;
    final double targetScrollOffset = latestCandleAbsoluteX - targetPositionFromLeft;

    final double maxScrollExtent = _calculateMaxScrollExtent(
      dataLength: dataLength,
      candleWidth: candleWidth,
      candleSpacing: candleSpacing,
      viewportWidth: viewportWidth,
    );

    final double idealOffset = math.min(targetScrollOffset, maxScrollExtent);
    final double clampedIdealOffset = math.max(idealOffset, 0.0);
    final double tolerance = candleFullWidth * 2;

    return (_currentScrollOffset - clampedIdealOffset).abs() < tolerance;
  }

  /// 计算最大滚动范围
  double _calculateMaxScrollExtent({
    required int dataLength,
    required double candleWidth,
    required double candleSpacing,
    required double viewportWidth,
  }) {
    if (dataLength == 0) return 0.0;

    final double totalWidth = dataLength * (candleWidth + candleSpacing);
    final double maxExtent = math.max(0.0, totalWidth - viewportWidth);

    return maxExtent;
  }

  /// 更新滚动偏移
  void updateScrollOffset(double offset) {
    _currentScrollOffset = offset;
  }

  /// 重置用户滚动标记
  void resetUserScrolled() {
    _userHasScrolled = false;
  }

  /// 标记用户已滚动
  void markUserScrolled() {
    _userHasScrolled = true;
  }

  /// 释放资源
  void dispose() {
    try {
      stopInertiaScroll();
    } catch (e) {
      debugPrint('dispose中停止惯性滚动时出现异常: $e');
    }

    try {
      _inertiaAnimationController.dispose();
    } catch (e) {
      debugPrint('dispose中清理惯性动画控制器时出现异常: $e');
    }
  }
}
