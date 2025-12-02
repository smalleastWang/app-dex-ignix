import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/decimal_auto_calculator.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/open_order_type_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_state.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/common/widgets/debounced_elevated_button.dart';
import 'package:ignix/ui/common/widgets/network_latency_check_mixin.dart';
import 'package:ignix/ui/common/widgets/number_seek_bar_widget.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_bloc.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_event.dart';
import 'package:ignix/ui/discover/widget/trade_widget.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/bottomsheet/adjust_leverage/adjust_leverage_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/collateral_selector/collateral_selector_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/fee_mode/fee_mode_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/margin_mode/margin_mode_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/open_order_confirm/open_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/position_mode/position_mode_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/settings/settings_bottom_sheet.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_bloc.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_event.dart';
import 'package:ignix/ui/trade/order_book/tab_order_book_screen.dart';
import 'package:ignix/ui/trade/widget/k_line/k_line_chart_widget.dart';
import 'package:ignix/ui/trade/widget/pair_info_and_favorite_widget.dart';
import 'package:ignix/ui/trade/widget/popup_limit_market_selector.dart';
import 'package:ignix/ui/trade/widget/popup_open_order_position_size_or_collateral_value_selector.dart';
import 'package:ignix/ui/trade/widget/popup_price_pnl_selector.dart';
import 'package:ignix/ui/trade/widget/price_info_widget.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_event.dart';
import 'package:ignix/ui/trade_active_position/tab_active_position_screen.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_bloc.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_event.dart';
import 'package:ignix/ui/trade_open_order/tab_open_order_screen.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TradeScreen extends StatefulWidget {
  final String? pairId;

  const TradeScreen({super.key, this.pairId});

  @override
  State<StatefulWidget> createState() => _TradeScreenState();
}

class _TradeScreenState extends State<TradeScreen> with NetworkLatencyCheckMixin {
  int _currentIndex = 0;
  bool _isTradePanelVisible = false;
  bool _isTpSlChecked = false;
  bool _isOpenMode = true;

  double? _openOrderCollateralSeekBarValue;
  bool _didPrefillCollateralAmountOfU = false;
  bool _didPrefillClosePositionSize = false;

  final GlobalKey _keyMarketLimitSwitch = GlobalKey();
  final GlobalKey _keyOpenOrderType = GlobalKey();
  final GlobalKey _keyTakeProfit = GlobalKey();
  final GlobalKey _keyStopLoss = GlobalKey();

  final TextEditingController _limitPriceTextController = TextEditingController();
  final TextEditingController _collateralTextController = TextEditingController();
  final TextEditingController _takeProfitTextController = TextEditingController();
  final TextEditingController _stopLossTextController = TextEditingController();
  final TextEditingController _closePositionTextController = TextEditingController();

  final FocusNode _limitPriceFocusNode = FocusNode();
  final FocusNode _collateralFocusNode = FocusNode();
  final FocusNode _takeProfitFocusNode = FocusNode();
  final FocusNode _stopLossFocusNode = FocusNode();
  final FocusNode _closePositionFocusNode = FocusNode();

  late TradeBloc _tradeBloc;

  @override
  void initState() {
    _tradeBloc = getIt<TradeBloc>();

    super.initState();
  }

  @override
  void didUpdateWidget(covariant TradeScreen oldWidget) {
    _tradeBloc.add(TradeEvent.initialize(widget.pairId));
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _limitPriceTextController.dispose();
    _collateralTextController.dispose();
    _takeProfitTextController.dispose();
    _stopLossTextController.dispose();
    _closePositionTextController.dispose();

    _limitPriceFocusNode.dispose();
    _collateralFocusNode.dispose();
    _takeProfitFocusNode.dispose();
    _stopLossFocusNode.dispose();
    _closePositionFocusNode.dispose();

    _tradeBloc.close();

    super.dispose();
  }

  void _switchTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _toggleTradePanelVisible() {
    setState(() {
      _isTradePanelVisible = !_isTradePanelVisible;
    });
  }

  void _toggleTpSlMode() {
    setState(() {
      _isTpSlChecked = !_isTpSlChecked;
    });
    context.read<TradeBloc>().add(TradeEvent.updateTakeProfit(""));
    context.read<TradeBloc>().add(TradeEvent.updateStopLoss(""));
  }

  void _toggleTradeModeToOpen() {
    setState(() {
      _isOpenMode = true;
    });
  }

