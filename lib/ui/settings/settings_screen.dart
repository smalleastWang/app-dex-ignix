import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/not_login_widget.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/settings/bloc/settings_bloc.dart';
import 'package:ignix/ui/settings/bloc/settings_event.dart';
import 'package:ignix/ui/settings/bloc/settings_state.dart';
import 'package:ignix/ui/settings_edit/settings_edit_nickname.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isCopyAddress = false;

  bool _isCopyAccountId = false;

  Timer? _timerCopyAddress;

  Timer? _timerCopyAccountId;

  @override
  void dispose() {
    _timerCopyAddress?.cancel();
    _timerCopyAccountId?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SettingsBloc>(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Assets.images_icons_ic_back
                .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
            onPressed: () => context.pop(),
          ),
          title: Text(context.text.settings),
          centerTitle: true,
        ),
        body: SafeArea(
          child: BlocSelector<AccountBloc, AccountState, bool>(
            selector: (state) => state.isLogin,
            builder: (context, isLogin) {
              return Column(
                children: [
                  if (isLogin) ...[_bulidHeader(context), _bulidUserInfo(context)],
                  if (!isLogin) ...[_bulidNotLoginHeader(context)],
                  _bulidContent(context),
                  if (isLogin) _buttonLogout(context),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _bulidNotLoginHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: NotLoginWidget(isShowTitle: false),
    );
  }

  Widget _bulidHeader(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, AccountInfo>(
      selector: (state) => state.accountInfo,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                // onTap: () => SettingsEditAvatarSheet.showEditAvatar(context),
                // child: CachedNetworkImage(
                //   imageUrl: state.accountId ?? "",
                //   width: 54.w,
                //   height: 54.w,
                //   fit: BoxFit.cover,
                //   placeholder: (context, url) => Assets.images_icons_ic_setting_face.svg(
                //     width: 54.w,
                //     height: 54.w,
                //   ),
                //   errorWidget: (context, url, error) => Assets.images_icons_ic_setting_face.svg(
                //     width: 54.w,
                //     height: 54.w,
                //   ),
                // ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.w),
                  child: Assets.images_icons_ic_setting_face.image(
                    width: 54.w,
                    height: 54.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              UiSizeBox.gapHorizontal(12.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        UiText.text(
                          state.nickname ?? "",
                          context.colorScheme.onPrimary,
                          14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        InkWell(
                          onTap: () => SettingsEditNicknameSheet.showEditNickname(context),
                          child: SizedBox(
                            width: 30.w,
                            child: Assets.images_icons_ic_edit.svg(
                              width: 16.w,
                              height: 16.w,
                            ),
                          ),
                        ),
                      ],
                    ),
                    UiSizeBox.gapVertical(12.w),
                    Row(
                      children: [
                        UiText.text(
                          context.text.settings_uid,
                          context.colorScheme.onSecondary,
                          12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        UiSizeBox.gapHorizontal(4.w),
                        UiText.text(
                          state.thirdParty?.accountId ?? "",
                          context.colorScheme.onPrimary,
                          12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: state.thirdParty?.accountId ?? ""));
                            _timerCopyAccountId?.cancel();
                            _timerCopyAccountId = Timer(Duration(seconds: 3), () {
                              setState(() {
                                _isCopyAccountId = false;
                              });
                            });
                            setState(() {
                              _isCopyAccountId = true;
                            });
                          },
                          child: SizedBox(
                            width: 30.w,
                            child: _isCopyAccountId
                                ? Assets.images_icons_ic_arrow_selected.svg(
                                    width: 16.w,
                                    height: 16.w,
                                  )
                                : Assets.images_icons_ic_copy.svg(
                                    width: 16.w,
                                    height: 16.w,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bulidContent(BuildContext context) {
    return Expanded(
      child: UiSize.screenPaddingHorizontal(
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UiSizeBox.gapVertical(24.w),
              // UiListItem.listItem(
              //     context,
              //   leading: Assets.images_icons_ic_setting_referrals,
              //   title: context.text.referrals,
              //   trailing: context.text.referrals_earn_commissions,
              //   onTap: () => ReferralsScreenRoute().push(context),
              // ),
              UiListItem.listItem(
                context,
                leading: Assets.images_icons_ic_setting_preference,
                title: context.text.settings_preference,
                onTap: () => SettingsPreferenceScreenRoute().push(context),
              ),
              BlocSelector<NetworkLineBloc, NetworkLineState, int>(
                selector: (state) => state.index,
                builder: (context, index) {
                  return UiListItem.listItem(
                    context,
                    leading: Assets.images_icons_ic_network_line,
                    title: context.text.settings_network_line,
                    trailing: context.text.settings_line_num(index),
                    onTap: () => SettingsNetworkLineScreenRoute().push(context),
                  );
                },
              ),
              // UiListItem.listItem(
              //    context,
              //   leading: Assets.images_icons_ic_setting_security,
              //   title: context.text.settings_security,
              //   onTap: () => SettingsSecurityScreenRoute().push(context),
              // ),
              // UiListItem.listItem(
              //    context,
              //   leading: Assets.images_icons_ic_setting_notification,
              //   title: context.text.settings_notification_settings,
              //   onTap: () => SettingsNotificationScreenRoute().push(context),
              // ),
              UiListItem.listItem(
                context,
                leading: Assets.images_icons_ic_setting_support,
                title: context.text.settings_support,
                onTap: () => SettingsSupportScreenRoute().push(context),
              ),
              BlocSelector<SettingsBloc, SettingsState, String>(
                selector: (state) => state.version,
                builder: (context, value) {
                  return UiListItem.listItem(
                    context,
                    leading: Assets.images_icons_ic_setting_about_us,
                    title: context.text.settings_about_us,
                    trailing: value,
                    onTap: () => SettingsAboutUsScreenRoute().push(context),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buttonLogout(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: UiButton.btnOfStyle1(
            context,
            title: context.text.settings_log_out,
            height: 48.w,
            fontSize: 16.sp,
            backgroundColor: context.themeColors.line,
            fontColor: context.colorScheme.onPrimary,
            onPressed: () {
              // WelcomeScreenRoute(loginLocation: LoginLocation.inWelcome).go(context);
              context.read<SettingsBloc>().add(SettingsEvent.logout(context.read<AccountBloc>()));
            },
          ),
        );
      },
    );
  }

  Widget _bulidUserInfo(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, AccountInfo>(
      selector: (state) => state.accountInfo,
      builder: (context, accountInfo) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: context.colorScheme.secondary,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            // children: context.read<WalletConnectProvider>().isConnected
            children: accountInfo.registerType == "wallet"
                ? [
                    _bulidUserInfoList(
                      context,
                      context.text.settings_account_type,
                      context.text.settings_wallet,
                      colorOfContent: context.colorScheme.primary,
                      isShowBkg: true,
                    ),
                    // if (accountInfo.svmAccount?.isNotEmpty == true) ...[
                    //   UiSizeBox.gapVertical(12.w),
                    //   _bulidUserInfoList(
                    //     context,
                    //     context.text.settings_account_wallet,
                    //     accountInfo.svmAccount ?? "",
                    //     isCopy: _isCopyAccountWallet,
                    //     onTap: () {
                    //       Clipboard.setData(ClipboardData(text: accountInfo.svmAccount ?? ""));
                    //       _timerCopyAccountWallet?.cancel();
                    //       _timerCopyAccountWallet = Timer(Duration(seconds: 3), () {
                    //         setState(() {
                    //           _isCopyAccountWallet = false;
                    //         });
                    //       });
                    //       setState(() {
                    //         _isCopyAccountWallet = true;
                    //       });
                    //     },
                    //   ),
                    // ],
                    if (accountInfo.address != null) ...[
                      UiSizeBox.gapVertical(12.w),
                      _bulidUserInfoList(
                        context,
                        context.text.settings_account_wallet,
                        accountInfo.address ?? "",
                        colorOfContent: context.colorScheme.primary,
                        isCopy: _isCopyAddress,
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: accountInfo.address ?? ""));
                          _timerCopyAddress?.cancel();
                          _timerCopyAddress = Timer(Duration(seconds: 3), () {
                            setState(() {
                              _isCopyAddress = false;
                            });
                          });
                          setState(() {
                            _isCopyAddress = true;
                          });
                        },
                      ),
                    ],
                  ]
                : [
                    _bulidUserInfoList(
                      context,
                      context.text.settings_account_type,
                      context.text.settings_email,
                      colorOfContent: context.themeColors.email,
                      isShowBkg: true,
                    ),
                    UiSizeBox.gapVertical(12.w),
                    _bulidUserInfoList(
                      context,
                      "${context.text.settings_email}:",
                      (accountInfo.email?.isNotEmpty == true ? accountInfo.email : accountInfo.address) ?? "",
                      isCopy: _isCopyAddress,
                      onTap: () {
                        Clipboard.setData(ClipboardData(
                            text: (accountInfo.email?.isNotEmpty == true ? accountInfo.email : accountInfo.address) ??
                                ""));
                        _timerCopyAddress?.cancel();
                        _timerCopyAddress = Timer(Duration(seconds: 3), () {
                          setState(() {
                            _isCopyAddress = false;
                          });
                        });
                        setState(() {
                          _isCopyAddress = true;
                        });
                      },
                    ),
                  ],
          ),
        );
      },
    );
  }

  Widget _bulidUserInfoList(
    BuildContext context,
    String title,
    String content, {
    bool? isShowBkg,
    Color? colorOfContent,
    bool? isCopy,
    GestureTapCallback? onTap,
  }) {
    return Row(
      children: [
        UiText.text(
          title,
          context.colorScheme.onSecondary,
          12.sp,
          fontWeight: FontWeight.w400,
        ),
        Spacer(),
        SizedBox(
          width: 200.w,
          child: Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: isShowBkg == true ? EdgeInsets.only(left: 6.w, top: 2.w, right: 6.w, bottom: 2.w) : null,
              decoration: isShowBkg == true
                  ? BoxDecoration(
                      color: colorOfContent?.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2.w),
                    )
                  : null,
              child: UiText.text(
                content,
                colorOfContent ?? context.colorScheme.onPrimary,
                12.sp,
                fontWeight: FontWeight.w400,
                maxLines: 1,
              ),
            ),
          ),
        ),
        if (onTap != null)
          InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 30.w,
              child: isCopy == true
                  ? Assets.images_icons_ic_arrow_selected.svg(
                      width: 16.w,
                      height: 16.w,
                    )
                  : Assets.images_icons_ic_copy.svg(
                      width: 16.w,
                      height: 16.w,
                    ),
            ),
          ),
      ],
    );
  }
}
