import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)), onPressed: () => context.pop()),
        title: Text(context.text.login_log_in),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            UiSizeBox.gapVertical(40.w),
            UiText.text(
              context.text.login_select_login_method,
              ColorName.white,
              24.sp,
              fontWeight: FontWeight.w600,
            ),
            UiSizeBox.gapVertical(12.w),
            UiText.text(
              context.text.login_tips,
              context.colorScheme.onSecondary,
              14.sp,
              fontWeight: FontWeight.w500,
            ),
            UiSizeBox.gapVertical(40.w),
            SizedBox(
              width: double.infinity,
              height: 48.w,
              child: ElevatedButton(
                onPressed: () => LoginWithEnterEmailScreenRoute(loginLocation: LoginLocation.inWelcome).push(context),
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Assets.images_icons_ic_email.svg(width: 24.w, height: 24.w),
                      SizedBox(width: 12.w),
                      UiText.text(context.text.login_email, ColorName.white, 14.sp),
                    ],
                  ),
                ),
              ),
            ),
            UiSizeBox.gapVertical(12.w),
            SizedBox(
              width: double.infinity,
              height: 48.w,
              child: ElevatedButton(
                onPressed: () => LinkDesktopWalletScreenRoute(loginLocation: LoginLocation.inWelcome).push(context),
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Assets.images_icons_ic_desktop.svg(width: 24.w, height: 24.w),
                      SizedBox(width: 12.w),
                      UiText.text(context.text.login_desktop, ColorName.white, 14.sp),
                    ],
                  ),
                ),
              ),
            ),
            UiSizeBox.gapVertical(16.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: Container(height: 1, color: context.colorScheme.onSecondary)),
                SizedBox(width: 8.w),
                UiText.text(
                  context.text.login_coming_soon,
                  context.colorScheme.onSecondary,
                  12.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(width: 8.w),
                Expanded(child: Container(height: 1, color: context.colorScheme.onSecondary)),
              ],
            ),
            UiSizeBox.gapVertical(16.w),
            SizedBox(
              width: double.infinity,
              height: 48.w,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: Colors.transparent,
                  side: BorderSide(color: context.colorScheme.onSecondary, width: 1.w),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Assets.images_icons_ic_wallet.svg(width: 24.w, height: 24.w),
                      SizedBox(width: 12.w),
                      UiText.text(context.text.login_connect_wallet, context.colorScheme.onSecondary, 14.sp),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
