import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsUpdateVersionSheet {
  static void showUpdateVersion(BuildContext context) {
    return SettingsUpdateVersionSheet()._showUpdateVersion(context);
  }

  void _showUpdateVersion(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      title: context.text.settings_about_us_check_update,
      centerWidget: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            child: Center(
              child: UiText.text(
                context.text.settings_about_us_check_update_info,
                context.colorScheme.onPrimary,
                14.sp,
                fontWeight: FontWeight.w400,
                maxLines: 10,
              ),
            ),
          ),
        ],
      ),
      bottomWidget: UiButton.btnOfStyle1(
        context,
        onPressed: () => context.pop(),
        title: context.text.settings_about_us_check_update_ok,
      ),
    );
  }
}
