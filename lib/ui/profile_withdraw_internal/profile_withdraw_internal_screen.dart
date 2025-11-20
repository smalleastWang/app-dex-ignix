import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/loading/loading_widget.dart';
import 'package:ignix/ui/common/widgets/text_field_with_tips.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

import 'bloc/profile_withdraw_internal_bloc.dart';
import 'bloc/profile_withdraw_internal_event.dart';
import 'bloc/profile_withdraw_internal_state.dart';

class ProfileWithdrawInternalScreen extends StatefulWidget {
  final String coinCode;

  const ProfileWithdrawInternalScreen({
    super.key,
    required this.coinCode,
  });

  @override
  State<StatefulWidget> createState() => _ProfileWithdrawInternalScreenState();
}

class _ProfileWithdrawInternalScreenState extends State<ProfileWithdrawInternalScreen>
    with SingleTickerProviderStateMixin {
  final _userIdController = TextEditingController();
  final _amountController = TextEditingController();

  String get coinName => getIt<UserAssetsService>().getUserAssetItemByCoinCode(widget.coinCode)?.coinName ?? "";
  WithdrawData? withdrawData;
  String? receiveAmount;

  @override
  void dispose() {
    _userIdController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileWithdrawInternalBloc>()
        ..add(
          ProfileWithdrawInternalEvent.initialize(coinCode: widget.coinCode),
        ),
      child: BlocListener<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
        listener: (context, state) {
          if (state is Loading) {
            showLoading(context, message: context.text.loading);
          } else if (state is LoadingFailure) {
            dismissLoading(context);
            toastification.show(
              context: context,
              type: ToastificationType.error,
              style: ToastificationStyle.flatColored,
              title: Text(state.message),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
          } else if (state is TransferSuccess) {
            dismissLoading(context);
            context.pop();
          } else if (state is GetWithdrawParam) {
            dismissLoading(context);
            withdrawData = state.withdrawData;
          } else if (state is UploadReceiveAmount) {
            receiveAmount = state.receiveAmount;
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Assets.images_icons_ic_back
                  .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.profile_withdraw_send(coinName)),
            actions: [
              IconButton(
                onPressed: () => ProfileHistoryScreenRoute().push(context),
                icon: Assets.images_icons_ic_history.svg(
                    width: 24.w,
                    height: 24.w,
                    colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              )
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: UiSize.screenPaddingHorizontal(
                    SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UiSizeBox.gapVertical(12.w),
                          BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                            builder: (context, state) {
                              return TextFieldWithTips(
                                controller: _userIdController,
                                titleFontSize: 12.sp,
                                textFontSize: 12.sp,
                                textHeight: 46.w,
                                gapVertical: 12.w,
                                topTips: context.text.profile_withdraw_send_user_id,
                                topTipsColor: context.colorScheme.onPrimary,
                                hintText: context.text.profile_withdraw_send_enter_surf_user_id,
                                bottomErrorTips: state is InvalidUserId ? state.message : null,
                                inputType: TextInputType.number,
                                onChange: (value) {
                                  context.read<ProfileWithdrawInternalBloc>().add(
                                        ProfileWithdrawInternalEvent.validateUserId(
                                          userId: _userIdController.text,
                                          emptyUserIdMessage:
                                              context.text.text_field_empty(context.text.profile_withdraw_send_user_id),
                                          invalidUserIdMessage: context.text
                                              .text_field_invalid(context.text.profile_withdraw_send_user_id),
                                        ),
                                      );
                                },
                              );
                            },
                          ),
                          UiSizeBox.gapVertical(16.w),
                          BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                            builder: (context, state) {
                              return TextFieldWithTips(
                                controller: _amountController,
                                titleFontSize: 12.sp,
                                textFontSize: 12.sp,
                                textHeight: 46.w,
                                gapVertical: 12.w,
                                topTipsColor: context.colorScheme.onPrimary,
                                topTips: context.text.profile_withdraw_send_withdrawal_amount,
                                hintText: context.text.profile_withdraw_send_withdrawal_amount,
                                bottomErrorTips: state is InvalidAmount ? state.message : null,
                                suffixIcon: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        _amountController.text = "${withdrawData?.availableWithdrawBalance ?? 0}";
                                      },
                                      child: Container(
                                        width: 50.w,
                                        height: 24.w,
                                        decoration: BoxDecoration(
                                          color: context.colorScheme.primary,
                                          borderRadius: BorderRadius.circular(12.w),
                                        ),
                                        child: Center(
                                          child: UiText.text(
                                            "MAX",
                                            Colors.white,
                                            12.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    UiSizeBox.gapHorizontal(8.w),
                                    UiText.text(
                                      coinName,
                                      context.colorScheme.onPrimary,
                                      12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    UiSizeBox.gapHorizontal(16.w),
                                  ],
                                ),
                                inputType: TextInputType.numberWithOptions(decimal: true),
                                onChange: (value) {
                                  context.read<ProfileWithdrawInternalBloc>().add(
                                        ProfileWithdrawInternalEvent.validateAmount(
                                          amount: _amountController.text,
                                          emptyAmountMessage: context.text
                                              .text_field_empty(context.text.profile_withdraw_send_withdrawal_amount),
                                          invalidAmountMessage: context.text
                                              .text_field_invalid(context.text.profile_withdraw_send_withdrawal_amount),
                                        ),
                                      );
                                },
                              );
                            },
                          ),
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            children: [
                              UiText.text(
                                context.text.profile_withdraw_send_available,
                                context.colorScheme.onSecondary,
                                10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              Spacer(),
                              BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                                builder: (context, state) {
                                  return UiText.text(
                                    "${withdrawData?.availableWithdrawBalance} $coinName",
                                    context.colorScheme.onPrimary,
                                    10.sp,
                                    fontWeight: FontWeight.w500,
                                  );
                                },
                              ),
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            children: [
                              UiText.text(
                                context.text.profile_transfer_minium_withdrawal,
                                context.colorScheme.onSecondary,
                                10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              Spacer(),
                              BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                                builder: (context, state) {
                                  return UiText.text(
                                    "${withdrawData?.minAmount} $coinName",
                                    context.colorScheme.onPrimary,
                                    10.sp,
                                    fontWeight: FontWeight.w500,
                                  );
                                },
                              ),
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                          // Row(
                          //   children: [
                          //     UiText.text(
                          //       context.text.profile_transfer_fee,
                          //       context.colorScheme.onSecondary,
                          //       12.sp,
                          //       fontWeight: FontWeight.w400,
                          //     ),
                          //     Spacer(),
                          //     BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                          //       builder: (context, state) {
                          //         return UiText.text(
                          //           "${withdrawData?.fee} $coinName",
                          //           ColorName.white,
                          //           12.sp,
                          //           fontWeight: FontWeight.w500,
                          //         );
                          //       },
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocBuilder<ProfileWithdrawInternalBloc, ProfileWithdrawInternalState>(
                  builder: (context, state) {
                    return _buttonTransfer(context, state);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buttonTransfer(BuildContext context, ProfileWithdrawInternalState state) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Visibility(
            visible: receiveAmount != null,
            child: Row(
              children: [
                UiText.text(
                  context.text.profile_withdraw_send_receive_amount,
                  context.colorScheme.onSecondary,
                  10.sp,
                  fontWeight: FontWeight.w500,
                ),
                Spacer(),
                UiText.text(
                  "$receiveAmount $coinName",
                  context.colorScheme.primary,
                  10.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          UiSizeBox.gapVertical(24.w),
          UiButton.btnOfStyle1(
            context,
            title: context.text.withdraw,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            onPressed:
                // state is FormValid ?
                () {
              FocusScope.of(context).unfocus();
              context.read<ProfileWithdrawInternalBloc>().add(
                    ProfileWithdrawInternalEvent.transfer(
                      coinCode: widget.coinCode,
                      amount: _amountController.text,
                      toAccountId: _userIdController.text,
                      accountId: context.read<AccountBloc>().state.accountInfo.thirdParty?.accountId ?? "",
                    ),
                  );
            },
            // : null,
          ),
        ],
      ),
    );
  }
}
