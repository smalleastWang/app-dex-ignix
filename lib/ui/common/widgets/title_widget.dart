import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleWidget extends StatelessWidget {
  final String title;

  const TitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // margin: EdgeInsets.only(top: 58.w),
      height: 20.w,
      child: UiText.text(
        title,
        context.colorScheme.onPrimary,
        16.sp,
        fontWeight: FontWeight.w600,
        textAlign: TextAlign.start,
      ),
    );
  }
}
