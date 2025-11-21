import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TalkerFloatingButton extends StatefulWidget {
  const TalkerFloatingButton({super.key});

  @override
  State<TalkerFloatingButton> createState() => _TalkerFloatingButtonState();
}

class _TalkerFloatingButtonState extends State<TalkerFloatingButton> {

  double posX = 40;
  double posY = 160;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: posX.w,
      top: posY.w,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            posX -= details.delta.dx;
            posY += details.delta.dy;
          });
        },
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