  void _toggleTradeModeToClose() {
    setState(() {
      _isOpenMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, bool>(
      selector: (state) => state.futureFlag,
      builder: (context, futureFlag) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<TradeBloc>(create: (context) => _tradeBloc..add(TradeEvent.initialize(widget.pairId))),
            BlocProvider<ActivePositionBloc>(
              create: (context) => getIt<ActivePositionBloc>()..add(ActivePositionEvent.initial()),
            ),
            BlocProvider<OpenOrderBloc>(create: (context) => getIt<OpenOrderBloc>()..add(OpenOrderEvent.initial())),
            BlocProvider<OrderBookBloc>(create: (context) => getIt<OrderBookBloc>()..add(OrderBookEvent.initial(pairId: widget.pairId))),
            BlocProvider<PublicTradeBloc>(
              create: (context) => getIt<PublicTradeBloc>()..add(PublicTradeEvent.initialize()),
            ),
          ],
          child: BlocBuilder<TradeBloc, TradeState>(
            builder: (context, tradeState) {
              
              return BlocListener<NetworkLineBloc, NetworkLineState>(
                listener: (context, state) {
                  _tradeBloc.add(
                    TradeEvent.initialize(
                      tradeState.uiNeedShowParams?.pairInfo?.pairId ?? TradeConfigConstants.defaultBtcUsdtPairId,
                    ),
                  );
                },
                listenWhen: (previous, current) {
                  return previous.index != current.index;
                },
                child: BlocListener<AuthBloc, AuthState>(
                  listenWhen: (previous, current) {
                    return previous.isLoggedIn != current.isLoggedIn;
                  },
                  listener: (context, authState) {
                    _tradeBloc.add(
                      TradeEvent.initialize(
                        tradeState.uiNeedShowParams?.pairInfo?.pairId ?? TradeConfigConstants.defaultBtcUsdtPairId,
                      ),
                    );
                    context.read<OpenOrderBloc>().add(OpenOrderEvent.initial());
                    context.read<ActivePositionBloc>().add(ActivePositionEvent.initial());
                  },
                  child: SafeArea(
                    child: BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, authState) {
                        return BlocListener<TradeBloc, TradeState>(
                          listener: (context, state) {
                            final message = state.message;
                            if (message == null) return;
                            final type = message.type;
                            if (type == null || type is! TradeMessageType) return;

                            if (type == TradeMessageType.failureFetchData) {
                              context.read<NetworkLatencyBloc>().add(NetworkLatencyEvent.manualTriggerLatencyTooHigh());
                            } else {
                              final currentRoute = GoRouter.of(
                                context,
                              ).routerDelegate.currentConfiguration.uri.toString();
                              if (currentRoute.contains(AppRoutes.trade)) {
                                context.showToast(message, extra: message.extra);
                              }
                            }
                          },
                          child: _buildContent(context, authState, tradeState, futureFlag),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, AuthState authState, TradeState tradeState, bool futureFlag) {
    return Column(
      children: [
        // pair / favorite
        UiSizeBox.gapVertical(10.w),
        PairInfoAndFavoriteWidget(),
        Expanded(
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 56.w,
                child: ExtendedNestedScrollView(
                  onlyOneScrollInBody: true,
                  headerSliverBuilder: (context, innerScrolled) => [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          // Ticker / funding fee rate
                          PriceInfoWidget(),

                          // K line
                          ClipRect(
                            child: SizedBox(
                              height: 310.w,
                              child: Builder(
                                builder: (context) {
                                  return KLineChartWidget(
                                    data: tradeState.uiNeedShowParams?.kLineData ?? [],
                                    decimal: tradeState.uiNeedShowParams?.pairInfo?.priceDecimal ??
                                        DecimalAutoCalculator.calculate(
                                            tradeState.uiNeedShowParams?.pairInfo?.tradePairPrice?.price),
                                    currentGranularity: tradeState.uiNeedShowParams?.kLineGranularity,
                                    currentMainIndicator: tradeState.uiNeedShowParams?.kLineMainIndicator,
                                    currentSubIndicator: tradeState.uiNeedShowParams?.kLineSubIndicator,
                                    currentCandlestickStyle: tradeState.uiNeedShowParams?.kLineCandlestickStyle,
                                    onGranularityChanged: (value) {
                                      _tradeBloc.add(TradeEvent.updateKLineGranularity(value));
                                    },
                                    onMainIndicatorChanged: (value) {
                                      _tradeBloc.add(TradeEvent.updateKLineMainIndicator(value));
                                    },
                                    onSubIndicatorChanged: (value) {
                                      _tradeBloc.add(TradeEvent.updateKLineSubIndicator(value));
                                    },
                                    onCandlestickStyleChanged: (value) {
                                      _tradeBloc.add(TradeEvent.updateKLineCandlestickStyle(value));
                                    },
                                    onFocusPriceChanged: (value) {
                                      context.read<TradeBloc>().add(TradeEvent.updateLimitOrderPrice(value.toString()));
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  body: Column(
                    children: [
                      // Active Positions / Open Orders
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Stack(
                          fit: StackFit.loose,
                          children: [
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Divider(color: context.themeColors.divider, height: 0.5.w),
                            ),
                            Row(
                              children: [
                                if (futureFlag)
                                  InkWell(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: _currentIndex == 0
                                            ? Border(
                                                bottom: BorderSide(color: context.themeColors.tabIndicator, width: 2.w),
                                              )
                                            : null,
                                      ),
                                      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                      alignment: Alignment.bottomCenter,
                                      child: context.text.discover_public_trade.toText(
                                        _currentIndex == 0
                                            ? context.themeColors.tabSelectedText
                                            : context.themeColors.tabUnselectedText,
                                        12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onTap: () async {
                                      if (_currentIndex == 0) return;

                                      getIt<ActivePositionBloc>().add(ActivePositionEvent.initial());
                                      _switchTab(0);
                                    },
                                  ),
                                if (!futureFlag) ...[
                                  InkWell(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: _currentIndex == 0
                                            ? Border(
                                                bottom: BorderSide(color: context.themeColors.tabIndicator, width: 2.w),
                                              )
                                            : null,
                                      ),
                                      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                      alignment: Alignment.bottomCenter,
                                      child: context.text.trade_active_positions.toText(
                                        _currentIndex == 0
                                            ? context.themeColors.tabSelectedText
                                            : context.themeColors.tabUnselectedText,
                                        12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onTap: () async {
                                      if (_currentIndex == 0) return;
                                      getIt<ActivePositionBloc>().add(ActivePositionEvent.initial());
                                      _switchTab(0);
                                    },
                                  ),
                                  UiSizeBox.gapHorizontal(12.w),
                                  InkWell(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: _currentIndex == 1
                                            ? Border(
                                                bottom: BorderSide(color: context.themeColors.tabIndicator, width: 2.w),
                                              )
                                            : null,
                                      ),
                                      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                      alignment: Alignment.bottomCenter,
                                      child: context.text.trade_open_orders.toText(
                                        _currentIndex == 1
                                            ? context.themeColors.tabSelectedText
                                            : context.themeColors.tabUnselectedText,
                                        12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onTap: () async {
                                      if (_currentIndex == 1) return;

                                      getIt<OpenOrderBloc>().add(OpenOrderEvent.initial());
                                      _switchTab(1);
                                    },
                                  ),
                                  UiSizeBox.gapHorizontal(12.w),
                                  InkWell(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: _currentIndex == 2
                                            ? Border(
                                                bottom: BorderSide(color: context.themeColors.tabIndicator, width: 2.w),
                                              )
                                            : null,
                                      ),
                                      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                      alignment: Alignment.bottomCenter,
                                      child: context.text.trade_order_book.toText(
                                        _currentIndex == 2
                                            ? context.themeColors.tabSelectedText
                                            : context.themeColors.tabUnselectedText,
                                        12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onTap: () async {
                                      if (_currentIndex == 2) return;
                                      context.read<OrderBookBloc>().add(
                                        OrderBookEvent.initial(
                                          pairId: tradeState.uiNeedShowParams?.pairInfo?.pairId ?? TradeConfigConstants.defaultBtcUsdtPairId,
                                        ),
                                      );
                                      _switchTab(2);
                                    },
                                  ),
                                ],
                                Spacer(),
                                BlocSelector<TradeBloc, TradeState, String?>(
                                  selector: (TradeState state) {
                                    final quoteTokenName =
                                        state.uiNeedShowParams?.pairInfo?.quoteToken.ifNullOrEmpty("").toUpperCase();
                                    final baseTokenName =
                                        state.uiNeedShowParams?.pairInfo?.baseToken.ifNullOrEmpty("").toUpperCase();

                                    if (baseTokenName.isNullOrEmpty() || quoteTokenName.isNullOrEmpty()) {
                                      return null;
                                    }

                                    final isDarkBrightness = context.read<ThemeBloc>().state.isDarkBrightness;

                                    String url = "${Env.calculatorUrl}?type=$baseTokenName$quoteTokenName&l=${context.read<LanguageBloc>().state.languageCode}&colorMode=${isDarkBrightness ? "dark" : "light"}";
                                    return url;
                                  },
                                  builder: (BuildContext context, String? url) {
                                    return InkWell(
                                      onTap: url == null
                                          ? null
                                          : () {
                                              WebviewScreenRoute(uri: Uri.parse(url)).push(context);
                                            },
                                      child: Container(
                                        padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                        child: Assets.images_icons_ic_calculator.svg(
                                          width: 16.w,
                                          height: 16.w,
                                          fit: BoxFit.cover,
                                          colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                if (!futureFlag) ...[
                                  UiSizeBox.gapHorizontal(12.w),
                                  InkWell(
                                    child: Container(
                                      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
                                      child: Assets.images_icons_ic_trade_history.svg(
                                        width: 16.w,
                                        height: 16.w,
                                        fit: BoxFit.cover,
                                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                      ),
                                    ),
                                    onTap: () {
                                      if (context.read<AuthBloc>().state.isLoggedIn) {
                                        RecordScreenRoute().push(context);
                                      } else {
                                        WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                                      }
                                    },
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: futureFlag
                            ? Padding(padding: EdgeInsets.all(16.w).copyWith(bottom: 0), child: const TradeWidget())
                            : Padding(
                                padding: EdgeInsets.all(16.w).copyWith(bottom: 0),
                                child: IndexedStack(
                                  index: _currentIndex,
                                  children: [TabActivePositionScreen(), TabOpenOrderScreen(), TabOrderBookScreen()],
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!futureFlag)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _buildTradeAndSettings(context),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Visibility(
                  visible: _isTradePanelVisible,
                  child: _buildTradePanel(context, authState, tradeState),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTradeAndSettings(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
      height: 56.w,
      decoration: BoxDecoration(
        color: context.themeColors.background,
        border: Border(
          top: BorderSide(color: context.themeColors.divider, width: 0.5.w),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.themeColors.btnBgTradePanelToggle,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
              ),
              onPressed: () {
                _toggleTradePanelVisible();
              },
              child: context.text.trade_trade.toText2(context.ts.btnTextTradePanelToggle.sp14.w600.style),
            ),
          ),
          UiSizeBox.gapHorizontal(16.w),
          InkWell(
            onTap: () {
              SettingsBottomSheet.show(context);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.images_icons_ic_trade_settings.svg(
                  width: 20.w,
                  height: 20.w,
                  colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                ),
                context.text.settings.toText2(context.ts.labelValue.sp10.w500.style),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTradePanel(BuildContext context, AuthState authState, TradeState tradeState) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.themeColors.divider, width: 0.5.w),
        ),
        color: context.themeColors.background,
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildOpenOrCloseSwitch(context, tradeState),
              Spacer(),
              Visibility(visible: _isOpenMode, child: _buildOpenModeOptions(context, tradeState)),
              Visibility(visible: !_isOpenMode, child: _buildCloseModeOptions(context, tradeState)),
              UiSizeBox.gapHorizontal(8.w),
              InkWell(
                onTap: () {
                  _toggleTradePanelVisible();
                },
                child: Assets.images_icons_ic_close.svg(
                  width: 20.w,
                  height: 20.w,
                  colorFilter: ColorFilter.mode(context.themeColors.tradePanelCloseIcon, BlendMode.srcIn),
                ),
              ),
            ],
          ),
          Visibility(visible: _isOpenMode, child: _buildOpenModeTradePanel(context, authState, tradeState)),
          Visibility(visible: !_isOpenMode, child: _buildCloseModeTradePanel(context, authState, tradeState)),
        ],
      ),
    );
  }

  Widget _buildOpenOrCloseSwitch(BuildContext context, TradeState state) {
    return Row(
      children: [
        Container(
          height: 24.w,
          width: 171.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.w),
            color: context.themeColors.bgTradeModeSwitch,
          ),
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  _toggleTradeModeToOpen();
                },
                child: Container(
                  height: 24.w,
                  width: 85.5.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.w),
                    color: _isOpenMode
                        ? context.themeColors.tradeModeSwitchActiveOpen
                        : context.themeColors.tradeModeSwitchInactiveOpen,
                  ),
                  child: context.text.trade_basic_mode_open.toText2(
                    _isOpenMode
                        ? context.ts.tradeModeSwitchActiveText.sp12.w500.style
                        : context.ts.tradeModeSwitchInactiveText.sp12.w500.style,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  _toggleTradeModeToClose();
                },
                child: Container(
                  height: 24.w,
                  width: 85.5.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.w),
                    color: _isOpenMode
                        ? context.themeColors.tradeModeSwitchInactiveClose
                        : context.themeColors.tradeModeSwitchActiveClose,
                  ),
                  child: context.text.trade_basic_mode_close.toText2(
                    _isOpenMode
                        ? context.ts.tradeModeSwitchInactiveText.sp12.w500.style
                        : context.ts.tradeModeSwitchActiveText.sp12.w500.style,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOpenModeOptions(BuildContext context, TradeState state) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            MarginModeBottomSheet.show(context, state.userEnterOrderParams?.positionType ?? PositionType.isolated);
          },
          child: Container(
            height: 24.w,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.w),
              border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
            ),
            child: PositionTypeUtils.getTextForType(
              context,
              state.userEnterOrderParams?.positionType ?? PositionType.isolated,
            ).toText2(context.ts.labelValue.sp12.w500.style),
          ),
        ),
        UiSizeBox.gapHorizontal(8.w),
        InkWell(
          onTap: () {
            PositionModeBottomSheet.show(context, state.userEnterOrderParams?.positionMode ?? PositionMode.oneWay);
          },
          child: Container(
            height: 24.w,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.w),
              border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
            ),
            child: PositionModeUtils.getTextForMode(
              context,
              state.userEnterOrderParams?.positionMode ?? PositionMode.oneWay,
            ).toText2(context.ts.labelValue.sp12.w500.style),
          ),
        ),
      ],
    );
  }

  Widget _buildCloseModeOptions(BuildContext context, TradeState state) {
    return InkWell(
      onTap: () {
        PopupLimitMarketSelector.show(
          context,
          _keyMarketLimitSwitch,
          state.userEnterOrderParams?.orderType ?? OrderType.market,
        );
      },
      child: Container(
        key: _keyMarketLimitSwitch,
        height: 24.w,
        width: 112.w,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: context.themeColors.tradePanelDropdownBg,
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OrderTypeUtils.getTextForType(
              context,
              state.userEnterOrderParams?.orderType ?? OrderType.market,
            ).toText2(context.ts.labelValue.sp12.w500.style),
            Assets.images_icons_ic_dropdown_arrow_down.svg(
              width: 16.w,
              height: 16.w,
              colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpenModeTradePanel(BuildContext context, AuthState authState, TradeState tradeState) {
    return Column(
      children: [
        UiSizeBox.gapVertical(10.w),

        // market / profit share / leverage
        Row(
          children: [
            InkWell(
              onTap: () {
                PopupLimitMarketSelector.show(
                  context,
                  _keyMarketLimitSwitch,
                  tradeState.userEnterOrderParams?.orderType ?? OrderType.market,
                );
              },
              child: Container(
                key: _keyMarketLimitSwitch,
                height: 24.w,
                width: 112.w,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: context.themeColors.tradePanelDropdownBg,
                  borderRadius: BorderRadius.circular(4.w),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OrderTypeUtils.getTextForType(
                      context,
                      tradeState.userEnterOrderParams?.orderType ?? OrderType.market,
                    ).toText2(context.ts.labelValue.sp12.w500.style),
                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            InkWell(
              onTap: () {
                FeeModeBottomSheet.show(context);
              },
              child: Container(
                height: 24.w,
                width: 112.w,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: context.themeColors.tradePanelDropdownBg,
                  borderRadius: BorderRadius.circular(4.w),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FeeModeUtils.getTextForMode(
                      context,
                      tradeState.userEnterOrderParams?.feeMode ?? FeeMode.profitShare,
                    ).toText2(context.ts.labelValue.sp12.w500.style),
                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            InkWell(
              onTap: () async {
                final newLeverage = await AdjustLeverageBottomSheet.show(
                  context,
                  tradeState.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage,
                );
                if (newLeverage != null && context.mounted) {
                  context.read<TradeBloc>().add(TradeEvent.updateLeverage(newLeverage));
                }
              },
              child: Container(
                height: 24.w,
                width: 112.w,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: context.themeColors.tradePanelDropdownBg,
                  borderRadius: BorderRadius.circular(4.w),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ("${NumberUtils.formatThousandSeparator(decimalDigits: 0, (tradeState.userEnterOrderParams?.leverage).ifNullOrZero(TradeConfigConstants.defaultLeverage))}x")
                        .toText2(context.ts.labelValue.sp12.w500.style),
                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(10.w),

        // limit price
        BlocListener<TradeBloc, TradeState>(
          listener: (context, state) {
            _limitPriceTextController.text = state.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi ?? "";
          },
          listenWhen: (previous, current) {
            return current.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi !=
                previous.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi;
          },
          child: OrderTypeUtils.isLimit(tradeState.userEnterOrderParams?.orderType)
              ? Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: context.themeColors.bgTextField,
                        borderRadius: BorderRadius.all(Radius.circular(4.w)),
                      ),
                      height: 36.w,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: NumberTextFieldWidget(
                        focusNode: _limitPriceFocusNode,
                        precision: tradeState.uiNeedShowParams?.pairInfo?.priceDecimal,
                        hintText: context.text.trade_price,
                        controller: _limitPriceTextController,
                        prefix: context.text.trade_price.toText2(context.ts.labelValue.sp12.w500.style),
                        suffix: context.text.trade_usdt.toText2(context.ts.label.sp10.w500.style),
                        textAlign: TextAlign.end,
                        onChanged: (value) {
                          context.read<TradeBloc>().add(TradeEvent.updateLimitOrderPrice(value));
                        },
                      ),
                    ),
                    UiSizeBox.gapVertical(10.w),
                  ],
                )
              : SizedBox.shrink(),
        ),

        // collateral
        BlocListener<TradeBloc, TradeState>(
          listener: (context, state) {
            _collateralTextController.text = state.userEnterOrderParams?.collateralAmountOfU ?? "";
            _didPrefillCollateralAmountOfU = true;
          },
          listenWhen: (previous, current) {
            return current.userEnterOrderParams?.collateralAmountOfU !=
                    previous.userEnterOrderParams?.collateralAmountOfU ||
                !_didPrefillCollateralAmountOfU;
          },
          child: Container(
            decoration: BoxDecoration(
              color: context.themeColors.bgTextField,
              borderRadius: BorderRadius.all(Radius.circular(4.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: NumberTextFieldWidget(
              focusNode: _collateralFocusNode,
              preventFirstZero: OpenOrderTypeUtils.isCollateral(tradeState.userEnterOrderParams?.openOrderType),
              precision: 6,
              hintText: context.text.trade_amount,
              controller: _collateralTextController,
              prefix: SizedBox(
                key: _keyOpenOrderType,
                width: 112.w,
                child: InkWell(
                  onTap: () async {
                    final newOpenOrderType = await PopupOpenOrderPositionSizeOrCollateralValueSelector.show(
                      context,
                      _keyOpenOrderType,
                      tradeState.userEnterOrderParams?.openOrderType ?? OpenOrderType.positionSize,
                    );

                    if (newOpenOrderType != null && context.mounted) {
                      setState(() {
                        _openOrderCollateralSeekBarValue = null;
                      });
                      context.read<TradeBloc>().add(TradeEvent.updateOpenOrderType(newOpenOrderType));
                    }
                  },
                  child: Container(
                    height: 36.w,
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.w),
                      border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OpenOrderTypeUtils.getTextForType(
                          context,
                          tradeState.userEnterOrderParams?.openOrderType ?? OpenOrderType.positionSize,
                        ).toText2(context.ts.labelValue.sp12.w500.style),
                        Assets.images_icons_ic_dropdown_arrow_down.svg(
                          width: 16.w,
                          height: 16.w,
                          colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              suffix: context.text.trade_usdt.toText2(context.ts.label.sp10.w500.style),
              textAlign: TextAlign.end,
              onChanged: (value) {
                context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU(value));
              },
            ),
          ),
        ),

        UiSizeBox.gapVertical(10.w),

        // collateral seek bar
        if (authState.isLoggedIn &&
            _getOpenOrderSeekBarMinValue(tradeState) != 0 &&
            _getOpenOrderSeekBarMaxValue(tradeState) != 0) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: NumberSeekBarWidget(
              min: _getOpenOrderSeekBarMinValue(tradeState),
              max: _getOpenOrderSeekBarMaxValue(tradeState),
              value: _openOrderCollateralSeekBarValue ?? _getOpenOrderSeekBarMinValue(tradeState).toDouble(),
              onChange: (newValue) {
                setState(() {
                  _openOrderCollateralSeekBarValue = newValue;
                });
                context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU(newValue.toString()));
              },
            ),
          ),
          UiSizeBox.gapVertical(10.w),
        ],

        if (authState.isLoggedIn) ...[
          // collateral selector
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                borderRadius: BorderRadius.all(Radius.circular(4.w)),
                child: Container(
                  decoration: BoxDecoration(
                    color: context.themeColors.tradePanelDropdownBg,
                    borderRadius: BorderRadius.all(Radius.circular(4.w)),
                  ),
                  height: 24.w,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  constraints: BoxConstraints(minWidth: 135.w, minHeight: 24.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          (tradeState.userEnterOrderParams?.collateralCoin?.tokenLogo).toImage(
                            width: 16.w,
                            height: 16.w,
                            fit: BoxFit.cover,
                            isCircle: true,
                          ),
                          UiSizeBox.gapHorizontal(8.w),
                          (tradeState.userEnterOrderParams?.collateralCoin?.tokenName.ifNullOrEmpty(
                            "--",
                          )).toText2(context.ts.labelValue.sp12.w500.style),
                        ],
                      ),
                      Assets.images_icons_ic_dropdown_arrow_down.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  CollateralSelectorBottomSheet.show(context);
                },
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      context.text.trade_basic_mode_available_collateral.toText2(context.ts.label.sp10.w500.style),
                      UiSizeBox.gapHorizontal(2.w),
                      NumberUtils.formatThousandSeparator(
                        NumberUtils.formatFixed(
                          (PositionTypeUtils.isCross(tradeState.userEnterOrderParams?.positionType)
                                  ? tradeState.userEnterOrderParams?.collateralCoin?.crossBalance
                                  : tradeState.userEnterOrderParams?.collateralCoin?.balance)
                              .ifNullOrEmpty("--"),
                        ),
                      ).toText2(context.ts.labelValue.sp12.w500.style),
                    ],
                  ),
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      context.text.trade_basic_mode_collateral_value.toText2(context.ts.label.sp10.w500.style),
                      UiSizeBox.gapHorizontal(2.w),
                      NumberUtils.formatThousandSeparator(
                        NumberUtils.formatFixed(
                          (PositionTypeUtils.isCross(tradeState.userEnterOrderParams?.positionType)
                                  ? tradeState.userEnterOrderParams?.collateralCoin?.crossBalanceOfU
                                  : tradeState.userEnterOrderParams?.collateralCoin?.balanceOfU)
                              .ifNullOrEmpty("--"),
                        ),
                        symbol: "\$",
                      ).toText2(context.ts.labelValue.sp12.w500.style),
                    ],
                  ),
                ],
              ),
              UiSizeBox.gapHorizontal(8.w),
              InkWell(
                child: Assets.images_icons_ic_circle_add.svg(
                  width: 20.w,
                  height: 20.w,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(context.themeColors.main, BlendMode.srcIn),
                ),
                onTap: () {
                  ProfileDepositScreenRoute(
                    coinCode: tradeState.userEnterOrderParams?.collateralCoin?.coinCode ?? CoinCodeConstants.usdt,
                  ).push(context);
                },
              ),
            ],
          ),
          UiSizeBox.gapVertical(10.w),
        ],

        // TPSL
        InkWell(
          onTap: () {
            _toggleTpSlMode();
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (_isTpSlChecked ? Assets.images_icons_ic_checkbox_check : Assets.images_icons_ic_checkbox_uncheck).svg(
                width: 16.w,
                height: 16.w,
                colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
              ),
              UiSizeBox.gapHorizontal(4.w),
              context.text.trade_basic_mode_tp_sl.toText2(context.ts.labelValue.sp12.w500.style),
            ],
          ),
        ),
        UiSizeBox.gapVertical(10.w),

        // tpsl text field
        if (_isTpSlChecked) ...[
          Container(
            decoration: BoxDecoration(
              color: context.themeColors.bgTextField,
              borderRadius: BorderRadius.all(Radius.circular(4.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            child: NumberTextFieldWidget(
              focusNode: _takeProfitFocusNode,
              precision: 6,
              controller: _takeProfitTextController,
              hintText: context.text.trade_basic_mode_take_profit,
              textAlign: TextAlign.end,
              onChanged: (value) {
                context.read<TradeBloc>().add(TradeEvent.updateTakeProfit(value));
              },
              prefix: context.text.trade_basic_mode_take_profit.toText2(context.ts.labelValue.sp12.w500.style),
              suffix: InkWell(
                key: _keyTakeProfit,
                onTap: () async {
                  final newTpSlType = await PopupPricePnlSelector.show(
                    context,
                    _keyTakeProfit,
                    tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price,
                  );
                  if (newTpSlType != null && context.mounted) {
                    context.read<TradeBloc>().add(TradeEvent.updateTpSlType(newTpSlType));
                  }
                },
                child: Container(
                  height: 36.w,
                  width: 100.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.w),
                    border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      (TpSlTypeUtils.isPrice(tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price)
                              ? "${context.text.trade_basic_mode_price} (USDT)"
                              : "${context.text.trade_basic_mode_pnl} (USDT)")
                          .toText2(context.ts.labelValue.sp12.w500.style),
                      Assets.images_icons_ic_dropdown_arrow_down.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          UiSizeBox.gapVertical(10.w),
          Builder(
            builder: (context) {
              if (!TpSlTypeUtils.isPnl(tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price)) {
                return SizedBox.shrink();
              }

              return Column(
                children: [
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_basic_mode_long_price.toText2(context.ts.label.sp10.w500.style),
                            PriceText(
                              tradeState.uiNeedShowParams?.pairInfo?.pairId,
                              tradeState.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpLong,
                              color: context.themeColors.btnBgOpenLong,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              priceMode: PriceMode.price,
                            ),
                          ],
                        ),
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_basic_mode_short_price.toText2(context.ts.label.sp10.w500.style),
                            PriceText(
                              tradeState.uiNeedShowParams?.pairInfo?.pairId,
                              tradeState.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpShort,
                              color: context.themeColors.btnBgOpenShort,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(10.w),
                ],
              );
            },
          ),
          Container(
            decoration: BoxDecoration(
              color: context.themeColors.bgTextField,
              borderRadius: BorderRadius.all(Radius.circular(4.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            child: NumberTextFieldWidget(
              focusNode: _stopLossFocusNode,
              precision: 6,
              controller: _stopLossTextController,
              hintText: context.text.trade_basic_mode_stop_loss,
              textAlign: TextAlign.end,
              onChanged: (value) {
                context.read<TradeBloc>().add(TradeEvent.updateStopLoss(value));
              },
              prefix: context.text.trade_basic_mode_stop_loss.toText2(context.ts.labelValue.sp12.w500.style),
              suffix: InkWell(
                key: _keyStopLoss,
                onTap: () async {
                  final newTpSlType = await PopupPricePnlSelector.show(
                    context,
                    _keyStopLoss,
                    tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price,
                  );
                  if (newTpSlType != null && context.mounted) {
                    context.read<TradeBloc>().add(TradeEvent.updateTpSlType(newTpSlType));
                  }
                },
                child: Container(
                  height: 36.w,
                  width: 100.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.w),
                    border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      (TpSlTypeUtils.isPrice(tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price)
                              ? "${context.text.trade_basic_mode_price} (USDT)"
                              : "${context.text.trade_basic_mode_pnl} (USDT)")
                          .toText2(context.ts.labelValue.sp12.w500.style),
                      Assets.images_icons_ic_dropdown_arrow_down.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          UiSizeBox.gapVertical(10.w),
          Builder(
            builder: (context) {
              if (TpSlTypeUtils.isPrice(tradeState.userEnterOrderParams?.tpslType ?? TpSlType.price)) {
                return SizedBox.shrink();
              }

              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_basic_mode_long_price.toText2(context.ts.label.sp10.w500.style),
                            PriceText(
                              tradeState.uiNeedShowParams?.pairInfo?.pairId,
                              tradeState.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slLong,
                              color: context.themeColors.btnBgOpenLong,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      UiSizeBox.gapHorizontal(16.w),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_basic_mode_short_price.toText2(context.ts.label.sp10.w500.style),
                            PriceText(
                              tradeState.uiNeedShowParams?.pairInfo?.pairId,
                              tradeState.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slShort,
                              color: context.themeColors.btnBgOpenShort,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(10.w),
                ],
              );
            },
          ),
        ],
        Divider(color: context.themeColors.divider, height: 0.5.w),
        UiSizeBox.gapVertical(10.w),

        // open long / open short
        SizedBox(
          height: 36.w,
          child: tradeState.uiNeedShowParams?.pairInfo?.pairConfig?.enableProfitShare == false &&
                  FeeModeUtils.isProfitShare(tradeState.userEnterOrderParams?.feeMode)
              ? Container(
                  decoration: BoxDecoration(
                    color: context.themeColors.bgDisableProfitShareTips,
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  alignment: Alignment.center,
                  child: context.text.disable_profit_share_for_coin.toText2(
                    context.ts.textDisableProfitShareTips.sp12.w500.style,
                    textAlign: TextAlign.center,
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: DebouncedElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.resolveWith<Color>(
                            (states) {
                              if (states.contains(WidgetState.disabled)) {
                                return context.themeColors.btnBgCancel;
                              }
                              return context.themeColors.main;
                            },
                          ),
                          foregroundColor: WidgetStateProperty.resolveWith<Color>(
                            (states) {
                              if (states.contains(WidgetState.disabled)) {
                                return context.themeColors.btnTextCancel;
                              }
                              return ColorName.white;
                            },
                          ),
                          shape:
                              WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w))),
                        ),
                        onPressed: tradeState.isExecuting ||
                                NumberUtils.isZero(tradeState.userEnterOrderParams?.collateralAmountOfU) ||
                                NumberUtils.isZero(_collateralTextController.text)
                            ? null
                            : () async {
                                if (authState.isLoggedIn) {
                                  if (tradeState.uiNeedShowParams?.isShowOrderConfirm == true) {
                                    OpenOrderConfirmBottomSheet.show(context, OrderWay.openLong);
                                  } else {
                                    context.read<TradeBloc>().add(TradeEvent.submitOpenOrder(OrderWay.openLong));
                                  }
                                } else {
                                  WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                                }
                              },
                        child: context.text.trade_basic_mode_open_long.toText2(context.ts.sp14.w600.style),
                      ),
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Expanded(
                      child: DebouncedElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.resolveWith<Color>(
                            (states) {
                              if (states.contains(WidgetState.disabled)) {
                                return context.themeColors.btnBgCancel;
                              }
                              return context.themeColors.red;
                            },
                          ),
                          foregroundColor: WidgetStateProperty.resolveWith<Color>(
                            (states) {
                              if (states.contains(WidgetState.disabled)) {
                                return context.themeColors.btnTextCancel;
                              }
                              return ColorName.white;
                            },
                          ),
                          shape:
                              WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w))),
                        ),
                        onPressed: tradeState.isExecuting ||
                                NumberUtils.isZero(tradeState.userEnterOrderParams?.collateralAmountOfU) ||
                                NumberUtils.isZero(_collateralTextController.text)
                            ? null
                            : () async {
                                if (authState.isLoggedIn) {
                                  if (tradeState.uiNeedShowParams?.isShowOrderConfirm == true) {
                                    OpenOrderConfirmBottomSheet.show(context, OrderWay.openShort);
                                  } else {
                                    context.read<TradeBloc>().add(TradeEvent.submitOpenOrder(OrderWay.openShort));
                                  }
                                } else {
                                  WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                                }
                              },
                        child: context.text.trade_basic_mode_open_short.toText2(context.ts.sp14.w600.style),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  int _getOpenOrderSeekBarMinValue(TradeState state) {
    if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) {
      final availableBalanceOfU = state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0";

      if (NumberUtils.compareStringNumbers(availableBalanceOfU, "10") == CompareResult.less) {
        return 1;
      } else {
        return (double.tryParse(NumberUtils.multiply(availableBalanceOfU, "0.01")) ?? 0).toInt();
      }
    } else if (OpenOrderTypeUtils.isPositionSize(state.userEnterOrderParams?.openOrderType)) {
      final availablePositionSize = NumberUtils.multiply(
        state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0",
        state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage,
      );

      if (NumberUtils.compareStringNumbers(availablePositionSize, "10") == CompareResult.less) {
        return 1;
      } else {
        return (double.tryParse(NumberUtils.multiply(availablePositionSize, "0.01")) ?? 0).toInt();
      }
    }

    return 0;
  }

  int _getOpenOrderSeekBarMaxValue(TradeState state) {
    if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) {
      return (double.tryParse(state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0") ?? 0)
          .toInt();
    } else if (OpenOrderTypeUtils.isPositionSize(state.userEnterOrderParams?.openOrderType)) {
      return (double.tryParse(
                NumberUtils.multiply(
                  state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0",
                  state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage,
                ),
              ) ??
              1)
          .toInt();
    }

    return 0;
  }

  Widget _buildCloseModeTradePanel(BuildContext context, AuthState authState, TradeState tradeState) {
    return Column(
      children: [
        UiSizeBox.gapVertical(10.w),

        // limit price
        BlocListener<TradeBloc, TradeState>(
          listener: (context, state) {
            _limitPriceTextController.text = tradeState.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi ?? "";
          },
          listenWhen: (previous, current) {
            return current.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi !=
                previous.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi;
          },
          child: OrderTypeUtils.isLimit(tradeState.userEnterOrderParams?.orderType)
              ? Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: context.themeColors.bgTextField,
                        borderRadius: BorderRadius.all(Radius.circular(4.w)),
                      ),
                      height: 36.w,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: NumberTextFieldWidget(
                        focusNode: _limitPriceFocusNode,
                        precision: tradeState.uiNeedShowParams?.pairInfo?.priceDecimal,
                        hintText: context.text.trade_price,
                        controller: _limitPriceTextController,
                        prefix: context.text.trade_price.toText2(context.ts.labelValue.sp12.w500.style),
                        suffix: context.text.trade_usdt.toText2(context.ts.label.sp10.w500.style),
                        textAlign: TextAlign.end,
                        onChanged: (value) {
                          context.read<TradeBloc>().add(TradeEvent.updateLimitOrderPrice(value));
                        },
                      ),
                    ),
                    UiSizeBox.gapVertical(10.w),
                  ],
                )
              : SizedBox.shrink(),
        ),

        // position size text field
        Container(
          decoration: BoxDecoration(
            color: context.themeColors.bgTextField,
            borderRadius: BorderRadius.all(Radius.circular(4.w)),
          ),
          height: 36.w,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          alignment: Alignment.center,
          child: BlocListener<TradeBloc, TradeState>(
            listener: (context, state) {
              _closePositionTextController.text = tradeState.userEnterOrderParams?.closePositionSize ?? "0";
              _didPrefillClosePositionSize = true;
            },
            listenWhen: (previous, current) {
              return !_didPrefillClosePositionSize;
            },
            child: NumberTextFieldWidget(
              focusNode: _closePositionFocusNode,
              precision: 6,
              controller: _closePositionTextController,
              hintText: context.text.trade_basic_mode_position_size,
              textAlign: TextAlign.end,
              prefix: context.text.trade_basic_mode_position_size.toText2(context.ts.labelValue.sp12.w500.style),
              suffix: context.text.trade_usdt.toText2(context.ts.label.sp10.w500.style),
              onChanged: (value) {
                print("========== value: $value");
                context.read<TradeBloc>().add(TradeEvent.updateClosePositionSize(value));
              },
            ),
          ),
        ),
        UiSizeBox.gapVertical(10.w),

        // position size seek bar
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: NumberSeekBarWidget(
            min: 0,
            max: NumberUtils.compareStringNumbers(tradeState.userEnterOrderParams?.closePositionSize,
                        tradeState.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize) ==
                    CompareResult.greater
                ? int.tryParse(tradeState.userEnterOrderParams?.closePositionSize ?? "") ?? 1
                : double.tryParse(tradeState.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize ?? "")
                        ?.toInt() ??
                    int.tryParse(tradeState.userEnterOrderParams?.closePositionSize ?? "") ??
                    1,
            value: double.tryParse(tradeState.userEnterOrderParams?.closePositionSize ?? "0") ?? 0,
            onChange: (value) {
              if (!_canUseClose(tradeState)) {
                return;
              }
              _closePositionTextController.text = value.toString();
              context.read<TradeBloc>().add(TradeEvent.updateClosePositionSize(value.toString()));
            },
          ),
        ),
        UiSizeBox.gapVertical(10.w),

        Divider(color: context.themeColors.divider, height: 0.5.w),
        UiSizeBox.gapVertical(10.w),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  context.text.trade_basic_mode_available.toText2(context.ts.label.sp10.w500.style),
                  PriceText(
                    tradeState.uiNeedShowParams?.pairInfo?.pairId ?? "",
                    tradeState.calculatedOrderParams?.closeOrderParams?.longPositionSize ?? "0",
                    color: context.themeColors.labelValue,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    enableShowZero: false,
                    needDollarSymbol: true,
                  ),
                ],
              ),
            ),
            UiSizeBox.gapHorizontal(8.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  context.text.trade_basic_mode_available.toText2(context.ts.label.sp10.w500.style),
                  PriceText(
                    tradeState.uiNeedShowParams?.pairInfo?.pairId ?? "",
                    tradeState.calculatedOrderParams?.closeOrderParams?.shortPositionSize ?? "0",
                    color: context.themeColors.labelValue,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    enableShowZero: false,
                    needDollarSymbol: true,
                  ),
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(10.w),

        // close long / close short
        SizedBox(
          height: 36.w,
          child: Row(
            children: [
              Expanded(
                child: DebouncedElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnBgCancel;
                        }
                        return context.themeColors.red;
                      },
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnTextCancel;
                        }
                        return ColorName.white;
                      },
                    ),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w))),
                  ),
                  onPressed: tradeState.isExecuting ||
                          tradeState.calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem == null ||
                          NumberUtils.compareStringNumbers(
                                tradeState.userEnterOrderParams?.closePositionSize,
                                tradeState
                                    .calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem?.holdSize,
                              ) ==
                              CompareResult.greater ||
                          !_canUseClose(tradeState) ||
                          NumberUtils.isZero(tradeState.userEnterOrderParams?.closePositionSize)
                      ? null
                      : () async {
                          if (authState.isLoggedIn) {
                            if (tradeState.uiNeedShowParams?.isShowOrderConfirm == true) {
                              final isNotShowAgain = await CloseOrderConfirmBottomSheet.show(
                                context: context,
                                positionId: tradeState
                                        .calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem?.id ??
                                    "",
                                targetPositionSize: tradeState.userEnterOrderParams?.closePositionSize ?? "",
                                orderType: tradeState.userEnterOrderParams?.orderType ?? OrderType.market,
                                orderWay: OrderWay.closeLong,
                                limitPrice: tradeState.userEnterOrderParams?.limitOrderPrice,
                              );
                              if (isNotShowAgain == true && context.mounted) {
                                context.read<TradeBloc>().add(TradeEvent.disableShowOrderConfirm());
                              }
                            } else {
                              context.read<TradeBloc>().add(TradeEvent.submitCloseOrder(OrderWay.closeLong));
                            }
                          } else {
                            WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                          }
                        },
                  child: context.text.trade_basic_mode_close_long.toText2(context.ts.sp14.w600.style),
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                child: DebouncedElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnBgCancel;
                        }
                        return context.themeColors.main;
                      },
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnTextCancel;
                        }
                        return ColorName.white;
                      },
                    ),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w))),
                  ),
                  onPressed: tradeState.isExecuting ||
                          tradeState.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem ==
                              null ||
                          NumberUtils.compareStringNumbers(
                                tradeState.userEnterOrderParams?.closePositionSize,
                                tradeState.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem
                                    ?.holdSize,
                              ) ==
                              CompareResult.greater ||
                          !_canUseClose(tradeState) ||
                          NumberUtils.isZero(tradeState.userEnterOrderParams?.closePositionSize)
                      ? null
                      : () async {
                          if (authState.isLoggedIn) {
                            if (tradeState.uiNeedShowParams?.isShowOrderConfirm == true) {
                              final isNotShowAgain = await CloseOrderConfirmBottomSheet.show(
                                context: context,
                                positionId: tradeState.calculatedOrderParams?.closeOrderParams
                                        ?.currentSelectedShortPositionItem?.id ??
                                    "",
                                targetPositionSize: tradeState.userEnterOrderParams?.closePositionSize ?? "",
                                orderType: tradeState.userEnterOrderParams?.orderType ?? OrderType.market,
                                orderWay: OrderWay.closeShort,
                              );
                              if (isNotShowAgain == true && context.mounted) {
                                context.read<TradeBloc>().add(TradeEvent.disableShowOrderConfirm());
                              }
                            } else {
                              context.read<TradeBloc>().add(TradeEvent.submitCloseOrder(OrderWay.closeShort));
                            }
                          } else {
                            WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                          }
                        },
                  child: context.text.trade_basic_mode_close_short.toText2(context.ts.sp14.w600.style),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool _canUseClose(TradeState state) {
    final canCloseMaxPositionSize = state.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize;
    return NumberUtils.isGreaterThanZero(canCloseMaxPositionSize);
  }
}
