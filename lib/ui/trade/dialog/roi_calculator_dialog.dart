import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoiCalculatorDialog extends StatelessWidget {
  static void show(BuildContext context, {required String coinName, required String symbolName}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => RoiCalculatorDialog(coinName: coinName, symbolName: symbolName),
    );
  }

  final String coinName;
  final String symbolName;

  const RoiCalculatorDialog({super.key, required this.coinName, required this.symbolName});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Container(
        width: 320.w,
        height: 174.w,
        decoration: BoxDecoration(
          color: context.themeColors.background,
          borderRadius: BorderRadius.circular(16.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            context.text.roi_calculator_dialog_title.toText(
              context.themeColors.labelValue,
              12.sp,
              fontWeight: FontWeight.w500,
              maxLines: 2,
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 12.w),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.images_icons_ic_calculator.svg(
                  width: 16.w,
                  height: 16.w,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                ),
                UiSizeBox.gapHorizontal(4.w),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                          text: context.text.roi_calculator_dialog_desc_1,
                          style: TextStyle(
                              color: context.themeColors.labelValue, fontSize: 12.sp, fontWeight: FontWeight.w500)),
                      TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              final isDarkBrightness = context.read<ThemeBloc>().state.isDarkBrightness;
                              final url =
                                  "${Env.calculatorUrl}?type=$symbolName$coinName&l=${context.read<LanguageBloc>().state.languageCode}&colorMode=${isDarkBrightness ? "dark" : "light"}";
                              WebviewScreenRoute(uri: Uri.parse(url)).push(context);
                              Navigator.of(context).pop();
                            },
                          text: context.text.roi_calculator_dialog_desc_2,
                          style:
                              TextStyle(color: context.themeColors.main, fontSize: 12.sp, fontWeight: FontWeight.w500)),
                      TextSpan(
                          text: context.text.roi_calculator_dialog_desc_3,
                          style: TextStyle(
                              color: context.themeColors.labelValue, fontSize: 12.sp, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.w),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.themeColors.btnBgConfirm,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  textStyle: TextStyle(
                    color: context.themeColors.btnConfirmText,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(context.text.roi_calculator_dialog_close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
