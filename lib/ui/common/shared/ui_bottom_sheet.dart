import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/ui/common/shared/ui_popup.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiBottomSheet {
  UiBottomSheet._();

  static Future<T?> showBottomSheet<T>({
    required BuildContext context,
    String? title,
    required Widget child,
    double maxHeightFactor = 0.7,
    double? fixedHeight,
    bool isUnfocus = true,
  }) {
    return showModalBottomSheet<T?>(
      isDismissible: true,
      enableDrag: true,
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: context.themeColors.background,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      builder: (context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;

          if (UiPopup.isShowing) {
            UiPopup.dismiss();
            return;
          }

          Navigator.of(context).pop();
        },
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (event) {
            if (isUnfocus) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Material(
            color: context.themeColors.background,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.w),
              topRight: Radius.circular(20.w),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + MediaQuery.of(context).padding.bottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: context.screenWidth,
                  maxHeight: fixedHeight ?? context.screenHeight * maxHeightFactor,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    UiSizeBox.gapVertical(5.w),
                    Container(
                      decoration: BoxDecoration(
                        color: context.themeColors.bottomSheetDragHandle,
                        borderRadius: BorderRadius.all(Radius.circular(100.w)),
                      ),
                      height: 5.w,
                      width: 36.w,
                    ),
                    UiSizeBox.gapVertical(10.w),
                    if (title.isNotEmpty()) ...[
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: title!.toText2(context.ts.bottomSheetTitle.sp16.w600.style),
                      ),
                      UiSizeBox.gapVertical(14.w),
                    ],
                    Flexible(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(bottom: 24.w),
                        child: child,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
