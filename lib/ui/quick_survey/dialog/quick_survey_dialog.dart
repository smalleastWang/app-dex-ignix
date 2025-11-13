import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuickSurveyDialog extends StatelessWidget {
  static void show({BuildContext? context}) {
    showDialog(
      context: context ?? BuildContextService.navigatorKey.currentContext!,
      barrierDismissible: false,
      builder: (context) => QuickSurveyDialog(),
    );
  }

  const QuickSurveyDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 320.w,
          height: 216.w,
          decoration: BoxDecoration(
            color: context.colorScheme.secondary,
            borderRadius: BorderRadius.all(Radius.circular(16.w)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 96.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.w)),
                  // image: DecorationImage(
                  //   image: Assets.images_icons_bg_quick_survey.provider(),
                  //   fit: BoxFit.cover,
                  // ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 32.w),
                      child: UiText.text(
                        context.text.quick_survey_title,
                        context.colorScheme.onPrimary,
                        16.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        maxLines: 2,
                      ),
                    ),
                    Container(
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
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: UiText.text(
                      context.text.quick_survey_info,
                      context.colorScheme.onSecondary,
                      12.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                      maxLines: 2,
                    ),
                  ),
                ),
              ),
              UiSizeBox.gapVertical(24.w),
              Container(
                padding: EdgeInsets.only(left: 32.w, right: 32.w, bottom: 32.w),
                child: UiButton.btnOfStyle1(
                  height: 36.w,
                  context,
                  title: context.text.quick_survey_join_now,
                  onPressed: () {
                    Navigator.of(context).pop();
                    QuickSurveyScreenRoute().push(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
