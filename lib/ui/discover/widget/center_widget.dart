import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/not_login_widget.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_event.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_state.dart';
import 'package:ignix/ui/discover_holding_coins/discover_holding_coins_sheet.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/ui/webview/bloc/webview_bloc.dart';
import 'package:ignix/ui/webview/bloc/webview_event.dart';
import 'package:ignix/ui/webview/webview_urls.dart';

class CenterWidget extends StatefulWidget {
  const CenterWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CenterState();
  }
}

class _CenterState extends State<CenterWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, bool>(
      selector: (state) => state.isLogin,
      builder: (context, isLogin) {
        return isLogin ? _buildLogin() : NotLoginWidget();
      },
    );
  }

  Widget _buildLogin() {
    return Column(
      children: [
        Row(
          children: [
            UiText.text(
              context.text.total_balance,
              context.colorScheme.onSecondary,
              12.sp,
              fontWeight: FontWeight.w500,
            ),
            UiSizeBox.gapHorizontal(6.w),
            InkWell(
              onTap: () => BlocProvider.of<DiscoverBloc>(context).add(AuthSwitchAmount()),
              child: BlocSelector<DiscoverBloc, DiscoverState, bool>(
                selector: (state) => state.hasHiddenAmounted,
                builder: (context, value) {
                  return value
                      ? Assets.images_icons_ic_eye_close.svg(
                          width: 16.w,
                          height: 16.w,
                        )
                      : Assets.images_icons_ic_eye_open.svg(
                          width: 16.w,
                          height: 16.w,
                        );
                },
              ),
            ),
            // Spacer(),
            // InkWell(
            //   child: SizedBox(
            //     width: 100.w,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.end,
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       children: [
            //         Assets.images_icons_ic_arrow_right.svg(
            //           width: 20.w,
            //           height: 20.w,
            //         ),
            //       ],
            //     ),
            //   ),
            //   onTap: () => ProfileScreenRoute().go(context),
            // ),
          ],
        ),
        UiSizeBox.gapVertical(8.w),
        BlocSelector<DiscoverBloc, DiscoverState, bool>(
          selector: (state) => state.hasHiddenAmounted,
          builder: (context, value) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 31.w,
                  child: InkWell(
                    onTap: () => BlocProvider.of<DiscoverBloc>(context).add(DiscoverEvent.authSwitchAmount()),
                    child: value
                        ? UiText.text(
                            context.text.total_balance_hidden,
                            context.colorScheme.onPrimary,
                            24.sp,
                            fontWeight: FontWeight.w600,
                          )
                        : BlocSelector<AccountBloc, AccountState, String>(
                            selector: (state) => state.totalBalance,
                            builder: (context, value) {
                              String totalBalance = NumberUtils.formatThousandSeparator(value);
                              return UiText.text(
                                context.text.total_balance_value(totalBalance),
                                context.colorScheme.onPrimary,
                                24.sp,
                                fontWeight: FontWeight.w600,
                              );
                            }),
                  ),
                ),
                UiSizeBox.gapHorizontal(6.w),
                InkWell(
                  onTap: () => DiscoverHoldingCoinsSheet.show(context),
                  child: Icon(
                    Icons.arrow_drop_down,
                    color: context.colorScheme.onPrimary,
                    size: 24.w,
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: 80.w,
                  height: 30.w,
                  child: UiButton.btnOfStyle1(
                    context,
                    fontSize: 12.sp,
                    onPressed: () => ProfileSearchScreenRoute(type: TransferActionType.deposit).push(context),
                    title: context.text.deposit,
                  ),
                ),
              ],
            );
          },
        ),
        UiSizeBox.gapVertical(20.w),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UiButton.btnOfStyle3(
                context,
                onPressed: () => LeaderboardScreenRoute().push(context),
                icon: context.themeImgStyles.leaderboard,
                title: context.text.stats_leaderboard,
                width: 50.w
              ),
              UiButton.btnOfStyle3(
                context,
                onPressed: () => StatsScreenRoute().push(context),
                icon: context.themeImgStyles.stats,
                title: context.text.stats,
                width: 50.w
              ),
              UiButton.btnOfStyle3(
                context,
                onPressed: () async {
                  String token = await getIt<UserRepository>().getAuthToken() ?? '';
                  if (!mounted) return;
                  WebviewScreenRoute(uri: WebviewUrls.rewards(token), title: context.text.activity).push(context);
                },
                icon: context.themeImgStyles.rewards,
                title: context.text.activity,
                width: 50.w
              ),
              UiButton.btnOfStyle3(
                context,
                onPressed:  () async {
                  String token = await getIt<UserRepository>().getAuthToken() ?? '';
                  if (!mounted) return;
                  getIt<WebviewBloc>().add(WebviewEvent.setTitle(context.text.node));
                  WebviewScreenRoute(uri: WebviewUrls.node(token), title: context.text.node).push(context);
                },
                icon: context.themeImgStyles.node,
                title: context.text.node,
                width: 50.w
              ),
              UiButton.btnOfStyle3(
                context,
                onPressed: () => ReferralsScreenRoute().push(context),
                icon: context.themeImgStyles.referrals,
                title: context.text.referrals,
                width: 50.w
              ),
            ],
          ),
        ),
        // Row(
        //   children: [
        //     Expanded(
        //       child: UiButton.btnOfStyle1(
        //         context,
        //         onPressed: () => ProfileSearchScreenRoute(type: TransferActionType.deposit).push(context),
        //         title: context.text.deposit,
        //       ),
        //     ),
        //     UiSizeBox.gapHorizontal(12.w),
        //     Expanded(
        //       child: UiButton.btnOfStyle2(
        //         context,
        //         onPressed: () => ProfileWithdrawModeSheet.showWithdrawModal(context, onTap: (index) {
        //           if (index == 0) {
        //             ProfileSearchScreenRoute(type: TransferActionType.withdraw).push(context);
        //           } else if (index == 1) {
        //             ProfileSearchScreenRoute(type: TransferActionType.internalWithdraw).push(context);
        //           }
        //         }),
        //         title: context.text.withdraw,
        //       ),
        //     ),
        //   ],
        // ),
      ],
    );
  }
}
