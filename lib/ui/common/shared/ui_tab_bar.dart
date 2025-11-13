import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiTabBar {
  UiTabBar._();

  static SizedBox tabBar(
    BuildContext context, {
    required List tabs,
    required TabController? controller,
    double? width,
    TextStyle? labelStyle,
    ValueChanged<int>? onTap,
  }) {
    return SizedBox(
      height: labelStyle != null ? 23.w : 27.w,
      width: width,
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        indicatorSize: TabBarIndicatorSize.label,
        indicator: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: BorderRadius.all(Radius.circular(1.5.w)),
        ),
        indicatorPadding: EdgeInsets.only(top: labelStyle != null ? 20.w : 24.w),
        labelPadding: EdgeInsets.only(left: 0, right: 16.w, bottom: labelStyle != null ? 3.w : 7.w),
        unselectedLabelColor: context.colorScheme.onSecondary,
        labelStyle: labelStyle ?? UiText.textStyle(context.colorScheme.onPrimary, 12.sp, fontWeight: FontWeight.w500),
        tabs: tabs.map((e) {
          return Tab(
            text: e == context.text.stats_contest ? null : e,
            child: e != context.text.stats_contest
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (e == context.text.stats_contest)
                        Assets.images_icons_ic_stats_competition_rules.svg(width: 16, height: 16),
                      UiSizeBox.gapHorizontal(6.w),
                      Text(e),
                    ],
                  ),
          );
        }).toList(),
        controller: controller,
        onTap: onTap,
      ),
    );
  }

  static Widget style2(
    BuildContext context, {
    required List tabs,
    required TabController controller,
    ValueChanged<int>? onTap,
  }) {
    return Container(
      height: 36.w,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.w),
        ),
        color: context.colorScheme.secondary,
      ),
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        padding: EdgeInsets.all(4.w),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.w),
          ),
          color: context.themeColors.indicator,
        ),
        labelPadding: EdgeInsets.only(left: 12.w, right: 12.w),
        labelColor: context.colorScheme.onPrimary,
        unselectedLabelColor: context.colorScheme.onSecondary,
        labelStyle: UiText.textStyle(
          context.colorScheme.onSecondary,
          12.sp,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
        tabs: tabs.map((e) => Tab(text: e)).toList(),
        controller: controller,
        onTap: onTap,
      ),
    );
  }

  static Widget style3(
    BuildContext context, {
    required List tabs,
    required TabController controller,
    ValueChanged<int>? onTap,
  }) {
    return SizedBox(
      height: 24.w,
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.w),
          ),
          color: context.themeColors.line,
        ),
        labelPadding: EdgeInsets.only(left: 8.w, right: 8.w),
        labelColor: Colors.white,
        unselectedLabelColor: context.colorScheme.onSecondary,
        labelStyle: UiText.textStyle(Colors.white, 12.sp, fontWeight: FontWeight.w500, height: 1.4),
        tabs: tabs.map((e) => Tab(text: e)).toList(),
        controller: controller,
      ),
    );
  }
}
