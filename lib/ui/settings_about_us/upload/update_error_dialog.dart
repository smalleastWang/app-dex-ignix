import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/public_app_info.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdateErrorDialog extends StatelessWidget {
  final BuildContext context;
  final PublicAppInfo versionInfo;
  final String? message;
  final VoidCallback? onUpdate;
  final VoidCallback? onCancel;

  const UpdateErrorDialog({
    super.key,
    required this.context,
    required this.versionInfo,
    this.message,
    this.onUpdate,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(16.w)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.w)),
                ),
                clipBehavior: Clip.antiAlias,
                child: Assets.images_icons_bg_version_upload_error.image(
                  width: double.infinity,
                  height: 95.w,
                  fit: BoxFit.fill,
                ),
              ),
              Container(
                height: 100.w,
                padding: EdgeInsets.symmetric(horizontal: 44.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UiSizeBox.gapVertical(16.w),
                    SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: UiText.text(
                          context.text.version_update_failed,
                          ColorName.ff080808,
                          16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    UiSizeBox.gapVertical(16.w),
                    SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: UiText.text(
                          message ?? context.text.version_update_failed_info,
                          ColorName.ff080808,
                          12.sp,
                          fontWeight: FontWeight.w400,
                          maxLines: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _bulidBottomOfBtn(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bulidBottomOfBtn(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.w),
      child: Row(
        children: [
          if (versionInfo.isForce != 1) ...[
            Expanded(
              child: UiButton.btnOfStyle1(
                context,
                title: context.text.version_not_now,
                backgroundColor: ColorName.ffe5e9ed,
                fontColor: ColorName.ff808080,
                fontSize: 13.sp,
                onPressed: onCancel,
              ),
            ),
            UiSizeBox.gapHorizontal(16.w),
          ],
          Expanded(
            child: UiButton.btnOfStyle1(
              context,
              backgroundColor: ColorName.red,
              title: context.text.version_re_download,
              fontSize: 13.sp,
              onPressed: onUpdate,
            ),
          ),
        ],
      ),
    );
  }
}
