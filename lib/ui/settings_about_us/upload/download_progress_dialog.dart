import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DownloadProgressDialog extends StatelessWidget {
  final BuildContext context;
  final double progress;
  final String speedText;
  final bool? isClose;

  const DownloadProgressDialog({
    super.key,
    required this.context,
    required this.progress,
    required this.speedText,
    this.isClose = false,
  });

  @override
  Widget build(BuildContext context2) {
    return Dialog(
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
              width: double.infinity,
              height: 95.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.w)),
                image: DecorationImage(image: AssetImage(Assets.images_icons_bg_version_upload.path)),
              ),
              clipBehavior: Clip.antiAlias,
              child: isClose == true
                  ? Container(
                      width: double.infinity,
                      height: double.infinity,
                      margin: EdgeInsets.all(16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            child: Assets.images_icons_ic_close.svg(
                              width: 20.w,
                              height: 20.w,
                            ),
                          ),
                        ],
                      ),
                    )
                  : null,
            ),
            Container(
              height: 110.w,
              padding: EdgeInsets.symmetric(horizontal: 44.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UiSizeBox.gapVertical(16.w),
                  SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: UiText.text(
                        context.text.version_upgrading,
                        ColorName.ff080808,
                        16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  UiSizeBox.gapVertical(16.w),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: Color(0xffE5E9ED),
                          valueColor: const AlwaysStoppedAnimation<Color>(ColorName.main),
                        ),
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      SizedBox(
                        width: 50.w,
                        child: UiText.text(
                          '${(progress * 100).toStringAsFixed(1)}%',
                          ColorName.ff080808,
                          12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(16.w),
                  UiText.text(
                    speedText,
                    ColorName.ff121212,
                    12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
