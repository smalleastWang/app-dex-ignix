import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/webview/webview_nonav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

void loadPrivacyAlertDialog(BuildContext context, {VoidCallback? onCancel, VoidCallback? onOk}) {
  showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return PrivacyAlertDialog(
        uri: Uri.parse(Env.privacyUrl),
        cancel: context.text.not_now,
        ok: context.text.i_accept,
        onOk: onOk,
        onCancel: onCancel,
      );
    },
  );
}

class PrivacyAlertDialog extends StatefulWidget {
  final String? title;
  final Uri? uri;
  final String? cancel;
  final String? ok;
  final VoidCallback? onCancel;
  final VoidCallback? onOk;

  const PrivacyAlertDialog({
    super.key,
    this.title,
    this.uri,
    this.cancel,
    this.ok,
    this.onCancel,
    this.onOk,
  });

  @override
  State<PrivacyAlertDialog> createState() => _PrivacyAlertDialogState();
}

class _PrivacyAlertDialogState extends State<PrivacyAlertDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      clipBehavior: Clip.antiAlias,
      backgroundColor: ColorName.ff4b4b4b,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16.w)),
      ),
      // titlePadding: EdgeInsets.zero,
      // title: Container(
      //   alignment: Alignment.centerRight,
      //   child: InkWell(
      //     child: SizedBox(
      //       width: 30.w,
      //       height: 30.w,
      //       child: Assets.images_icons_ic_close.svg(
      //         width: 20.w,
      //         height: 20.w,
      //       ),
      //     ),
      //     onTap: () {
      //       Navigator.of(context).pop();
      //       if (widget.onCancel != null) widget.onCancel!();
      //     },
      //   ),
      // ),
      contentPadding: EdgeInsets.zero,
      content: widget.uri != null
          ? SizedBox(
              height: 300.w,
              child: WebviewNonav(
                uri: widget.uri!,
              ),
            )
          : null,
      actionsPadding: EdgeInsets.zero,
      actionsOverflowAlignment: OverflowBarAlignment.center,
      actions: <Widget>[
        _bulidBottomOfBtn(context),
      ],
    );
  }

  Widget _bulidBottomOfBtn(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.w),
      child: Row(
        children: [
          if (widget.cancel != null)
            Expanded(
              child: UiButton.btnOfStyle1(
                context,
                title: widget.cancel!,
                height: 40.w,
                backgroundColor: context.themeColors.line,
                onPressed: () {
                  widget.onCancel?.call();
                  context.pop();
                },
              ),
            ),
          if (widget.ok != null) ...[
            UiSizeBox.gapHorizontal(16.w),
            Expanded(
              child: UiButton.btnOfStyle1(
                context,
                title: widget.ok!,
                height: 40.w,
                onPressed: widget.onOk,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
