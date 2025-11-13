import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/transfer/entities/coin_chain_item.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:iginx/ui/common/widgets/loading/loading_widget.dart';
import 'package:iginx/ui/common/widgets/text_field_with_tips.dart';
import 'package:iginx/ui/common/widgets/tip_widget.dart';
import 'package:iginx/ui/profile_choose_network/profile_choose_network_sheet.dart';
import 'package:iginx/ui/profile_withdraw/bloc/base/profile_withdraw_bloc.dart';
import 'package:iginx/ui/profile_withdraw/bloc/base/profile_withdraw_event.dart';
import 'package:iginx/ui/profile_withdraw/bloc/base/profile_withdraw_state.dart';
import 'package:iginx/ui/profile_withdraw/bloc/data/profile_withdraw_data_bloc.dart';
import 'package:iginx/ui/profile_withdraw/bloc/data/profile_withdraw_data_event.dart';
import 'package:iginx/ui/profile_withdraw/bloc/data/profile_withdraw_data_state.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ProfileWithdrawScreen extends StatefulWidget {
  final String coinCode;

  const ProfileWithdrawScreen({
    super.key,
    required this.coinCode,
  });

  @override
  State<StatefulWidget> createState() => _ProfileWithdrawScreenState();
}

class _ProfileWithdrawScreenState extends State<ProfileWithdrawScreen> {
  final _addressController = TextEditingController();
  final _amountController = TextEditingController();

  String? receiveAmount;

