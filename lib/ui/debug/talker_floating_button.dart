import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TalkerFloatingButton extends StatelessWidget {
  const TalkerFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 70.w,
      top: 60.w,
      child: GestureDetector(
        onTap: () {
          TalkerScreenRoute().push(BuildContextService.navigatorKey.currentContext!);
        },
        child: Container(
          width: 30.w,
          height: 30.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: ColorName.red, shape: BoxShape.circle),
          child: Icon(Icons.bug_report, color: Colors.white, size: 30.w),
        ),
      ),
    );
  }
}
