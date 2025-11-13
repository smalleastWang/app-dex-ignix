import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/generated/fonts.gen.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/themes/colors/app_colors.dart';
import 'package:iginx/ui/common/themes/image/app_img_styles.dart';
import 'package:iginx/ui/common/themes/text/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LightTheme {
  LightTheme._();

  static ThemeData get() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      fontFamily: FontFamily.sFPro,
      scaffoldBackgroundColor: ColorName.backgroundLight,
      colorScheme: ColorScheme.light(
        primary: ColorName.main,
        onPrimary: ColorName.ff111111,
        secondary: ColorName.fff2f3f5,
        onSecondary: ColorName.ff84888b,
        surface: ColorName.backgroundLight,
        onSurface: ColorName.ff929292,
        error: ColorName.red,
        onError: ColorName.white,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actionsIconTheme: IconThemeData(color: ColorName.ff111111, size: 24.w),
        iconTheme: IconThemeData(color: ColorName.ff111111, size: 24.w),
        titleTextStyle: UiText.textStyle(ColorName.ff111111, 16.sp, fontWeight: FontWeight.w600),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: ColorName.white,
          backgroundColor: ColorName.main,
          disabledForegroundColor: ColorName.ff111111,
          disabledBackgroundColor: ColorName.fff2f3f5,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          foregroundColor: ColorName.main,
          side: BorderSide(color: ColorName.main, width: 1.w),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.w), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.w), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8.w), borderSide: BorderSide.none),
      ),
      extensions: <ThemeExtension<dynamic>>[
        AppImgStyles.getLight(),
        AppTextStyles.getLight(),
        AppColors.light,
      ],
    );
  }
}
