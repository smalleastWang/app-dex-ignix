import 'package:iginx/generated/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiText {
  UiText._();

  static Text text(
    String text,
    Color color,
    double fontSize, {
    FontWeight fontWeight = FontWeight.w300,
    double height = 1,
    double letterSpacing = 0,
    int? maxLines = 1,
    TextAlign textAlign = TextAlign.center,
    bool isUnderline = false,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: textStyle(
        color,
        fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
        isUnderline: isUnderline,
      ),
    );
  }

  static TextStyle textStyle(
    Color color,
    double fontSize, {
    FontWeight fontWeight = FontWeight.w300,
    double height = 1,
    double letterSpacing = 0,
    bool isUnderline = false,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontFamily: FontFamily.sFPro,
      height: height,
      letterSpacing: letterSpacing,
      decoration: isUnderline ? TextDecoration.underline : TextDecoration.none,
      decorationColor: color,
      decorationThickness: 1.w,
      decorationStyle: TextDecorationStyle.solid,
    );
  }

  static Text text2(
    String text, {
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w300,
    double height = 1,
    double letterSpacing = 0,
    int? maxLines = 1,
    TextAlign textAlign = TextAlign.center,
    bool isUnderline = false,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: textStyle2(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
        isUnderline: isUnderline,
      ),
    );
  }

  static TextStyle textStyle2({
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w300,
    double height = 1,
    double letterSpacing = 0,
    bool isUnderline = false,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontFamily: FontFamily.sFPro,
      height: height,
      letterSpacing: letterSpacing,
      decoration: isUnderline ? TextDecoration.underline : TextDecoration.none,
    );
  }
}
