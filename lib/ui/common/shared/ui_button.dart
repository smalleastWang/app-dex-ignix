import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiButton {
  UiButton._();

  static Widget btnOfStyle1(
    BuildContext context, {
    required String title,
    VoidCallback? onPressed,
    double? width,
    double? height,
    Color? fontColor,
    double? fontSize,
    FontWeight? fontWeight,
    Color? backgroundColor,
  }) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 36.w,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
        ),
        child: UiText.text2(
          title,
          color: fontColor,
          fontSize: fontSize ?? 14.sp,
          fontWeight: fontWeight ?? FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  static Widget btnOfStyle2(
    BuildContext context, {
    required String title,
    VoidCallback? onPressed,
    double? height,
    Color? fontColor,
    double? fontSize,
    FontWeight? fontWeight,
    Color? backgroundColor,
  }) {
    return SizedBox(
      width: double.infinity,
      height: height ?? 36.w,
      child: OutlinedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? context.themeColors.background,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
        ),
        child: UiText.text2(
          title,
          color: fontColor,
          fontSize: fontSize ?? 14.sp,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  static Widget btnOfStyle3(
    BuildContext context, {
    required SvgGenImage icon,
    required String title,
    VoidCallback? onPressed,
    double? height,
    double? width,
    Color? fontColor,
    double? fontSize,
    FontWeight? fontWeight,
    Color? backgroundColor,
  }) {
    return SizedBox(
      width: width ?? 68.w,
      height: height ?? 41.w,
      child: InkWell(
          onTap: onPressed,
          child: Column(
            children: [
              icon.svg(width: 24.w, height: 24.w),
              UiSizeBox.gapVertical(6.w),
              UiText.text2(
                title,
                color: fontColor ?? context.colorScheme.onPrimary,
                fontSize: fontSize ?? 10.sp,
                fontWeight: FontWeight.w500,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          )),
    );
  }
}
