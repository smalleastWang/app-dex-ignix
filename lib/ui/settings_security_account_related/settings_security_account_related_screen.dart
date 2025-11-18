import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsSecurityAccountRelatedScreen extends StatefulWidget {
  const SettingsSecurityAccountRelatedScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsSecurityAccountRelatedScreenState();
}

class _SettingsSecurityAccountRelatedScreenState extends State<SettingsSecurityAccountRelatedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_security_account_related),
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
              context.text.settings_security_account_related_current_login_device,
              context.colorScheme.onSecondary,
              12.sp,
              fontWeight: FontWeight.w400,
            ),
            UiSizeBox.gapVertical(16.w),
            _listItem(
              leading: Assets.images_icons_ic_setting_security_mobile,
              title: "Huawei 23113RKC6D",
              subTitle: "SURF Android 1000010",
              info: "CN - 1d ago",
              onTap: () => SettingsSecurityAccountRelatedDetailScreenRoute().push(context),
            ),
            UiSizeBox.gapVertical(16.w),
            _listItem(
              leading: Assets.images_icons_ic_setting_security_mobile,
              title: "IOS 23113RKC6D",
              subTitle: "SURF Android 1000010",
              info: "US - 10d ago",
              onTap: () => SettingsSecurityAccountRelatedDetailScreenRoute().push(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _listItem({
    SvgGenImage? leading,
    String? title,
    String? subTitle,
    String? info,
    SvgGenImage? trailingSvg = Assets.images_icons_ic_arrow_right,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        // height: 76.w,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.themeColors.line,
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading.svg(width: 20.w, height: 20.w),
              UiSizeBox.gapHorizontal(12.w),
            ],
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    UiText.text(
                      title,
                      ColorName.white,
                      14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                  if (subTitle != null) ...[
                    UiSizeBox.gapVertical(12.w),
                    UiText.text(
                      subTitle,
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                  if (info != null) ...[
                    UiSizeBox.gapVertical(12.w),
                    UiText.text(
                      info,
                      context.colorScheme.onSecondary,
                      12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ],
              ),
            ),
            if (trailingSvg != null) ...[
              trailingSvg.svg(
                width: 20.w,
                height: 20.w,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
