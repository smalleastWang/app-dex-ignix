import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/domain/public/usecase/get_app_info_use_case.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';
import 'package:ignix/domain/shared/usecase/connect_websocket_use_case.dart';
import 'package:ignix/domain/shared/usecase/disconnect_websocket_use_case.dart';
import 'package:ignix/domain/shared/usecase/subscribe_topic_use_case.dart';
import 'package:ignix/domain/shared/usecase/unsubscribe_topic_use_case.dart';
import 'package:ignix/generated/app_localizations.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/service/account_cross_equity_service.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/account_trade_service.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/global_service.dart';
import 'package:ignix/service/network_latency_monitor_service.dart';
import 'package:ignix/service/public_trade_service.dart';
import 'package:ignix/service/trade_fill_service.dart';
import 'package:ignix/service/trading_config_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/service/websocket_dispatch_service_v1.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_state.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:ignix/ui/common/themes/dark_theme.dart';
import 'package:ignix/ui/common/themes/light_theme.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/common/themes/theme/theme_event.dart';
import 'package:ignix/ui/common/themes/theme/theme_state.dart';
import 'package:ignix/ui/common/widgets/loading/loading_widget.dart';
import 'package:ignix/ui/common/widgets/network_latency_listener.dart';
import 'package:ignix/ui/debug/talker_floating_button.dart';
import 'package:ignix/ui/settings_about_us/upload/download_manager.dart';
import 'package:ignix/ui/settings_about_us/upload/update_dialog.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:reown_appkit/appkit_modal.dart';
import 'package:toastification/toastification.dart';

import 'di/ui/build_context_service.dart';

class SurfApp extends StatefulWidget {
  const SurfApp({super.key});

  @override
  State<StatefulWidget> createState() => _SurfAppState();
}

