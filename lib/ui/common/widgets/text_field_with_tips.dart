import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextFieldWithTips extends StatelessWidget {
  final TextEditingController controller;
  final String topTips;
  final String hintText;
  final String? bottomErrorTips;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType inputType;
  final ValueChanged<String> onChange;
  final bool isEnable;
  final Color topTipsColor;
  final double? titleFontSize;
  final double? textFontSize;
  final double? textHeight;
  final double? gapVertical;

  const TextFieldWithTips({
    super.key,
    required this.controller,
    required this.topTips,
    required this.hintText,
    this.bottomErrorTips,
    this.prefixIcon,
    this.suffixIcon,
    required this.inputType,
    required this.onChange,
    this.isEnable = true,
    this.topTipsColor = ColorName.ff6e6e6e,
    this.titleFontSize,
    this.textFontSize,
    this.textHeight,
    this.gapVertical,
  });

  @override
  Widget build(BuildContext context) {
    double radius = 8; //textHeight == null ? 18.w : textHeight! * 0.5;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UiText.text(topTips, topTipsColor, titleFontSize ?? 14.sp, fontWeight: FontWeight.w500),
        UiSizeBox.gapVertical(gapVertical ?? 12.w),
        SizedBox(
          height: textHeight,
          child: TextField(
            enabled: isEnable,
            maxLines: 1,
            controller: controller,
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              filled: true,
              fillColor: context.colorScheme.secondary,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
              errorText: null,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(color: bottomErrorTips == null ? context.colorScheme.primary : ColorName.red, width: 1.w),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: bottomErrorTips == null ? BorderSide.none : BorderSide(color: ColorName.red, width: 1.w),
              ),
              hintText: hintText,
              hintStyle: UiText.textStyle(context.colorScheme.onSecondary, textFontSize ?? 14.sp, fontWeight: FontWeight.w600),
              prefixIcon: prefixIcon == null
                  ? null
                  : Padding(padding: EdgeInsets.only(left: 16.w, right: 8.w), child: prefixIcon),
              prefixIconConstraints: prefixIcon == null ? null : BoxConstraints(maxWidth: 56.w, maxHeight: 24.h),
              suffixIcon: suffixIcon,
            ),
            style: UiText.textStyle(context.colorScheme.onPrimary, textFontSize ?? 14.sp, fontWeight: FontWeight.w500),
            keyboardType: inputType,
            onChanged: onChange,
          ),
        ),
        if (bottomErrorTips != null)
          Padding(
            padding: EdgeInsets.only(top: 12.w),
            child: UiText.text(
              bottomErrorTips!,
              ColorName.red,
              14.sp,
              fontWeight: FontWeight.w500,
              maxLines: 5,
              textAlign: TextAlign.start,
              height: 1.3
            ),
          ),
      ],
    );
  }
}
