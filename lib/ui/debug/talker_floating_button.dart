import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TalkerFloatingButton extends StatefulWidget {
  final double? posX;
  final double? posY;
  final IconData? icon;
  const TalkerFloatingButton({super.key, this.posX, this.posY, this.icon});

  @override
  State<TalkerFloatingButton> createState() => _TalkerFloatingButtonState();
}

class _TalkerFloatingButtonState extends State<TalkerFloatingButton> {

  double posX = 40;
  double posY = 160;

  @override
  void initState() {
    super.initState();
    if (widget.posX != null) {
      posX = widget.posX!;
    }
    if (widget.posY != null) {
      posY = widget.posY!;
    }
  }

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
          child: Icon(widget.icon ?? Icons.bug_report, color: Colors.white, size: 26.w),
        ),
      ),
    );
  }
}
