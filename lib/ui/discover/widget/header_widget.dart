import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        InkWell(
          onTap: () => SettingsScreenRoute().push(context),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.w),
            child: Assets.images_ic_launcher_ic_launcher.image(
              fit: BoxFit.contain,
              width: 28.w,
              height: 28.w,
            ),
          ),
        ),
        UiSizeBox.gapHorizontal(12.w),
        Container(
          height: 36.w,
          width: 318.w,
          padding: EdgeInsets.symmetric(vertical: 6.w, horizontal: 12.w),
          decoration: BoxDecoration(
            color: context.colorScheme.secondary,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: InkWell(
            onTap: () => DiscoverSearchScreenRoute().push(context),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Icon(
                  Icons.search,
                  color: context.colorScheme.onSecondary,
                  size: 16.w,
                ),
                UiSizeBox.gapHorizontal(6.w),
                UiText.text(
                  context.text.discover_search_pairs,
                  context.colorScheme.onSecondary,
                  12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
