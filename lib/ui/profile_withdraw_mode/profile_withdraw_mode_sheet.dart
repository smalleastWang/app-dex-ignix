import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

typedef IntCallback = void Function(int);

class ProfileWithdrawModeSheet {
  final IntCallback? onTap;

  int _selectedIndex = -1;

  ProfileWithdrawModeSheet({
    this.onTap,
  });

  static void showWithdrawModal(BuildContext context, {IntCallback? onTap}) {
    return ProfileWithdrawModeSheet()._showWithdrawModal(context, onTap: onTap);
  }

  void _showWithdrawModal(BuildContext context, {IntCallback? onTap}) {
    return UiShowModalBottomSheet.show(
      context,
      height: 390.w,
      title: context.text.profile_withdraw_mode,
      centerWidget: StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Column(
            children: [
              _buildWithdrawOption(
                context,
                title: context.text.profile_withdraw_mode_on_chain_withdraw,
                subtitle: context.text.profile_withdraw_mode_withdraw_coins,
                isSelected: _selectedIndex == 0,
                onTap: () {
                  setState(() {
                    _selectedIndex = 0;
                  });
                  onTap?.call(_selectedIndex);
                  context.pop();
                },
              ),
              UiSizeBox.gapVertical(16.w),
              _buildWithdrawOption(
                context,
                title: context.text.profile_withdraw_mode_internal_withdrawal,
                subtitle: context.text.profile_withdraw_mode_surf_internal_transfer,
                isSelected: _selectedIndex == 1,
                onTap: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                  onTap?.call(_selectedIndex);
                  context.pop();
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildWithdrawOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isSelected ? context.colorScheme.primary : context.themeColors.line,
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: ListTile(
        minTileHeight: 98.w,
        minVerticalPadding: 0,
        contentPadding: EdgeInsets.only(left: 12.w, right: 12.w, top: 0),
        title: SizedBox(
          height: 30.w,
          child: UiText.text(
            title,
            context.colorScheme.onPrimary,
            14.sp,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.start,
          ),
        ),
        subtitle: UiText.text(
          subtitle,
          context.colorScheme.onSecondary,
          12.sp,
          fontWeight: FontWeight.w500,
          maxLines: 5,
          textAlign: TextAlign.start,
          height: 1.3,
        ),
        trailing: Assets.images_icons_ic_arrow_right.svg(
          colorFilter: ColorFilter.mode(context.colorScheme.onSecondary, BlendMode.srcIn),
        ),
        onTap: onTap,
      ),
    );
  }
}
