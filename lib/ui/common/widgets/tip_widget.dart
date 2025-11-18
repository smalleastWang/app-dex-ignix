import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TipWidget extends StatelessWidget {
  final String tip;
  final String? info;
  final GestureTapCallback? onTap;

  const TipWidget({super.key, required this.tip, this.info, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
      decoration: BoxDecoration(
        color: context.themeColors.tip,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          context.themeImgStyles.tipSvg.svg(
            width: 16.w,
            height: 16.w,
          ),
          UiSizeBox.gapHorizontal(8.w),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: UiText.textStyle(
                  context.colorScheme.onPrimary,
                  10.sp,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
                children: [
                  TextSpan(text: tip),
                  const TextSpan(text: " "),
                  if (info != null)
                    TextSpan(
                      text: info,
                      style: TextStyle(
                        color: context.colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = onTap,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
