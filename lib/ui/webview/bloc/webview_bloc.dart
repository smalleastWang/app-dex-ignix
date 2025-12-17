import 'dart:convert';

import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/trade/trade_screen.dart';
import 'package:ignix/ui/webview/bloc/webview_event.dart';
import 'package:ignix/ui/webview/bloc/webview_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:toastification/toastification.dart';
import 'package:flutter/material.dart';

class WebviewBloc extends Bloc<WebviewEvent, WebviewState> {
  WebviewBloc() : super(const WebviewState()) {
    on<Initialize>(_onInitialize);
    on<LoadUrl>(_onLoadUrl);
    on<SetTitle>(_onSetTitle);
  }

  WebViewController? _webViewController;

  Future<void> _onInitialize(Initialize event, Emitter<WebviewState> emit) async {
    PlatformWebViewCookieManagerCreationParams params = const PlatformWebViewCookieManagerCreationParams();

    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewCookieManagerCreationParams.fromPlatformWebViewCookieManagerCreationParams(params);
    } else if (WebViewPlatform.instance is AndroidWebViewPlatform) {
      params = AndroidWebViewCookieManagerCreationParams.fromPlatformWebViewCookieManagerCreationParams(params);
    }

    final WebViewCookieManager webViewCookieManager = WebViewCookieManager.fromPlatformCreationParams(params);
    webViewCookieManager.clearCookies();

    late final PlatformWebViewControllerCreationParams params2;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params2 = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params2 = const PlatformWebViewControllerCreationParams();
    }

    _webViewController = WebViewController.fromPlatformCreationParams(params2);
    emit(state.copyWith(controller: _webViewController));
    _webViewController?.clearCache();
    _webViewController?.clearLocalStorage();

    if (_webViewController?.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(false);
      (_webViewController?.platform as AndroidWebViewController).setMediaPlaybackRequiresUserGesture(false);
    }

    _webViewController
      ?..setBackgroundColor(
          BuildContextService.getGlobalBuildContext()?.themeColors.background ?? ColorName.backgroundDark)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (String url) {
          _webViewController?.getTitle().then((title) {
            add(WebviewEvent.setTitle(title ?? ""));
          });
        },
      ))
      ..addJavaScriptChannel(
        'AppBridge',
        onMessageReceived: (JavaScriptMessage message) {
          final data = jsonDecode(message.message);
          // 活动页面立即交易
          final ctx = BuildContextService.getGlobalBuildContext();
          if (data['action'] == 'activityTrade') {
            if (ctx == null) return;
            TradeScreenRoute().go(ctx);
            Future.delayed(const Duration(milliseconds: 150), () {
              // 打开交易界面后，延迟150毫秒后，将打开交易界面的标志位设置为true
              TradeUiBridge.openPanel.value = true;
            });
          // 节点页面 购买
          } else if (data['action'] == 'purchaseNode') {
            if (ctx == null) return;
            toastification.show(
              context: ctx,
              type: ToastificationType.info,
              style: ToastificationStyle.flat,
              title: Text(ctx.text.node_buy_tips),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 3),
            );
            // final ctx = BuildContextService.getGlobalBuildContext();
            // if (ctx == null) return;
            // ProfileChooseNetworkSheet.show(
            //   ctx,
            //   [
            //     CoinChainItem(
            //       id: 1,
            //       name: 'BSC',
            //       address: Env.bnbNodeAddress,
            //     ),
            //     CoinChainItem(
            //       id: 2,
            //       name: 'JuChain',
            //       address: Env.juNodeAddress,
            //     ),
            //   ],
            //   TransferActionType.deposit,
            //   // coinChain: state.chain,
            //   onTap: (CoinChainItem chain) {
            //     // data  { levelId: number; quantity: number; userId: string }
            //   },
            // );
          }

        }
      )
      ..loadRequest(event.uri);
  }

  Future<void> _onLoadUrl(LoadUrl event, Emitter<WebviewState> emit) async {
    _webViewController?.loadRequest(event.uri);
  }

  Future<void> _onSetTitle(SetTitle event, Emitter<WebviewState> emit) async {
    emit(state.copyWith(title: event.title));
  }
}
