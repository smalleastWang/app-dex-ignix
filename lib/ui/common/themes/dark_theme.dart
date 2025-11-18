import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/generated/fonts.gen.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/themes/colors/app_colors.dart';
import 'package:ignix/ui/common/themes/text/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'image/app_img_styles.dart';

class DarkTheme {
  DarkTheme._();

  static ThemeData get() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      fontFamily: FontFamily.sFPro,
      scaffoldBackgroundColor: ColorName.backgroundDark,
      colorScheme: ColorScheme.dark(
        primary: ColorName.main,
        onPrimary: Colors.white,
        secondary: ColorName.ff1f2024,
        onSecondary: ColorName.ffa0a3a8,
        surface: ColorName.backgroundDark,
        onSurface: ColorName.white,
        error: ColorName.red,
        onError: ColorName.white,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actionsIconTheme: IconThemeData(color: Colors.white, size: 24.w),
        iconTheme: IconThemeData(color: Colors.white, size: 24.w),
        titleTextStyle: UiText.textStyle(ColorName.white, 16.sp, fontWeight: FontWeight.w600),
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
        AppImgStyles.getDark(),
        AppTextStyles.getDark(),
        AppColors.dark,
      ],
    );
  }
}
