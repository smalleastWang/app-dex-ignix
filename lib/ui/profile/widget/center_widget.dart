import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:iginx/ui/profile/bloc/profile_bloc.dart';
import 'package:iginx/ui/profile/bloc/profile_event.dart';
import 'package:iginx/ui/profile/bloc/profile_state.dart';
import 'package:iginx/ui/profile_withdraw_mode/profile_withdraw_mode_sheet.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CenterWidget extends StatefulWidget {
  const CenterWidget({super.key});

  @override
  State<StatefulWidget> createState() => _CenterState();
}

class _CenterState extends State<CenterWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            UiText.text(
              context.text.total_balance,
              context.colorScheme.onSecondary,
              14.sp,
              fontWeight: FontWeight.w500,
            ),
            UiSizeBox.gapHorizontal(6.w),
            InkWell(
              onTap: () => BlocProvider.of<ProfileBloc>(context).add(AuthSwitchAmount()),
              child: BlocSelector<ProfileBloc, ProfileState, bool>(
                selector: (state) => state.hasHiddenAmounted,
                builder: (context, value) {
                  return value
                      ? Assets.images_icons_ic_eye_close.svg(
                          width: 16.w,
                          height: 16.w,
                          colorFilter: ColorFilter.mode(context.colorScheme.onSecondary, BlendMode.srcIn),
                        )
                      : Assets.images_icons_ic_eye_open.svg(
                          width: 16.w,
                          height: 16.w,
                          colorFilter: ColorFilter.mode(context.colorScheme.onSecondary, BlendMode.srcIn),
                        );
                },
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(12.w),
        BlocSelector<ProfileBloc, ProfileState, bool>(
          selector: (state) => state.hasHiddenAmounted,
          builder: (context, value) {
            return SizedBox(
              height: 32.w,
              child: InkWell(
                onTap: () => BlocProvider.of<ProfileBloc>(context).add(ProfileEvent.authSwitchAmount()),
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
            );
          },
        ),
        // UiSizeBox.gapVertical(12.w),
        // Row(
        //   children: [
        //     UiText.text(
        //       context.text.profile_today_pnl,
        //       ColorName.white,
        //       12.sp,
        //       fontWeight: FontWeight.w400,
        //     ),
        //     UiSizeBox.gapHorizontal(12.w),
        //     BlocSelector<ProfileBloc, ProfileState, bool>(
        //       selector: (state) => state.hasHiddenAmounted,
        //       builder: (context, value) {
        //         double pnl = BlocProvider.of<ProfileBloc>(context).state.pnl;
        //         double usdt = BlocProvider.of<ProfileBloc>(context).state.pnl;
        //         return UiText.text(
        //           context.text.profile_pnl_usdt(pnl, usdt),
        //           context.colorScheme.primary,
        //           12.sp,
        //           fontWeight: FontWeight.w400,
        //         );
        //       },
        //     ),
        //   ],
        // ),
        UiSizeBox.gapVertical(24.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            UiButton.btnOfStyle3(
              context,
              onPressed: () => ProfileSearchScreenRoute(type: TransferActionType.deposit).push(context),
              width: 76.w,
              height: 51.w,
              fontSize: 10.sp,
              icon: context.themeImgStyles.profileDeposit,
              title: context.text.deposit,
            ),
            UiButton.btnOfStyle3(
              context,
              onPressed: () {
                ProfileWithdrawModeSheet.showWithdrawModal(context, onTap: (index) {
                  if (index == 0) {
                    ProfileSearchScreenRoute(type: TransferActionType.withdraw).push(context);
                  } else if (index == 1) {
                    ProfileSearchScreenRoute(type: TransferActionType.internalWithdraw).push(context);
                  }
                });
              },
              width: 76.w,
              height: 51.w,
              fontSize: 10.sp,
              icon: context.themeImgStyles.profileWithdraw,
              title: context.text.withdraw,
            ),
            UiButton.btnOfStyle3(
              context,
              onPressed: () => RecordScreenRoute().push(context),
              width: 76.w,
              height: 51.w,
              fontSize: 10.sp,
              icon: context.themeImgStyles.profileTradeRecords,
              title: context.text.profile_trade_records,
            ),
            UiButton.btnOfStyle3(
              context,
              onPressed: () => ProfileHistoryScreenRoute().push(context),
              width: 76.w,
              height: 51.w,
              fontSize: 10.sp,
              icon: context.themeImgStyles.profileHistory,
              title: context.text.profile_history,
            ),
          ],
        ),
      ],
    );
  }
}
