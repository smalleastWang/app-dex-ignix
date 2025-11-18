import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotLoginWidget extends StatelessWidget {

  final VoidCallback? onPressed;

  final bool? isShowTitle;

  const NotLoginWidget({super.key, this.onPressed, this.isShowTitle = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UiSizeBox.gapVertical(10.w),
        context.themeImgStyles.notLoginLogo.svg(width: 100.w, height: 104.w),
        if (isShowTitle == true) ...[
          UiSizeBox.gapVertical(16.w),
          UiText.text(
            context.text.discover_not_login,
            context.colorScheme.onPrimary,
            16.sp,
            fontWeight: FontWeight.w600,
            height: 1.3,
            maxLines: 2,
          ),
        ],
        UiSizeBox.gapVertical(16.w),
        UiButton.btnOfStyle1(
          context,
          onPressed: onPressed ?? () => WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context),
          title: context.text.login_log_in,
        ),
      ],
    );
  }
}
