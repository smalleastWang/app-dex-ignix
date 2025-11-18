import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_state.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NetworkLatencyListener extends StatelessWidget {
  final Widget child;
  static bool _isDialogShowing = false;

  const NetworkLatencyListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLatencyBloc, NetworkLatencyState>(
      listenWhen: (prev, curr) => curr.shouldShowDialog && curr.lastLatency != prev.lastLatency,
      listener: (_, state) {
        if (state.lastLatency != null && !_isDialogShowing) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final context = BuildContextService.getGlobalBuildContext();
            if (context == null) return;

            final navigator = Navigator.maybeOf(context);
            if (navigator != null && context.mounted && !_isDialogShowing) {
              _isDialogShowing = true;
              showDialog(
                context: context,
                builder: (dialogContext) {
                  return Dialog(
                    backgroundColor: Colors.transparent,
                    insetPadding: EdgeInsets.zero,
                    child: Container(
                      width: 320.w,
                      height: 230.w,
                      decoration: BoxDecoration(
                        color: context.themeColors.background,
                        borderRadius: BorderRadius.circular(16.w),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          context.text.network_latency_error.toText2(
                            context.ts.labelValue.sp16.w500.style,
                          ),
                          SizedBox(height: 12.w),
                          // 默认 589 是为了在异常状态下看起来像正常数据
                          context.text
                              .network_latency_error_info(state.lastLatency?.inMilliseconds.toString() ?? "589")
                              .toText2(
                                context.ts.label.sp12.w400.style,
                              ),
                          SizedBox(height: 24.w),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context.themeColors.btnBgConfirm,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.w),
                                ),
                              ),
                              onPressed: () {
                                getIt<NetworkLatencyBloc>().add(UpdateLastCloseDialogTime(DateTime.now()));
                                getIt<NetworkLineBloc>().add(NetworkLineEvent.autoSwitchToFastest());
                                _isDialogShowing = false;
                                Navigator.of(dialogContext).pop();
                              },
                              child: context.text.network_latency_ok.toText2(context.ts.btnConfirmText.sp14.w600.style),
                            ),
                          ),
                          SizedBox(height: 12.w),
                          BlocBuilder<NetworkLatencyBloc, NetworkLatencyState>(
                            builder: (context, state) {
                              return InkWell(
                                onTap: () {
                                  getIt<NetworkLatencyBloc>().add(ToggleSwitchReminder());
                                },
                                child: Row(
                                  children: [
                                    // 如果 switch reminder == true， 则说明需要开启弹窗提醒，所以是未选中状态
                                    (state.switchReminder
                                            ? Assets.images_icons_ic_checkbox_uncheck
                                            : Assets.images_icons_ic_checkbox_check)
                                        .svg(
                                      width: 20.w,
                                      height: 20.w,
                                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                    ),
                                    SizedBox(width: 4.w),
                                    context.text.network_latency_switch_reminder.toText2(
                                      context.ts.label.sp12.w500.style,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ).then((_) {
                getIt<NetworkLatencyBloc>().add(UpdateLastCloseDialogTime(DateTime.now()));
                _isDialogShowing = false;
              });
            }
          });
        }
      },
      child: child,
    );
  }
}
