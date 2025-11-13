import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class UiAlertDialog {
  UiAlertDialog._();

  static void show({
    BuildContext? context,
    String? title,
    String? content,
    Widget? wContent,
    String? butCancel,
    String? butDone,
    VoidCallback? onCancel,
    VoidCallback? onDone,
    VoidCallback? onClose,
    bool? isRow = false,
    bool? isClose = false,
    double? height,
  }) {
    showDialog(
      context: context ?? BuildContextService.navigatorKey.currentContext!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.all(24.w),
        content: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.w),
                color: context.themeColors.background,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null)
                    UiText.text(
                      title,
                      context.colorScheme.onPrimary,
                      16.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  if (content != null) ...[
                    if (title != null) UiSizeBox.gapVertical(16.w),
                    UiText.text(
                      content,
                      context.colorScheme.onPrimary,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      maxLines: 10,
                      height: 1.3,
                    ),
                    if (butCancel != null || butDone != null) UiSizeBox.gapVertical(24.w),
                  ],
                  if (wContent != null) wContent,
                  if (isRow == true && butCancel != null && butDone != null)
                    Row(
                      children: [
                        Expanded(
                          child: UiButton.btnOfStyle2(
                            context,
                            title: butCancel,
                            backgroundColor: ColorName.ff242424,
                            onPressed: () {
                              disLoading(context: context);
                              onCancel?.call();
                            },
                          ),
                        ),
                        UiSizeBox.gapHorizontal(12.w),
                        Expanded(
                          child: UiButton.btnOfStyle1(
                            context,
                            title: butDone,
                            onPressed: () {
                              if (onDone != null) {
                                onDone.call();
                              } else {
                                disLoading(context: context);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  if (isRow == false && butCancel != null) ...[
                    UiButton.btnOfStyle2(
                      context,
                      title: butCancel,
                      backgroundColor: ColorName.ff242424,
                      onPressed: () {
                        disLoading(context: context);
                        onCancel?.call();
                      },
                    ),
                    if (butDone != null) UiSizeBox.gapVertical(12.w),
                  ],
                  if (isRow == false && butDone != null)
                    UiButton.btnOfStyle1(
                      context,
                      title: butDone,
                      onPressed: () {
                        if (onDone != null) {
                          onDone.call();
                        } else {
                          disLoading(context: context);
                        }
                      },
                    ),
                ],
              ),
            ),
            if (isClose == true)
              Container(
                padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: onClose ?? () => disLoading(context: context),
                      child: Assets.images_icons_ic_close.svg(
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  static void disLoading({BuildContext? context}) {
    (context ?? BuildContextService.navigatorKey.currentContext)?.pop();
  }
}
