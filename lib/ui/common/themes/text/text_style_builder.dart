import 'package:iginx/ui/common/themes/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 文本样式构建器，支持链式调用
class TextStyleBuilder {
  final BuildContext _context;
  Color? _color;
  double? _fontSize;
  FontWeight? _fontWeight;
  double? _height;
  TextDecoration? _decoration;
  double? _letterSpacing;

  TextStyleBuilder._(this._context) {
    // 设置默认值
    _fontWeight = FontWeight.w400;
    _height = 1.0;
    _letterSpacing = 0.0;
    _decoration = TextDecoration.none;
  }

  /// 创建文本样式构建器
  static TextStyleBuilder of(BuildContext context) => TextStyleBuilder._(context);

  /// 获取主题颜色
  AppColors get _themeColors => Theme.of(_context).extension<AppColors>()!;

  /// 文本颜色设置
  TextStyleBuilder get label => _copyWith(color: _themeColors.label);
  TextStyleBuilder get labelValue => _copyWith(color: _themeColors.labelValue);
  TextStyleBuilder get priceUp => _copyWith(color: _themeColors.priceUp);
  TextStyleBuilder get priceDown => _copyWith(color: _themeColors.priceDown);
  TextStyleBuilder get btnTextTradePanelToggle => _copyWith(color: _themeColors.btnTextTradePanelToggle);
  TextStyleBuilder get bottomSheetTitle => _copyWith(color: _themeColors.bottomSheetTitle);
  TextStyleBuilder get tradeModeSwitchActiveText => _copyWith(color: _themeColors.tradeModeSwitchActiveText);
  TextStyleBuilder get tradeModeSwitchInactiveText => _copyWith(color: _themeColors.tradeModeSwitchInactiveText);
  TextStyleBuilder get popupOptionCheckedText => _copyWith(color: _themeColors.popupOptionCheckedText);
  TextStyleBuilder get popupOptionUncheckedText => _copyWith(color: _themeColors.popupOptionUncheckedText);
  TextStyleBuilder get btnTextTradeClear => _copyWith(color: _themeColors.btnTextTradeClear);
  TextStyleBuilder get quickOptionSelectedText => _copyWith(color: _themeColors.quickOptionSelectedText);
  TextStyleBuilder get quickOptionUnselectedText => _copyWith(color: _themeColors.quickOptionUnselectedText);
  TextStyleBuilder get btnConfirmText => _copyWith(color: _themeColors.btnConfirmText);
  TextStyleBuilder get btnTextOpenLong => _copyWith(color: _themeColors.btnTextOpenLong);
  TextStyleBuilder get btnTextOpenShort => _copyWith(color: _themeColors.btnTextOpenShort);
  TextStyleBuilder get btnTextCancel => _copyWith(color: _themeColors.btnTextCancel);
  TextStyleBuilder get btnTextTpslClear => _copyWith(color: _themeColors.btnTextTpslClear);
  TextStyleBuilder get tipsText => _copyWith(color: _themeColors.tipsText);
  TextStyleBuilder get textDisableProfitShareTips => _copyWith(color: _themeColors.textDisableProfitShareTips);
  TextStyleBuilder get textPositionHistoryRealizedPnl => _copyWith(color: _themeColors.textPositionHistoryRealizedPnl);

  /// 自定义颜色
  TextStyleBuilder color(Color color) => _copyWith(color: color);

  /// 字体大小设置
  TextStyleBuilder get sp8 => _copyWith(fontSize: 8.sp);
  TextStyleBuilder get sp10 => _copyWith(fontSize: 10.sp);
  TextStyleBuilder get sp12 => _copyWith(fontSize: 12.sp);
  TextStyleBuilder get sp14 => _copyWith(fontSize: 14.sp);
  TextStyleBuilder get sp16 => _copyWith(fontSize: 16.sp);
  TextStyleBuilder get sp18 => _copyWith(fontSize: 18.sp);
  TextStyleBuilder get sp20 => _copyWith(fontSize: 20.sp);
  TextStyleBuilder get sp22 => _copyWith(fontSize: 22.sp);
  TextStyleBuilder get sp24 => _copyWith(fontSize: 24.sp);
  TextStyleBuilder get sp28 => _copyWith(fontSize: 28.sp);
  TextStyleBuilder get sp32 => _copyWith(fontSize: 32.sp);

  /// 自定义字体大小
  TextStyleBuilder sp(double size) => _copyWith(fontSize: size.sp);

  /// 字重设置
  TextStyleBuilder get w100 => _copyWith(fontWeight: FontWeight.w100);
  TextStyleBuilder get w200 => _copyWith(fontWeight: FontWeight.w200);
  TextStyleBuilder get w300 => _copyWith(fontWeight: FontWeight.w300);
  TextStyleBuilder get w400 => _copyWith(fontWeight: FontWeight.w400);
  TextStyleBuilder get w500 => _copyWith(fontWeight: FontWeight.w500);
  TextStyleBuilder get w600 => _copyWith(fontWeight: FontWeight.w600);
  TextStyleBuilder get w700 => _copyWith(fontWeight: FontWeight.w700);
  TextStyleBuilder get w800 => _copyWith(fontWeight: FontWeight.w800);
  TextStyleBuilder get w900 => _copyWith(fontWeight: FontWeight.w900);

  /// 常用字重别名
  TextStyleBuilder get thin => w100;
  TextStyleBuilder get extraLight => w200;
  TextStyleBuilder get light => w300;
  TextStyleBuilder get regular => w400;
  TextStyleBuilder get medium => w500;
  TextStyleBuilder get semiBold => w600;
  TextStyleBuilder get bold => w700;
  TextStyleBuilder get extraBold => w800;
  TextStyleBuilder get black => w900;

  /// 行高设置
  TextStyleBuilder height(double height) => _copyWith(height: height);

  /// 字符间距设置
  TextStyleBuilder letterSpacing(double letterSpacing) => _copyWith(letterSpacing: letterSpacing);

  /// 文本装饰
  TextStyleBuilder get underline => _copyWith(decoration: TextDecoration.underline);
  TextStyleBuilder get lineThrough => _copyWith(decoration: TextDecoration.lineThrough);
  TextStyleBuilder get overline => _copyWith(decoration: TextDecoration.overline);
  TextStyleBuilder get noDecoration => _copyWith(decoration: TextDecoration.none);

  /// 创建副本
  TextStyleBuilder _copyWith({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? height,
    TextDecoration? decoration,
    double? letterSpacing,
  }) {
    return TextStyleBuilder._(_context)
      .._color = color ?? _color
      .._fontSize = fontSize ?? _fontSize
      .._fontWeight = fontWeight ?? _fontWeight
      .._height = height ?? _height
      .._decoration = decoration ?? _decoration
      .._letterSpacing = letterSpacing ?? _letterSpacing;
  }

  /// 构建最终的TextStyle
  TextStyle build() {
    return TextStyle(
      color: _color,
      fontSize: _fontSize,
      fontWeight: _fontWeight,
      height: _height,
      decoration: _decoration,
      letterSpacing: _letterSpacing,
    );
  }

  /// 隐式转换为TextStyle
  TextStyle get style => build();
}
