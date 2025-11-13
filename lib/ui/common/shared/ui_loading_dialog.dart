import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class UiLoadingDialog {
  UiLoadingDialog._();

  static void showLoading({BuildContext? context}) {
    showDialog(
      context: context ?? BuildContextService.navigatorKey.currentContext!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16.w),
            UiText.text(context.text.loading, context.colorScheme.onPrimary, 14.sp),
          ],
        ),
      ),
    );
  }

  static void disLoading({BuildContext? context}) {
    (context ?? BuildContextService.navigatorKey.currentContext)?.pop();
  }
}
