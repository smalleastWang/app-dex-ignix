import 'package:iginx/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiCard {
  UiCard._();

  static Card card(BuildContext context, Widget child, {Color? bg}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: context.colorScheme.secondary,
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Container(
        padding: EdgeInsets.all(16.w),
        width: double.infinity,
        color: bg,
        child: child,
      ),
    );
  }
}
