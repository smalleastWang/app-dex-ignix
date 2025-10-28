import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiSize {
  UiSize._();

  static Widget screenPaddingHorizontal(Widget child) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 16.w), child: child);
  }

  static Widget screenPaddingHorizontalAndTop(Widget child) {
    return Padding(padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w), child: child);
  }

  static Widget icon(Widget child) => SizedBox(width: 24.w, height: 24.w, child: child);
}
