import 'package:iginx/generated/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  static AppTextStyles getLight() {
    return AppTextStyles(
      h1: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: ColorName.black),
    );
  }

  static AppTextStyles getDark() {
    return AppTextStyles(
      h1: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: ColorName.white),
    );
  }

  final TextStyle h1; // 页面大标题

  const AppTextStyles({
    required this.h1,
  });

  @override
  AppTextStyles copyWith({
    TextStyle? h1,
  }) {
    return AppTextStyles(
      h1: h1 ?? this.h1,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      h1: TextStyle.lerp(h1, other.h1, t)!,
    );
  }
}
