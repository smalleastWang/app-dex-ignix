import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorScreen extends StatelessWidget {
  final String error;

  const ErrorScreen({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, color: Colors.white, size: 50.w),
            SizedBox(height: 20.w),
            UiText.text(
              '${context.text.error_oops_something_went_wrong}\n$error',
              Colors.white,
              20.sp,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.w),
            ElevatedButton(
              onPressed: () => MainScreenRoute().go(context),
              child: UiText.text(context.text.error_retry, Colors.white, 20.sp),
            ),
          ],
        ),
      ),
    );
  }
}
