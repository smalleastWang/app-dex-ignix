import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/app_localizations.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/common/themes/colors/app_colors.dart';
import 'package:ignix/ui/common/themes/image/app_img_styles.dart';
import 'package:ignix/ui/common/themes/text/app_text_styles.dart';
import 'package:ignix/ui/common/themes/text/text_style_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

extension ContextExt on BuildContext {
  AppLocalizations get text => AppLocalizations.of(this);

  double get screenHeight => MediaQuery.of(this).size.height;

  double get screenWidth => MediaQuery.of(this).size.width;

  double get show2Width => (MediaQuery.of(this).size.width - 32.w) * 0.5;

  double get show3Width => (MediaQuery.of(this).size.width - 32.w) / 3.0;

  double get show4Width => (MediaQuery.of(this).size.width - 32.w) / 4.0;

  void showToast(Message? message, {List<dynamic>? extra}) {
    if (message == null) return;

    final messageText = message.type?.getMessageFromType(this, extra: extra);
    if (messageText.isNullOrEmpty()) return;

    toastification.show(
      context: this,
      type: message.isError == true ? ToastificationType.error : ToastificationType.success,
      style: ToastificationStyle.flatColored,
      title: Text(messageText!, maxLines: 100),
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(12.0),
    );
  }

  AppImgStyles get themeImgStyles => Theme.of(this).extension<AppImgStyles>()!;

  AppTextStyles get themeTextStyles => Theme.of(this).extension<AppTextStyles>()!;

  AppColors get themeColors => Theme.of(this).extension<AppColors>()!;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// 更简洁的文本样式访问方式
  TextStyleBuilder get ts => TextStyleBuilder.of(this);
}
