import 'dart:io';

import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/public_app_info.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef IntCallback = void Function(int);

class UpdateDialog extends StatelessWidget {
  final PublicAppInfo versionInfo;
  final IntCallback onUpdate;
  final VoidCallback? onCancel;

  const UpdateDialog({
    super.key,
    required this.versionInfo,
    required this.onUpdate,
    this.onCancel,
  });

  bool get isForceUpdate => versionInfo.isForce == 1;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isForceUpdate,
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16.w))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeadOfBtn(context),
              _buildCenterOfBtn(context),
              _buildBottomOfBtn(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeadOfBtn(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 99.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.w)),
        image: DecorationImage(image: AssetImage(Assets.images_icons_bg_version_upload.path)),
      ),
      clipBehavior: Clip.antiAlias,
      child: !isForceUpdate
          ? Container(
              width: double.infinity,
              height: double.infinity,
              margin: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      onCancel?.call();
                    },
                    child: Assets.images_icons_ic_close.svg(
                      width: 20.w,
                      height: 20.w,
                      colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildCenterOfBtn(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 44.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UiSizeBox.gapVertical(16.w),
          Center(
            child: UiText.text(
              context.text.version_app_update_required,
              context.colorScheme.onPrimary,
              16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          UiSizeBox.gapVertical(16.w),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 120.w),
            child: SingleChildScrollView(
              child: UiText.text(
                versionInfo.versionDescription ?? "",
                context.colorScheme.onPrimary,
                12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          UiSizeBox.gapVertical(16.w),
        ],
      ),
    );
  }

  Widget _buildBottomOfBtn(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 32.w, right: 32.w, bottom: 24.w),
      child: Column(
        children: [
          if (Platform.isIOS) ...[
            UiSizeBox.gapVertical(12.w),
            UiButton.btnOfStyle1(
              context,
              title: context.text.version_update_ios,
              fontSize: 13.sp,
              onPressed: () {
                if (!isForceUpdate) {
                  Navigator.of(context).pop();
                }
                onUpdate(0);
              },
            ),
          ],
          if (!Platform.isIOS) ...[
            UiSizeBox.gapVertical(12.w),
            UiButton.btnOfStyle1(
              context,
              title: context.text.version_update_web,
              fontSize: 13.sp,
              onPressed: () {
                if (!isForceUpdate) {
                  Navigator.of(context).pop();
                }
                onUpdate(0);
              },
            ),
            UiSizeBox.gapVertical(12.w),
            UiButton.btnOfStyle1(
              context,
              title: context.text.version_update_app,
              fontSize: 13.sp,
              onPressed: () {
                if (!isForceUpdate) {
                  Navigator.of(context).pop();
                }
                onUpdate(1);
              },
            ),
          ],
        ],
      ),
    );
  }
}
