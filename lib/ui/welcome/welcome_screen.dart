import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_event.dart';
import 'package:ignix/ui/common/shared/ui_alert_dialog.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/loading/loading_widget.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:ignix/ui/welcome/bloc/welcome_event.dart';
import 'package:ignix/ui/welcome/bloc/welcome_state.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:reown_appkit/reown_appkit.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

import 'bloc/welcome_bloc.dart';

class WelcomeScreen extends StatefulWidget {
  final LoginLocation loginLocation;

  const WelcomeScreen({super.key, required this.loginLocation});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final WelcomeBloc _welcomeBloc = getIt<WelcomeBloc>();
  late final ReownAppKitModal _wcModal = ReownAppKitModal(
    projectId: Env.wcProjectId,
    metadata: const PairingMetadata(
      name: 'IGNIX',
      description: 'IGNIX description',
      url: 'https://v2.surf.one/',
      icons: ['https://v2.surf.one/favicon.ico'],
      redirect: Redirect(
        native: 'surf://wc',
        universal: null,
      ),
    ),
    optionalNamespaces: {
      // 以太坊配置
      'eip155': RequiredNamespace(
        chains: ['eip155:1'],
        methods: ['personal_sign'],
        events: ['accountsChanged', 'proposal_event'],
      ),
      // Solana配置
      'solana': RequiredNamespace(
        chains: ['solana:mainnet'],
        methods: ['personal_sign'],
        events: ['accountChanged', 'proposal_event'],
      ),
    },
    context: context,
    // logLevel: LogLevel.all,
  );

  String? get _address =>
      _wcModal.session?.getAddress(NetworkUtils.eip155) ?? _wcModal.session?.getAddress(NetworkUtils.solana);

  bool _isConnected = false;

  @override
  void dispose() {
    if (_wcModal.isConnected == true) _wcModal.disconnect();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    // _wcModal.init();
    // _wcModal.addListener(_listener);
  }

  Future<void> _listener() async {
    if (_isConnected && _address != null && _wcModal.isConnected == true && _wcModal.session != null) {
      _isConnected = false;
      _gotoNonce();
    }
  }

