import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'bloc/loading_bloc.dart';
import 'bloc/loading_event.dart';
import 'bloc/loading_state.dart';

void showLoading(BuildContext context, {String message = ''}) {
  BlocProvider.of<LoadingBloc>(context).add(LoadingEvent.showLoading(message));
}

void dismissLoading(BuildContext context) {
  BlocProvider.of<LoadingBloc>(context).add(LoadingEvent.dismissLoading());
}

class LoadingWidget extends StatelessWidget {
  final Widget child;

  const LoadingWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoadingBloc>(),
      child: Stack(
        children: [
          child,
          BlocBuilder<LoadingBloc, LoadingState>(
            builder: (context, state) {
              if (state is ShowedLoading) {
                return _loading(context, state.message);
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _loading(BuildContext context, String message) {
    return Container(
      color: Colors.black.withValues(alpha: 0.5),
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(color: context.themeColors.line, borderRadius: BorderRadius.circular(12.w)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(context.colorScheme.primary)),
                if (message.isNotEmpty) ...[
                  SizedBox(height: 16.w),
                  UiText.text(
                    message,
                    context.colorScheme.onPrimary,
                    14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