class _SurfAppState extends State<SurfApp> with WidgetsBindingObserver {
  @override
  Widget build(BuildContext screenContext) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (screenUtilContext, child) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (themeContext, themeState) {
            return BlocBuilder<LanguageBloc, LanguageState>(
              builder: (languageContext, languageState) {
                return BlocBuilder<AuthBloc, AuthState>(
                  builder: (authContext, authState) {
                    return BlocBuilder<NetworkLineBloc, NetworkLineState>(
                      builder: (networkLineContext, networkLineState) {
                        final isDarkBrightness = themeState.isDarkBrightness;

                        return AnnotatedRegion<SystemUiOverlayStyle>(
                          value: SystemUiOverlayStyle(
                            statusBarColor: isDarkBrightness ? ColorName.backgroundDark : ColorName.backgroundLight,
                            statusBarBrightness: isDarkBrightness ? Brightness.dark : Brightness.light,
                            statusBarIconBrightness: isDarkBrightness ? Brightness.light : Brightness.dark,
                            systemNavigationBarColor:
                                isDarkBrightness ? ColorName.backgroundDark : ColorName.backgroundLight,
                            systemNavigationBarIconBrightness: isDarkBrightness ? Brightness.light : Brightness.dark,
                            systemStatusBarContrastEnforced: false,
                            systemNavigationBarContrastEnforced: false,
                          ),
                          child: MediaQuery(
                            data: MediaQuery.of(screenUtilContext).copyWith(textScaler: TextScaler.noScaling),
                            child: ToastificationWrapper(
                              config: ToastificationConfig(maxToastLimit: 1),
                              child: ReownAppKitModalTheme(
                                isDarkMode: isDarkBrightness,
                                themeData: ReownAppKitModalThemeData(
                                  darkColors: isDarkBrightness
                                      ? ReownAppKitModalColors.darkMode
                                      : ReownAppKitModalColors.lightMode,
                                ),
                                child: MaterialApp.router(
                                  onGenerateTitle: (routeContext) => "${routeContext.text.appName}${Env.appNameSuffix}",
                                  builder: (routeContext, child) => GestureDetector(
                                    onTap: () {
                                      FocusManager.instance.primaryFocus?.unfocus();
                                    },
                                    child: Stack(
                                      children: [
                                        LoadingWidget(child: NetworkLatencyListener(child: child!)),
                                        (Env.isSit || kDebugMode) ? TalkerFloatingButton() : SizedBox.shrink(),
                                        // (Env.isSit || kDebugMode) ? ProxyTalkerButton() : SizedBox.shrink(),
                                      ],
                                    ),
                                  ),
                                  theme: LightTheme.get(),
                                  darkTheme: DarkTheme.get(),
                                  themeMode: themeState.themeMode,
                                  locale: Locale(languageState.languageCode),
                                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                                  supportedLocales: AppLocalizations.supportedLocales,
                                  routerConfig: getIt<GoRouter>(),
                                  debugShowCheckedModeBanner: false,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    _onAppLaunch();
    // TODO: 先去掉检查更新 目前没有
    // _checkUpdate();
  }

  @override
  void dispose() {
    _onAppExit();
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state case AppLifecycleState.resumed) {
      _onAppResume();
    } else if (state case AppLifecycleState.paused || AppLifecycleState.hidden) {
      _onAppPause();
    }
  }

  void _onAppLaunch() async {
    // 先连接v1 再连接v2
    await getIt<ConnectWebSocketUseCase>().call(params: null);
    await getIt<WebsocketManagerV1>().connect();
    await getIt<SubscribeTopicUseCase>().call(params: AllTickerTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PublicTradeTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: UserAssetsTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PositionTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PoolTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: OpenOrdersTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: CrossEquityTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: TradeFillTopic.instance.value);

    await getIt<WebsocketDispatchService>().initialize();
    await getIt<WebsocketDispatchServiceV1>().initialize();
    await getIt<GlobalService>().initialize();
    await getIt<DecimalConfigService>().initialize();
    await getIt<PublicTradeService>().initialize();
    await getIt<UserAssetsService>().initialize();
    await getIt<AccountPositionService>().initialize();
    await getIt<AccountTradeService>().initialize();
    await getIt<CoinService>().initialize();
    await getIt<AccountCrossEquityService>().initialize();
    await getIt<TradingConfigService>().initialize();
    await getIt<TradeFillService>().initialize();
    getIt<NetworkLatencyBloc>().add(StartMonitoring());
    await getIt<NetworkLatencyMonitorService>().startMonitoring();
  }

  void _onAppExit() async {
    await getIt<UnsubscribeTopicUseCase>().call(params: AllTickerTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PublicTradeTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: UserAssetsTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PositionTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PoolTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: OpenOrdersTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: CrossEquityTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: TradeFillTopic.instance.value);
    await getIt<DisconnectWebSocketUseCase>().call(params: null);
    getIt<NetworkLatencyBloc>().add(StopMonitoring());
    getIt<NetworkLatencyMonitorService>().stopMonitoring();
  }

  void _onAppResume() async {
    await getIt<ConnectWebSocketUseCase>().call(params: null);
    await getIt<SubscribeTopicUseCase>().call(params: AllTickerTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PublicTradeTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: UserAssetsTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PositionTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: PoolTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: OpenOrdersTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: CrossEquityTopic.instance.value);
    await getIt<SubscribeTopicUseCase>().call(params: TradeFillTopic.instance.value);
    getIt<NetworkLatencyBloc>().add(StartMonitoring());
    await getIt<NetworkLatencyMonitorService>().startMonitoring();

    getIt<DecimalConfigService>().reloadAllData();
  }

  void _onAppPause() async {
    await getIt<UnsubscribeTopicUseCase>().call(params: AllTickerTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PublicTradeTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: UserAssetsTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PositionTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: PoolTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: OpenOrdersTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: CrossEquityTopic.instance.value);
    await getIt<UnsubscribeTopicUseCase>().call(params: TradeFillTopic.instance.value);
    await getIt<DisconnectWebSocketUseCase>().call(params: null);
    getIt<NetworkLatencyBloc>().add(StopMonitoring());
    getIt<NetworkLatencyMonitorService>().stopMonitoring();
  }

  @override
  void didChangePlatformBrightness() {
    final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
    context.read<ThemeBloc>().add(AutoSetBrightness(brightness));
  }

  Future<void> _checkUpdate() async {
    final currentVersionCode = int.parse((await RequestHeadersUtils.getVersionCode()).toString());

    final resp = await getIt<GetAppInfoUseCase>().call(params: null);
    resp.fold(
      (failure) {},
      (versionInfo) {
        if ((versionInfo.versionCode ?? 0) > currentVersionCode &&
            BuildContextService.navigatorKey.currentContext != null &&
            BuildContextService.navigatorKey.currentContext!.mounted) {
          showDialog(
            context: BuildContextService.navigatorKey.currentContext!,
            barrierDismissible: false,
            builder: (context) => UpdateDialog(
              versionInfo: versionInfo,
              onUpdate: (index) => DownloadManager.downloadAndInstall(
                  BuildContextService.navigatorKey.currentContext!, versionInfo, index == 1),
              onCancel: versionInfo.isForce == 1 ? null : () {},
            ),
          );
        }
      },
    );
  }
}
