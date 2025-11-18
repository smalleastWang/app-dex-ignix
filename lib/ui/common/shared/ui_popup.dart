import 'dart:async';

import 'package:ignix/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef PopupMenuCallback = void Function(String value);

enum PopupPosition {
  auto, // 自动选择位置（原有逻辑）
  above, // 强制显示在上方
  below, // 强制显示在下方
}

class UiPopup {
  UiPopup._();

  static OverlayEntry? _entry;
  static Completer? _completer;

  static Future<T?> show<T>({
    required BuildContext context,
    required GlobalKey targetKey,
    required Widget child,
    double? offset,
    double? width,
    double? height,
    PopupPosition position = PopupPosition.auto,
  }) {
    dismiss();
    _completer = Completer<T?>();

    final RenderBox renderBox = targetKey.currentContext!.findRenderObject() as RenderBox;
    final Size targetSize = renderBox.size;
    final Offset targetPosition = renderBox.localToGlobal(Offset.zero);

    final screenWidth = context.screenWidth;
    final screenHeight = context.screenHeight;

    final double popupWidth = width ?? targetSize.width;
    final double estimatedChildHeight = height ?? targetSize.height * 2;

    // 计算下方可用空间
    final double spaceBelow = screenHeight - (targetPosition.dy + targetSize.height);
    // 计算上方可用空间
    final double spaceAbove = targetPosition.dy;

    // 判断是否应该显示在上方
    bool showAbove = false;
    final double requiredHeight = height ?? estimatedChildHeight;
    final double minOffset = offset ?? 0;

    // 添加安全边距，确保弹出框不会贴着屏幕边缘
    final double safeMargin = 40.w;

    switch (position) {
      case PopupPosition.above:
        // 强制显示在上方
        showAbove = true;
        break;
      case PopupPosition.below:
        // 强制显示在下方
        showAbove = false;
        break;
      case PopupPosition.auto:
        // 自动选择位置（原有逻辑）
        if (spaceBelow < requiredHeight + minOffset + safeMargin) {
          // 下方空间不够，检查上方是否有足够空间
          if (spaceAbove >= requiredHeight + minOffset + safeMargin) {
            showAbove = true;
          } else {
            // 上下都不够，选择空间更大的一方
            showAbove = spaceAbove > spaceBelow;
          }
        }
        break;
    }

    double left = targetPosition.dx + targetSize.width / 2 - popupWidth / 2;

    final minSpace = 8.w;
    if (left < minSpace) left = minSpace;
    if (left + popupWidth > screenWidth - minSpace) left = screenWidth - popupWidth - minSpace;

    // 计算实际可用的最大高度（只在没有明确指定高度时使用）
    double? maxHeight;
    if (height == null) {
      if (showAbove) {
        maxHeight = spaceAbove - minOffset - minSpace;
      } else {
        maxHeight = spaceBelow - minOffset - minSpace;
      }
      // 确保最大高度至少为一个合理值
      if (maxHeight < 50.w) {
        maxHeight = null; // 如果空间太小，不限制高度，让内容自然显示
      }
    }

    _entry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              completeAndDismiss(null);
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.transparent,
            ),
          ),
          Positioned(
            left: left,
            top: showAbove
                ? targetPosition.dy - requiredHeight - minOffset
                : targetPosition.dy + targetSize.height + minOffset,
            child: Material(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              color: Colors.transparent,
              child: GestureDetector(
                onTap: () {},
                behavior: HitTestBehavior.opaque,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: popupWidth,
                    maxHeight: maxHeight ?? double.infinity,
                  ),
                  child: IntrinsicHeight(
                    child: SizedBox(
                      width: popupWidth,
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_entry!);

    return _completer!.future as Future<T?>;
  }

  static void dismiss() {
    _entry?.remove();
    _entry = null;
  }

  static void completeAndDismiss(value) {
    if (_completer?.isCompleted == false) {
      _completer?.complete(value);
    }
    dismiss();
  }

  static bool get isShowing => _entry != null;
}