  Future<String?> _getSignature(String message) async {
    try {
      final session = _wcModal.session;
      if (session != null) {
        /// 打开第三方钱包
        final nativeUrl = session.peer?.metadata.redirect?.native;
        final universalUrl = session.peer?.metadata.redirect?.universal;
        String? url =
            nativeUrl?.isNotEmpty == true ? nativeUrl : (universalUrl?.isNotEmpty == true ? universalUrl : null);
        final isOpen = url != null ? await launchUrl(Uri.parse(url)) : false;

        if (isOpen && _address != null) {
          return await _wcModal.request(
            topic: session.topic,
            chainId: session.chainId,
            request: SessionRequestParams(
              method: 'personal_sign',
              params: [message, _address],
            ),
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('[WalletConnect] 签名失败: $e');
      }
    }
    return null;
  }

  Future<void> _gotoNonce() async {
    if (_wcModal.isOpen == true) {
      _wcModal.closeModal();
    }

    final address = _address;
    if (address != null) {
      _welcomeBloc.add(WelcomeEvent.nonce(
        address: address,
      ));
    } else {
      _welcomeBloc.add(WelcomeEvent.failureMessage(failureMessage: "address not"));
    }
  }

  Future<void> _gotoLogin(String nonce) async {
    var address = _address;
    var signature = await _getSignature(nonce);
    if (address != null && signature != null) {
      _welcomeBloc.add(WelcomeEvent.login(
        address: address,
        signature: signature,
      ));
    } else {
      _welcomeBloc.add(WelcomeEvent.failureMessage(failureMessage: "signature failure"));
    }
  }

  Future<void> _connectWallet() async {
    if (!_wcModal.status.isInitialized) {
      UiAlertDialog.show(
          title: context.text.wc_login_issue_detected,
          content: context.text.wc_try_vpn,
          butCancel: context.text.wc_other_methods,
          butDone: context.text.retry,
          onDone: () {
            UiAlertDialog.disLoading();
            _wcModal.reconnectRelay();
          });
    } else {
      if (_wcModal.isConnected == true) {
        _gotoNonce();
      } else {
        _isConnected = true;
        _wcModal.openModalView();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _welcomeBloc,
      child: BlocListener<WelcomeBloc, WelcomeState>(
        listener: (context, state) async {
          if (state.isLoading) {
            showLoading(context, message: context.text.login_with_email_verify_logging);
          } else {
            dismissLoading(context);

            if (state.failureMessage != null) {
              toastification.show(
                context: context,
                type: ToastificationType.error,
                style: ToastificationStyle.flatColored,
                title: Text(state.failureMessage ?? ""),
                alignment: Alignment.topCenter,
                autoCloseDuration: const Duration(seconds: 4),
                borderRadius: BorderRadius.circular(12.0),
              );
            } else if (state.nonce != null) {
              _gotoLogin(state.nonce!);
            } else {
              context.read<AuthBloc>().add(AuthEvent.login());
              context.read<AccountBloc>().add(AccountEvent.refreshAccountInfo());

              if (context.mounted) {
                if (widget.loginLocation == LoginLocation.inOther) {
                  Navigator.of(context).pop();
                } else {
                  MainScreenRoute().go(context);
                }
              }
            }
          }
        },
        child: ChangeNotifierProvider<ReownAppKitModal>(
            create: (_) => _wcModal,
            builder: (context, child) {
              return Scaffold(
                appBar: AppBar(),
                body: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: context.themeImgStyles.loginLogo.svg(
                            width: 358.w,
                            height: 358.w,
                          ),
                        ),
                        Spacer(),
                        context.text.welcome_welcome_to_surf
                            .toText(context.colorScheme.onPrimary, 20.sp, fontWeight: FontWeight.w600),
                        UiSizeBox.gapVertical(24.w),
                        UiButton.btnOfStyle1(
                          context,
                          height: 48.w,
                          title: context.text.welcome_email_login,
                          fontSize: 16.sp,
                          onPressed: () =>
                              LoginWithEnterEmailScreenRoute(loginLocation: LoginLocation.inWelcome).push(context),
                        ),
                        UiSizeBox.gapVertical(12.w),
                        UiButton.btnOfStyle1(
                          context,
                          height: 48.w,
                          title: context.text.login_desktop,
                          fontSize: 16.sp,
                          onPressed: () =>
                              LinkDesktopWalletScreenRoute(loginLocation: LoginLocation.inWelcome).push(context),
                        ),
                        UiSizeBox.gapVertical(16.w),
                        if (true) ...[
                          Row(
                            children: [
                              Expanded(
                                child: DottedLine(
                                  lineThickness: 1.w,
                                  dashColor: ColorName.ff242424,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: context.text.login_coming_soon.toText(
                                  ColorName.ff929292,
                                  12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Expanded(
                                child: DottedLine(
                                  lineThickness: 1.w,
                                  dashColor: ColorName.ff242424,
                                ),
                              ),
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                        ],
                        InkWell(
                          // onTap: _connectWallet,
                          child: Container(
                            height: 48.w,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(12.w)),
                              border: Border.all(color: context.themeColors.line, width: 1.w),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      // 最底层：Trust
                                      Positioned(
                                        left: 51.w,
                                        child: SizedBox(
                                          width: 20.w,
                                          height: 20.w,
                                          child: Assets.images_icons_ic_wallet_trust.svg(width: 20.w, height: 20.w),
                                        ),
                                      ),
                                      // Phantom 在 Trust 上面
                                      Positioned(
                                        left: 34.w,
                                        child: SizedBox(
                                          width: 20.w,
                                          height: 20.w,
                                          child: Assets.images_icons_ic_wallet_phantom.svg(width: 20.w, height: 20.w),
                                        ),
                                      ),
                                      // OKX 在 Phantom 上面
                                      Positioned(
                                        left: 17.w,
                                        child: SizedBox(
                                          width: 20.w,
                                          height: 20.w,
                                          child: Assets.images_icons_ic_wallet_okx.svg(width: 20.w, height: 20.w),
                                        ),
                                      ),
                                      // 最顶层：Metamask
                                      Positioned(
                                        left: 0,
                                        child: SizedBox(
                                          width: 20.w,
                                          height: 20.w,
                                          child: Assets.images_icons_ic_wallet_metamask.svg(width: 20.w, height: 20.w),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                context.text.welcome_connect_wallet.toText(
                                  context.watch<ReownAppKitModal>().status.isInitialized
                                      ? ColorName.white
                                      : context.colorScheme.onSecondary,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                        ),
                        UiSizeBox.gapVertical(20.w),
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
