import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ModeOptionItemWidget extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final String? desc;
  final Widget? descWidget;
  final bool isChecked;

  const ModeOptionItemWidget({
    super.key,
    this.title,
    this.titleWidget,
    this.desc,
    this.descWidget,
    required this.isChecked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.w),
        border: Border.all(
          color: isChecked ? context.themeColors.tradeModeOptionChecked : context.themeColors.tradeModeOptionUnchecked,
          width: 0.5.w,
        ),
      ),
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (titleWidget != null) titleWidget! else title.toText2(context.ts.labelValue.sp14.w500.style),
                UiSizeBox.gapVertical(12.w),
                if (descWidget != null)
                  descWidget!
                else
                  desc.toText2(context.ts.label.sp10.w400.height(1.3).style, overflow: TextOverflow.visible),
              ],
            ),
          ),
          UiSizeBox.gapHorizontal(16.w),
          isChecked ? Assets.images_icons_ic_circle_checked.svg(width: 20.w, height: 20.w) : SizedBox.shrink()
        ],
      ),
    );
  }
}
