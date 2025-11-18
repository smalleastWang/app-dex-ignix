import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiShowModalBottomSheet {
  static void show(
    BuildContext context, {
    String? title,
    String? subTitle,
    bool? isSubCenter,
    Widget? centerWidget,
    Widget? bottomWidget,
    double? height,
  }) {
    return UiShowModalBottomSheet()._show(
      context,
      title: title,
      subTitle: subTitle,
      isSubCenter: isSubCenter,
      centerWidget: centerWidget,
      bottomWidget: bottomWidget,
      height: height,
    );
  }

  void _show(
    BuildContext context, {
    String? title,
    String? subTitle,
    bool? isSubCenter,
    Widget? centerWidget,
    Widget? bottomWidget,
    double? height,
  }) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              Spacer(),
              Container(
                padding: EdgeInsets.all(16.w),
                height: height ?? 390.w,
                decoration: BoxDecoration(
                  color: context.themeColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.w)),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeaderOfLine(context),
                      if (title != null) ...[
                        UiSizeBox.gapVertical(16.w),
                        _buildHeaderOfTitle(context, title),
                      ],
                      if (subTitle != null) ...[
                        UiSizeBox.gapVertical(16.w),
                        _buildHeaderOfInfo(context, subTitle, isSubCenter ?? true),
                      ],
                      if (centerWidget != null) UiSizeBox.gapVertical(16.w),
                      Expanded(
                        child: SingleChildScrollView(
                          child: centerWidget,
                        ),
                      ),
                      if (bottomWidget != null) ...[
                        UiSizeBox.gapVertical(16.w),
                        bottomWidget,
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderOfLine(BuildContext context) {
    return Container(
      width: 36.w,
      height: 5.w,
      decoration: BoxDecoration(
        color: context.colorScheme.onSecondary,
        borderRadius: BorderRadius.circular(2.w),
      ),
    );
  }

  Widget _buildHeaderOfTitle(BuildContext context, String title) {
    return SizedBox(
      height: 42.w,
      child: Center(
        child: UiText.text(
          title,
          context.colorScheme.onPrimary,
          16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildHeaderOfInfo(BuildContext context, String subTitle, bool isSubCenter) {
    return isSubCenter
        ? Container(
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            child: UiText.text(
              subTitle,
              context.colorScheme.onPrimary,
              12.sp,
              fontWeight: FontWeight.w400,
              maxLines: 10,
              height: 1.3,
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                child: UiText.text(
                  subTitle,
                  context.colorScheme.onPrimary,
                  12.sp,
                  fontWeight: FontWeight.w400,
                  maxLines: 10,
                  height: 1.3,
                ),
              )
            ],
          );
  }
}
