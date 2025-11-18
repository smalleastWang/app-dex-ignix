import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VochersDialog extends StatelessWidget {
  static void show(
    BuildContext context, {
    required String title,
    required String desc,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => VochersDialog(title: title, desc: desc),
    );
  }

  final String title;
  final String desc;

  const VochersDialog({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Container(
        width: 310.w,
        decoration: BoxDecoration(
          color: context.themeColors.bgTips,
          borderRadius: BorderRadius.circular(16.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            title.toText(context.themeColors.labelValue, 16.sp, fontWeight: FontWeight.w600, maxLines: 2),
            SizedBox(height: 12.w),
            desc.toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w500, maxLines: 5, height: 1.3),
            UiSizeBox.gapVertical(16.w),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.themeColors.main,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  textStyle: UiText.textStyle(context.themeColors.labelValue, 14.sp, fontWeight: FontWeight.w600),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(context.text.trade_collateral_selector_dialog_tips_ok),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
