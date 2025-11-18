import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsSecurityAccountRelatedDetailScreen extends StatefulWidget {
  const SettingsSecurityAccountRelatedDetailScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsSecurityAccountRelatedDetailScreenState();
}

class _SettingsSecurityAccountRelatedDetailScreenState extends State<SettingsSecurityAccountRelatedDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text("IOS 23113RKC6D"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return UiSize.screenPaddingHorizontalAndTop(
      SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UiText.text(
              context.text.settings_security_account_related_device_details,
              context.colorScheme.onSecondary,
              12.sp,
              fontWeight: FontWeight.w400,
            ),
            UiSizeBox.gapVertical(16.w),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.themeColors.line,
                borderRadius: BorderRadius.circular(8.w),
              ),
              child: Column(
                children: [
                  _listItem(
                    title: context.text.settings_security_account_related_application,
                    subTitle: "SURF Android 1000010",
                  ),
                  _listItem(
                    title: context.text.settings_security_account_related_ip_address,
                    subTitle: "163.125.199.5",
                  ),
                  _listItem(
                    title: context.text.settings_security_account_related_location,
                    subTitle: "CN",
                  ),
                  _listItem(
                    title: context.text.settings_security_account_related_login_time,
                    subTitle: "1d ago",
                  ),
                ],
              ),
            ),
            UiSizeBox.gapVertical(16.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                context.themeImgStyles.tipSvg.svg(width: 16.w, height: 16.w),
                UiSizeBox.gapHorizontal(6.w),
                Expanded(
                  child: UiText.text(
                    context.text.settings_security_account_related_tip_info,
                    context.colorScheme.onSecondary,
                    12.sp,
                    fontWeight: FontWeight.w400,
                    maxLines: 10,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _listItem({
    required String title,
    required String subTitle,
  }) {
    return SizedBox(
      height: 24.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          UiText.text(
            title,
            context.colorScheme.onSecondary,
            12.sp,
            fontWeight: FontWeight.w400,
          ),
          Spacer(),
          UiText.text(
            subTitle,
            ColorName.white,
            12.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
