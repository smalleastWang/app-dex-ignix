import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiListItem {
  UiListItem._();

  static Widget listItem(
    BuildContext context, {
    SvgGenImage? leading,
    String? title,
    String? trailing,
    SvgGenImage? trailingSvg = Assets.images_icons_ic_arrow_right,
    bool isTrailingSvg = false,
    VoidCallback? onTap,
    bool hiddenLine = false,
    double? height,
  }) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: height ??56.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leading != null) ...[
                    leading.svg(
                        width: 20.w,
                        height: 20.w,
                        colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
                    UiSizeBox.gapHorizontal(12.w),
                  ],
                  if (title != null) ...[
                    UiText.text(
                      title,
                      context.colorScheme.onPrimary,
                      14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    UiSizeBox.gapHorizontal(12.w),
                  ],
                  Spacer(),
                  if (trailing != null) ...[
                    UiText.text(
                      trailing,
                      context.colorScheme.onSecondary,
                      12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    UiSizeBox.gapHorizontal(12.w),
                  ],
                  if (trailingSvg != null)
                    trailingSvg == Assets.images_icons_ic_arrow_right
                        ? trailingSvg.svg(
                            width: 20.w,
                            height: 20.w,
                            colorFilter: ColorFilter.mode(context.colorScheme.onSecondary, BlendMode.srcIn))
                        : trailingSvg.svg(
                            width: 20.w,
                            height: 20.w,
                          ),
                  if (trailingSvg == null && isTrailingSvg) UiSizeBox.gapHorizontal(20.w),
                ],
              ),
            ),
            if (!hiddenLine)
              Divider(
                height: 0.5.w,
                color: context.themeColors.line,
              ),
          ],
        ),
      ),
    );
  }
}