  @override
  void dispose() {
    _addressController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileWithdrawDataBloc>(
          create: (context) => getIt<ProfileWithdrawDataBloc>()
            ..add(
              ProfileWithdrawDataEvent.initialize(coinCode: widget.coinCode),
            ),
        ),
        BlocProvider<ProfileWithdrawBloc>(
          create: (context) => getIt<ProfileWithdrawBloc>()
            ..add(
              ProfileWithdrawEvent.initialize(coinCode: widget.coinCode),
            ),
        ),
      ],
      child: BlocListener<ProfileWithdrawBloc, ProfileWithdrawState>(
        listener: (context, state) {
          if (state is ScanQrResult) {
            FocusScope.of(context).unfocus();
            _addressController.text = state.result;
            FocusScope.of(context).unfocus();
          }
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
          } else if (state is UploadReceiveAmount) {
            receiveAmount = state.receiveAmount;
          } else if (state is InstallWithdrawParam) {
            context.read<ProfileWithdrawDataBloc>().add(
                  ProfileWithdrawDataEvent.uploadWithdrawParam(withdrawData: state.withdrawData),
                );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Assets.images_icons_ic_back
                  .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: BlocSelector<ProfileWithdrawDataBloc, ProfileWithdrawDataState, String?>(
              selector: (state) => state.coinName,
              builder: (context, coinName) {
                return Text(context.text.profile_transfer_withdraw_set(coinName ?? ""));
              },
            ),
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
                          BlocBuilder<ProfileWithdrawBloc, ProfileWithdrawState>(
                            builder: (context, state) {
                              return TextFieldWithTips(
                                controller: _addressController,
                                titleFontSize: 12.sp,
                                topTipsColor: context.colorScheme.onPrimary,
                                textFontSize: 12.sp,
                                textHeight: 46.w,
                                gapVertical: 12.w,
                                topTips: context.text.profile_transfer_address,
                                hintText: context.text.profile_transfer_long_press_to_paste,
                                bottomErrorTips: state is InvalidAddress ? state.message : null,
                                suffixIcon: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        ProfileWithdrawQrScreenRoute().push(context).then((result) {
                                          if (result != null && context.mounted) {
                                            context
                                                .read<ProfileWithdrawBloc>()
                                                .add(ProfileWithdrawEvent.sendScanQrResult(result: result));
                                          }
                                        });
                                      },
                                      child: Assets.images_icons_ic_qr.svg(
                                        width: 24.w,
                                        height: 24.w,
                                      ),
                                    ),
                                  ],
                                ),
                                inputType: TextInputType.text,
                                onChange: (value) {
                                  context.read<ProfileWithdrawBloc>().add(
                                        ProfileWithdrawEvent.validateAddress(
                                          address: _addressController.text,
                                          emptyAddressMessage:
                                              context.text.text_field_empty(context.text.profile_transfer_address),
                                          invalidAddressMessage:
                                              context.text.text_field_invalid(context.text.profile_transfer_address),
                                        ),
                                      );
                                },
                              );
                            },
                          ),
                          UiSizeBox.gapVertical(16.w),
                          BlocBuilder<ProfileWithdrawDataBloc, ProfileWithdrawDataState>(
                            builder: (context, state) {
                              return InkWell(
                                onTap: () {
                                  ProfileChooseNetworkSheet.show(
                                    context,
                                    state.chainList,
                                    TransferActionType.withdraw,
                                    coinChain: state.chain,
                                    onTap: (CoinChainItem chain) {
                                      context
                                          .read<ProfileWithdrawDataBloc>()
                                          .add(ProfileWithdrawDataEvent.selected(coinChainItem: chain));
                                      context.read<ProfileWithdrawBloc>().add(ProfileWithdrawEvent.uploadChain());
                                      context.pop();
                                    },
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    UiText.text(
                                      context.text.profile_transfer_network,
                                      context.colorScheme.onPrimary,
                                      12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    UiSizeBox.gapVertical(12.w),
                                    Container(
                                      height: 46.w,
                                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                                      decoration: BoxDecoration(
                                        color: context.themeColors.line,
                                        borderRadius: BorderRadius.circular(8.w),
                                      ),
                                      child: Row(
                                        children: [
                                          UiText.text(
                                            state.chain?.name ?? context.text.profile_transfer_choose_network,
                                            state.chain?.name != null
                                                ? context.colorScheme.onPrimary
                                                : context.colorScheme.onSecondary,
                                            12.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Spacer(),
                                          Assets.images_icons_ic_arrow_down
                                              .svg(width: 8.w, height: 8.w, fit: BoxFit.contain),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          UiSizeBox.gapVertical(16.w),
                          BlocBuilder<ProfileWithdrawBloc, ProfileWithdrawState>(
                            builder: (context, state) {
                              return BlocBuilder<ProfileWithdrawDataBloc, ProfileWithdrawDataState>(
                                builder: (context, dataState) {
                                  return TextFieldWithTips(
                                    controller: _amountController,
                                    titleFontSize: 12.sp,
                                    topTipsColor: context.colorScheme.onPrimary,
                                    textFontSize: 12.sp,
                                    textHeight: 46.w,
                                    gapVertical: 12.w,
                                    topTips: context.text.profile_transfer_withdrawal_amount,
                                    hintText: context.text.profile_transfer_withdrawal_amount,
                                    bottomErrorTips: state is InvalidAmount ? state.message : null,
                                    suffixIcon: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            if (dataState.withdrawData != null) {
                                              final val = dataState.withdrawData!.availableWithdrawBalance.toDouble -
                                                  dataState.withdrawData!.fee.toDouble;
                                              if (val > dataState.withdrawData!.minAmount.toDouble) {
                                                _amountController.text = "$val";

                                                context.read<ProfileWithdrawBloc>().add(
                                                      ProfileWithdrawEvent.validateAmount(
                                                        amount: _amountController.text,
                                                        emptyAmountMessage: context.text.text_field_empty(
                                                            context.text.profile_transfer_withdrawal_amount),
                                                        invalidAmountMessage: context.text.text_field_invalid(
                                                            context.text.profile_transfer_withdrawal_amount),
                                                      ),
                                                    );
                                              }
                                            }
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
                                        BlocSelector<ProfileWithdrawDataBloc, ProfileWithdrawDataState, String?>(
                                          selector: (state) => state.coinName,
                                          builder: (context, coinName) {
                                            return UiText.text(
                                              coinName ?? "",
                                              context.colorScheme.onPrimary,
                                              12.sp,
                                              fontWeight: FontWeight.w600,
                                            );
                                          },
                                        ),
                                        UiSizeBox.gapHorizontal(16.w),
                                      ],
                                    ),
                                    inputType: TextInputType.numberWithOptions(decimal: true),
                                    onChange: (value) {
                                      context.read<ProfileWithdrawBloc>().add(
                                            ProfileWithdrawEvent.validateAmount(
                                              amount: _amountController.text,
                                              emptyAmountMessage: context.text
                                                  .text_field_empty(context.text.profile_transfer_withdrawal_amount),
                                              invalidAmountMessage: context.text
                                                  .text_field_invalid(context.text.profile_transfer_withdrawal_amount),
                                            ),
                                          );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            children: [
                              UiText.text(
                                context.text.profile_transfer_available,
                                context.colorScheme.onSecondary,
                                10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              Spacer(),
                              BlocBuilder<ProfileWithdrawDataBloc, ProfileWithdrawDataState>(
                                builder: (context, state) {
                                  return UiText.text(
                                    "${state.withdrawData?.availableWithdrawBalance} ${state.coinName}",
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
                              BlocBuilder<ProfileWithdrawDataBloc, ProfileWithdrawDataState>(
                                builder: (context, state) {
                                  return UiText.text(
                                    "${state.withdrawData?.minAmount} ${state.coinName}",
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
                                context.text.profile_transfer_fee,
                                context.colorScheme.onSecondary,
                                10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              Spacer(),
                              BlocBuilder<ProfileWithdrawDataBloc, ProfileWithdrawDataState>(
                                builder: (context, state) {
                                  return UiText.text(
                                    "${state.withdrawData?.fee} ${state.coinName}",
                                    context.colorScheme.onPrimary,
                                    10.sp,
                                    fontWeight: FontWeight.w500,
                                  );
                                },
                              ),
                            ],
                          ),
                          UiSizeBox.gapVertical(24.w),
                          TipWidget(tip: context.text.profile_transfer_withdrawal_tip),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocBuilder<ProfileWithdrawBloc, ProfileWithdrawState>(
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

  Widget _buttonTransfer(BuildContext context, ProfileWithdrawState state) {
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
                BlocSelector<ProfileWithdrawDataBloc, ProfileWithdrawDataState, String?>(
                  selector: (state) => state.coinName,
                  builder: (context, coinName) {
                    return UiText.text(
                      "$receiveAmount $coinName",
                      context.colorScheme.primary,
                      10.sp,
                      fontWeight: FontWeight.w500,
                    );
                  },
                ),
              ],
            ),
          ),
          UiSizeBox.gapVertical(24.w),
          BlocSelector<ProfileWithdrawDataBloc, ProfileWithdrawDataState, String?>(
            selector: (state) => state.coinAddress,
            builder: (context, coinAddress) {
              return UiButton.btnOfStyle1(
                context,
                title: context.text.withdraw,
                onPressed: state is FormValid
                    ? () {
                        FocusScope.of(context).unfocus();
                        context.read<ProfileWithdrawBloc>().add(
                              ProfileWithdrawEvent.transfer(
                                coinCode: widget.coinCode,
                                amount: _amountController.text,
                                chainId: context.read<ProfileWithdrawDataBloc>().state.chain?.id ?? 0,
                                targetAddress: _addressController.text,
                              ),
                            );
                      }
                    : null,
              );
            },
          ),
        ],
      ),
    );
  }
}
