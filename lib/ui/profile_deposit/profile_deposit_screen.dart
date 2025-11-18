import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_card.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/profile_choose_network/profile_choose_network_sheet.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_bloc.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_event.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_state.dart';
import 'package:ignix/ui/profile_deposit_contract/profile_deposit_contract_sheet.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:toastification/toastification.dart';

class ProfileDepositScreen extends StatefulWidget {
  final String coinCode;

  const ProfileDepositScreen({
    super.key,
    required this.coinCode,
  });

  @override
  State<StatefulWidget> createState() => _ProfileDepositScreenState();
}

class _ProfileDepositScreenState extends State<ProfileDepositScreen> {
  Timer? _copyTimer;

  @override
  void dispose() {
    _copyTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileDepositBloc>()..add(ProfileDepositEvent.initialize(coinCode: widget.coinCode)),
      child: BlocListener<ProfileDepositBloc, ProfileDepositState>(
        listener: (context, state) {
          if (state.failureMessage != null) {
            toastification.show(
              context: context,
              type: ToastificationType.error,
              style: ToastificationStyle.flatColored,
              title: Text(state.failureMessage!),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
          }
        },
        listenWhen: (previous, current) {
          if (previous.failureMessage != current.failureMessage && current.failureMessage != null) {
            return current.failureMessage != null;
          }
          return false;
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Assets.images_icons_ic_back
                  .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: BlocSelector<ProfileDepositBloc, ProfileDepositState, String>(
              selector: (state) => state.coinName,
              builder: (context, coinName) {
                return Text(context.text.profile_transfer_deposit_set(coinName));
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
            child: UiSize.screenPaddingHorizontal(
              SingleChildScrollView(
                child: BlocBuilder<ProfileDepositBloc, ProfileDepositState>(
                  builder: (context, state) {
                    return Stack(
                      children: [
                        Column(
                          children: [
                            if (state.depositWallet?.address == null) ...[
                              InkWell(
                                onTap: () {
                                  ProfileChooseNetworkSheet.show(
                                    context,
                                    state.chainList,
                                    TransferActionType.deposit,
                                    coinChain: state.chain,
                                    onTap: (CoinChainItem chain) {
                                      context
                                          .read<ProfileDepositBloc>()
                                          .add(ProfileDepositEvent.getDepositWallet(chain: chain));
                                      context.pop();
                                    },
                                  );
                                },
                                child: UiCard.card(
                                  bg: context.colorScheme.secondary,
                                  context,
                                  Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          UiText.text(
                                            context.text.profile_transfer_network,
                                            context.colorScheme.onSecondary,
                                            12.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          UiSizeBox.gapVertical(16.w),
                                          UiText.text(
                                            state.chain?.name ?? context.text.profile_transfer_network_choose,
                                            context.colorScheme.onPrimary,
                                            14.sp,
                                            fontWeight: state.chain?.name != null ? FontWeight.w500 : FontWeight.w600,
                                          ),
                                          UiSizeBox.gapVertical(16.w),
                                          Row(
                                            children: [
                                              UiText.text(
                                                "* ${context.text.profile_transfer_contract_information}",
                                                context.colorScheme.onSecondary,
                                                10.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              if (state.chain?.address != null)
                                                SizedBox(
                                                  width: 70.w,
                                                  child: UiText.text(
                                                    ": ${state.chain?.address}",
                                                    context.colorScheme.onSecondary,
                                                    12.sp,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      Assets.images_icons_ic_arrow_left_right.svg(
                                        width: 20.w,
                                        height: 20.w,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                            if (state.depositWallet?.address != null) ...[
                              UiSizeBox.gapVertical(16.w),
                              InkWell(
                                onTap: () {
                                  ProfileChooseNetworkSheet.show(
                                    context,
                                    state.chainList,
                                    TransferActionType.deposit,
                                    coinChain: state.chain,
                                    onTap: (CoinChainItem chain) {
                                      context
                                          .read<ProfileDepositBloc>()
                                          .add(ProfileDepositEvent.getDepositWallet(chain: chain));
                                      context.pop();
                                    },
                                  );
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    UiText.text(
                                      context.text.profile_transfer_network,
                                      context.colorScheme.onSecondary,
                                      12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    UiSizeBox.gapVertical(6.w),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        UiText.text(
                                          state.chain?.name ?? context.text.profile_transfer_network_choose,
                                          context.colorScheme.onPrimary,
                                          14.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        UiSizeBox.gapHorizontal(12.w),
                                        Assets.images_icons_ic_arrow_left_right.svg(
                                          width: 16.w,
                                          height: 16.w,
                                          colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              UiSizeBox.gapVertical(16.w),
                              QrImageView(
                                version: QrVersions.auto,
                                backgroundColor: Colors.white,
                                data: state.depositWallet?.address ?? "",
                                size: 180.w,
                                errorCorrectionLevel: QrErrorCorrectLevel.H,
                              ),
                              UiSizeBox.gapVertical(24.w),
                              InkWell(
                                onTap: () {
                                  ProfileDepositContractSheet.show(
                                    context,
                                    state.depositWallet?.address ?? "",
                                    onTap: (EventStatus status) {
                                      if (status == EventStatus.iUnderstand) {
                                        Clipboard.setData(ClipboardData(text: state.depositWallet?.address ?? ""));
                                        context
                                            .read<ProfileDepositBloc>()
                                            .add(ProfileDepositEvent.copyAddress(isCopyAddress: true));
                                        _copyTimer = Timer(Duration(seconds: 3), () {
                                          context
                                              .read<ProfileDepositBloc>()
                                              .add(ProfileDepositEvent.copyAddress(isCopyAddress: false));
                                        });
                                        context.pop();
                                      }
                                    },
                                  );
                                },
                                child: UiCard.card(
                                  context,
                                  Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          UiText.text(
                                            context.text.profile_transfer_deposit_address,
                                            context.colorScheme.onSecondary,
                                            10.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          UiSizeBox.gapVertical(16.w),
                                          SizedBox(
                                            width: 280.w,
                                            child: UiText.text(
                                              state.depositWallet?.address ?? "",
                                              context.colorScheme.onPrimary,
                                              12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      BlocSelector<ProfileDepositBloc, ProfileDepositState, bool>(
                                        selector: (state) => state.isCopyAddress,
                                        builder: (context, value) {
                                          return value
                                              ? Assets.images_icons_ic_arrow_selected.svg(
                                                  width: 20.w,
                                                  height: 20.w,
                                                )
                                              : Assets.images_icons_ic_copy.svg(
                                                  width: 20.w,
                                                  height: 20.w,
                                                );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              UiSizeBox.gapVertical(16.w),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  UiText.text(
                                    context.text.profile_transfer_minimum_deposit,
                                    context.colorScheme.onSecondary,
                                    10.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  if (state.minDeposit != null)
                                    UiText.text(
                                      context.text.profile_transfer_set(state.minDeposit!, state.coinName),
                                      context.colorScheme.onPrimary,
                                      10.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                ],
                              ),
                              UiSizeBox.gapVertical(16.w),
                              if (state.minDeposit != null)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    UiText.text(
                                      context.text.profile_transfer_contract_information,
                                      context.colorScheme.onSecondary,
                                      10.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(
                                      width: 88.w,
                                      child: UiText.text(
                                        state.depositWallet?.address ?? "",
                                        context.colorScheme.onPrimary,
                                        10.sp,
                                        fontWeight: FontWeight.w500,
                                        textAlign: TextAlign.end,
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ],
                        ),
                        Visibility(
                          visible: state.hasLoading,
                          child: SizedBox(
                            height: context.screenHeight - 180.w,
                            child: UiLoadingWidget(isFont: true),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
