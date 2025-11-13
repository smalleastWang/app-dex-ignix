import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsEditAvatarSheet {
  static void showEditAvatar(BuildContext context) {
    return SettingsEditAvatarSheet()._showEditAvatar(context);
  }

  void _showEditAvatar(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      title: context.text.settings_edit_avatar,
      subTitle: context.text.settings_edit_avatar_info,
      bottomWidget: Column(
        children: [
          _bulidButtonOfSelected(context),
          UiSizeBox.gapVertical(12.w),
          _bulidButtonOfCancel(context),
        ],
      ),
    );
  }

  Widget _bulidButtonOfSelected(BuildContext context) {
    return UiSize.screenPaddingHorizontal(
      UiButton.btnOfStyle1(
        context,
        title: context.text.settings_edit_avatar_btn,
        height: 42.w,
        fontSize: 16.sp,
        onPressed: () {},
      ),
    );
  }

  Widget _bulidButtonOfCancel(BuildContext context) {
    return UiSize.screenPaddingHorizontal(
      UiButton.btnOfStyle1(
        context,
        title: context.text.settings_cancel,
        height: 42.w,
        fontSize: 16.sp,
        backgroundColor: context.themeColors.line,
        onPressed: () {},
      ),
    );
  }
}
