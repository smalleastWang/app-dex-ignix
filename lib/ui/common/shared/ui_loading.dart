import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiLoadingWidget extends StatefulWidget {
  final bool isFont;

  const UiLoadingWidget({super.key, this.isFont = false});

  @override
  State<UiLoadingWidget> createState() => _UiLoadingWidgetState();
}

class _UiLoadingWidgetState extends State<UiLoadingWidget> with SingleTickerProviderStateMixin {
  // late AnimationController _controller;
  // late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // _controller = AnimationController(
    //   duration: const Duration(seconds: 2),
    //   vsync: this,
    // )..repeat(reverse: true);
    //
    // _animation = Tween(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: widget.isFont
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(ColorName.main)),
                    SizedBox(height: 16.w),
                    UiText.text(
                      BuildContextService.navigatorKey.currentContext?.text.loading ?? "loading...",
                      context.colorScheme.onPrimary,
                      14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                )
              : const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(ColorName.main),
                ),
        ),
      ),
    );
  }

  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }
}
