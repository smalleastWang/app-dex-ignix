import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyDataWidget extends StatelessWidget {
  final SvgGenImage? emptyIcon;
  final String? emptyMessage;

  const EmptyDataWidget({super.key, this.emptyIcon, this.emptyMessage});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          (emptyIcon ?? context.themeImgStyles.emptyLogo).svg(width: 100.w, height: 100.w, fit: BoxFit.cover),
          UiSizeBox.gapVertical(8.w),
          (emptyMessage ?? context.text.no_data)
              .toText(context.colorScheme.onSecondary, 14.sp, fontWeight: FontWeight.w500),
        ],
      ),
    );
  }
}
