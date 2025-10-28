import 'dart:async';

import 'package:flutter/material.dart';

/// 手势管理Mixin
mixin GestureMixin<T extends StatefulWidget> on State<T>, TickerProviderStateMixin<T> {
  // 手势状态跟踪
  DateTime? gestureStartTime;
  bool hasMoved = false;
  bool longPressTriggered = false;
  Timer? longPressTimer;
  bool wasMultiFingerGesture = false;
  Timer? stateCleanupTimer;

  // 新增：更强的状态保护机制
  bool isInMultiFingerSession = false;
  DateTime? lastMultiFingerTime;
  static const Duration multiFingerCooldown = Duration(milliseconds: 300);

  // 新增：防止异常手势序列
  bool expectingMultiFingerStart = false;

  // 拖拽相关变量
  Offset? lastDragPosition;

  // 累积移动距离（用于判断手势方向）
  double accumulatedDx = 0.0;
  double accumulatedDy = 0.0;

  // 缩放相关变量
  bool isScaling = false;
  double scaleStartValue = 1.0;
  double initialCandleWidth = 8.0;
  double initialCandleSpacing = 2.0;
  DateTime? lastScaleEndTime;

  // 拖拽状态
  bool isDragging = false;
  bool isVerticalDrag = false;

  // 手势识别器构建抽象方法
  Map<Type, GestureRecognizerFactory> buildGestureRecognizers();

  /// 手势开始处理
  void handleUnifiedGestureStart(ScaleStartDetails details) {
    final DateTime now = DateTime.now();

    // 检查是否在缩放结束后的严格冷却期内
    if (lastScaleEndTime != null) {
      final Duration sinceScaleEnd = now.difference(lastScaleEndTime!);
      if (sinceScaleEnd < const Duration(milliseconds: 200)) {
        debugPrint('缩放结束严格冷却期内，忽略所有手势: ${sinceScaleEnd.inMilliseconds}ms');
        return;
      }
    }

    debugPrint('手势开始: 指针=${details.pointerCount}');

    // 检查是否在多指操作冷却期内
    if (lastMultiFingerTime != null) {
      final Duration sinceLastMultiFinger = now.difference(lastMultiFingerTime!);
      if (sinceLastMultiFinger < multiFingerCooldown) {
        if (details.pointerCount == 1) {
          longPressTimer?.cancel();
          return;
        }
      }
    }

    // 记录手势开始时间
    gestureStartTime = now;
    hasMoved = false;
    longPressTriggered = false;
    wasMultiFingerGesture = false;
    lastDragPosition = convertGlobalToLocal(details.focalPoint);

    // 重置累积移动距离
    accumulatedDx = 0.0;
    accumulatedDy = 0.0;

    // 取消之前的计时器
    longPressTimer?.cancel();
    stateCleanupTimer?.cancel();

    if (details.pointerCount == 1) {
      // 单指手势
      isDragging = false;
      isScaling = false;
      isVerticalDrag = false;
      isInMultiFingerSession = false;
    } else if (details.pointerCount >= 2) {
      // 多指手势
      wasMultiFingerGesture = true;
      isInMultiFingerSession = true;
      lastMultiFingerTime = now;
      expectingMultiFingerStart = false;

      // 立即取消长按计时器
      longPressTimer?.cancel();

      enterScaleModeFromStart(details);
    }

    if (mounted) setState(() {});
  }

  /// 手势更新处理
  void handleUnifiedGestureUpdate(ScaleUpdateDetails details) {
    if (gestureStartTime == null || lastDragPosition == null) return;

    final Offset currentPosition = convertGlobalToLocal(details.focalPoint);
    final Offset delta = currentPosition - lastDragPosition!;

    // 优化移动判断逻辑，对快速滑动更敏感
    final double moveThreshold = 3.0; // 降低阈值从8.0到3.0
    final double totalMovement = delta.dx.abs() + delta.dy.abs();

    if (!hasMoved && totalMovement > moveThreshold) {
      hasMoved = true;
      longPressTimer?.cancel();
      debugPrint(
          '检测到移动: 总移动距离=${totalMovement.toStringAsFixed(1)}, dx=${delta.dx.toStringAsFixed(1)}, dy=${delta.dy.toStringAsFixed(1)}');
    }

    if (details.pointerCount == 1) {
      handleSingleFingerGesture(details, delta, currentPosition);
    } else if (details.pointerCount >= 2) {
      if (!wasMultiFingerGesture) {
        isInMultiFingerSession = true;
        lastMultiFingerTime = DateTime.now();
      }
      wasMultiFingerGesture = true;
      handleMultiFingerGesture(details, currentPosition);
      longPressTimer?.cancel();
    }

    lastDragPosition = currentPosition;
  }

  /// 手势结束处理
  void handleUnifiedGestureEnd(ScaleEndDetails details) {
    final DateTime now = DateTime.now();
    debugPrint('=== 手势结束处理 ===');

    // 取消长按计时器
    longPressTimer?.cancel();

    // 重置累积移动距离
    accumulatedDx = 0.0;
    accumulatedDy = 0.0;

    // 保存当前状态用于检查
    final bool wasScaling = isScaling;
    final bool wasDragging = isDragging;
    final bool wasVerticalDrag = isVerticalDrag;
    final bool wasMultiFinger = wasMultiFingerGesture;
    final bool isInMultiFingerSessionLocal = isInMultiFingerSession;

    // 检测异常手势序列
    if (details.pointerCount >= 2 && !wasMultiFinger && !isInMultiFingerSessionLocal) {
      debugPrint('检测到异常手势序列');
      expectingMultiFingerStart = true;
      lastMultiFingerTime = now;
      cleanupGestureState();
      return;
    }

    // 如果在多指会话中，直接跳过单击检测
    if (isInMultiFingerSessionLocal) {
      debugPrint('处理多指会话结束');
      if (wasScaling) {
        cleanupScaleState();
      }
      lastMultiFingerTime = now;
      scheduleDelayedStateCleanup();
      return;
    }

    // 检查单击或拖拽结束
    if (gestureStartTime != null &&
        !longPressTriggered &&
        !wasScaling &&
        !wasMultiFinger &&
        !isInMultiFingerSessionLocal &&
        details.pointerCount == 0) {
      final Duration duration = now.difference(gestureStartTime!);

      // 单击检测
      if (!hasMoved &&
          !wasDragging &&
          !wasVerticalDrag &&
          duration.inMilliseconds < 1000 &&
          duration.inMilliseconds > 20) {
        debugPrint('✅ 检测到普通单击手势');
        if (lastDragPosition != null) {
          handleQuickTap(lastDragPosition!);
        }
      }
    }

    // 状态清理
    if (wasMultiFinger || isInMultiFingerSessionLocal) {
      if (wasScaling) {
        cleanupScaleState();
      }
      scheduleDelayedStateCleanup();
    } else {
      // 如果是水平拖拽结束，启动惯性滚动
      if (wasDragging && !wasVerticalDrag) {
        startInertiaScroll();
      }
      cleanupGestureState();
    }

    debugPrint('==================');
  }

  /// 处理直接单击事件
  void handleDirectTap(Offset position) {
    debugPrint('=== 直接处理单击 ===');

    final DateTime now = DateTime.now();

    // 检查冷却期
    if (lastScaleEndTime != null) {
      final Duration sinceScaleEnd = now.difference(lastScaleEndTime!);
      if (sinceScaleEnd < const Duration(milliseconds: 100)) {
        debugPrint('在缩放结束冷却期内，跳过单击处理');
        return;
      }
    }

    if (lastMultiFingerTime != null) {
      final Duration sinceLastMultiFinger = now.difference(lastMultiFingerTime!);
      if (sinceLastMultiFinger < const Duration(milliseconds: 100)) {
        debugPrint('在多指手势冷却期内，跳过单击处理');
        return;
      }
    }

    // 如果当前有惯性滚动，停止滚动
    if (isInertiaScrolling()) {
      debugPrint('停止惯性滚动');
      stopInertiaScroll();
      return;
    }

    // 处理单击逻辑
    onTapHandled(position);
    debugPrint('==================');
  }

  /// 安排延迟状态清理
  void scheduleDelayedStateCleanup() {
    debugPrint('=== 安排延迟状态清理 ===');

    stateCleanupTimer?.cancel();

    stateCleanupTimer = Timer(const Duration(milliseconds: 250), () {
      if (gestureStartTime != null) {
        debugPrint('检测到新手势正在进行，跳过延迟清理');
        return;
      }

      if (lastScaleEndTime != null) {
        final Duration sinceScaleEnd = DateTime.now().difference(lastScaleEndTime!);
        if (sinceScaleEnd < const Duration(milliseconds: 200)) {
          debugPrint('仍在缩放冷却期内，跳过延迟清理: ${sinceScaleEnd.inMilliseconds}ms');
          return;
        }
      }

      debugPrint('=== 延迟状态清理执行 ===');
      cleanupGestureState();
      debugPrint('延迟清理完成');
    });

    debugPrint('延迟清理计时器已启动（250ms）');
  }

  /// 清理手势状态
  void cleanupGestureState() {
    debugPrint('=== 清理手势状态 ===');

    final bool wasScaling = isScaling;

    isScaling = false;
    isDragging = false;
    isVerticalDrag = false;

    if (!isInertiaScrolling()) {
      resetVelocityTracking();
    }

    lastDragPosition = null;
    gestureStartTime = null;
    hasMoved = false;
    longPressTriggered = false;
    wasMultiFingerGesture = false;
    isInMultiFingerSession = false;
    expectingMultiFingerStart = false;
    stateCleanupTimer?.cancel();
    stateCleanupTimer = null;

    // 重置累积移动距离
    accumulatedDx = 0.0;
    accumulatedDy = 0.0;

    // 重置缩放相关状态
    scaleStartValue = 1.0;
    initialCandleWidth = getCurrentCandleWidth();
    initialCandleSpacing = getCurrentCandleSpacing();

    if (wasScaling && mounted) {
      setState(() {});
    }

    debugPrint('清理完成');
  }

  /// 专门清理缩放状态
  void cleanupScaleState() {
    debugPrint('=== 清理缩放状态 ===');

    final bool wasScaling = isScaling;

    isScaling = false;
    scaleStartValue = 1.0;
    initialCandleWidth = getCurrentCandleWidth();
    initialCandleSpacing = getCurrentCandleSpacing();

    isInMultiFingerSession = false;
    wasMultiFingerGesture = false;

    lastScaleEndTime = DateTime.now();

    stateCleanupTimer?.cancel();
    stateCleanupTimer = null;

    gestureStartTime = null;

    if (wasScaling && mounted) {
      setState(() {});
    }

    debugPrint('缩放状态清理完成');
  }

  @override
  void dispose() {
    longPressTimer?.cancel();
    stateCleanupTimer?.cancel();
    super.dispose();
  }

  // 抽象方法，需要在使用Mixin的类中实现
  Offset convertGlobalToLocal(Offset globalPosition);

  void handleSingleFingerGesture(ScaleUpdateDetails details, Offset delta, Offset currentPosition);

  void handleMultiFingerGesture(ScaleUpdateDetails details, Offset currentPosition);

  void enterScaleModeFromStart(ScaleStartDetails details);

  void handleQuickTap(Offset position);

  void onTapHandled(Offset position);

  void startInertiaScroll();

  void stopInertiaScroll();

  bool isInertiaScrolling();

  void resetVelocityTracking();

  double getCurrentCandleWidth();

  double getCurrentCandleSpacing();
}
