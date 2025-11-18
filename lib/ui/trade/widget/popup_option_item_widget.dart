import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupOptionItemWidget extends StatelessWidget {
  final String title;
  final bool isChecked;

  const PopupOptionItemWidget({super.key, required this.title, required this.isChecked});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      alignment: Alignment.centerLeft,
      height: 36.w,
      decoration: BoxDecoration(
        color: isChecked ? context.themeColors.popupOptionCheckedBg : null,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: title.toText2(
        isChecked
            ? context.ts.popupOptionCheckedText.sp12.w500.style
            : context.ts.popupOptionUncheckedText.sp12.w500.style,
      ),
    );
  }
}
