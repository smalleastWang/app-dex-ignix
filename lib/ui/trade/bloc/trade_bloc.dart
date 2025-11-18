import 'dart:async';

import 'package:ignix/calculator/flat_fee.dart';
import 'package:ignix/calculator/slippage_fee.dart';
import 'package:ignix/calculator/tpsl.dart';
import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/ui/build_context_service.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/model_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/open_order_type_utils.dart';
import 'package:ignix/core/utils/order_mode_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/submit_order_request.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/domain/market/usecase/get_k_line_data_use_case.dart';
import 'package:ignix/domain/pool/entities/collateral_list_item.dart';
import 'package:ignix/domain/pool/entities/pair_config.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/pool/usecase/get_collateral_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pair_config_use_case.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:ignix/domain/shared/usecase/subscribe_ticker_cancel_other_ticker_use_case.dart';
import 'package:ignix/domain/user/entities/cross_equity_item.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/user/entities/trade_fill_item.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/domain/user/usecase/change_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_candlestick_style_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_granularity_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_main_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_sub_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_max_leverage_change_alert_use_case.dart';
import 'package:ignix/domain/user/usecase/get_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_open_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/get_use_auto_switch_to_max_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_assets_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_collateral_amount_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_collateral_coin_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_fee_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_open_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_pair_id_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_position_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_position_type_use_case.dart';
import 'package:ignix/domain/user/usecase/is_login_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_candlestick_style_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_granularity_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_main_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_sub_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/save_max_leverage_change_alert_use_case.dart';
import 'package:ignix/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/save_use_auto_switch_to_max_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_collateral_amount_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_collateral_coin_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_fee_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_open_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_pair_id_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_position_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_position_type_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_limit_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_market_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_open_order_use_case.dart';
import 'package:ignix/service/account_cross_equity_service.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/service/trade_fill_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:collection/collection.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TradeBloc extends Bloc<TradeEvent, TradeState> {
  final PairService _pairService;
  final WebsocketDispatchService _websocketDispatchService;
  final AccountPositionService _accountPositionService;
  final UserAssetsService _userAssetsService;
  final AccountCrossEquityService _accountCrossEquityService;
  final DecimalConfigService _decimalConfigService;
  final CoinService _coinService;

  final IsLoginUseCase _isLoginUseCase;
  final GetKLineDataUseCase _getKLineDataUseCase;
  final GetPairConfigUseCase _getPairConfigUseCase;
  final GetCollateralListUseCase _getCollateralListUseCase;
  final GetUserAssetsUseCase _getUserAssetsUseCase;
  final SubscribeTickerCancelOtherTickerUseCase _subscribeTickerUseCase;
  final SubmitOpenOrderUseCase _submitOpenOrderUseCase;
  final SubmitMarketPriceCloseOrderUseCase _submitMarketPriceCloseOrderUseCase;
  final SubmitLimitPriceCloseOrderUseCase _submitLimitPriceCloseOrderUseCase;
  final ChangePairFavStateUseCase _changePairFavStateUseCase;
  final GetPairFavStateUseCase _getPairFavStateUseCase;

  final GetKLineGranularityUseCase _getKLineGranularityUseCase;
  final GetKLineMainIndicatorUseCase _getKLineMainIndicatorUseCase;
  final GetKLineSubIndicatorUseCase _getKLineSubIndicatorUseCase;
  final SaveKLineGranularityUseCase _saveKLineGranularityUseCase;
  final SaveKLineMainIndicatorUseCase _saveKLineMainIndicatorUseCase;
  final SaveKLineSubIndicatorUseCase _saveKLineSubIndicatorUseCase;
  final GetKLineCandlestickStyleUseCase _getKLineCandlestickStyleUseCase;
  final SaveKLineCandlestickStyleUseCase _saveKLineCandlestickStyleUseCase;

  final GetUserSelectedCollateralCoinUseCase _getUserSelectedCollateralCoinUseCase;
  final SaveUserSelectedCollateralCoinUseCase _saveUserSelectedCollateralCoinUseCase;
  final GetUserSelectedPairIdUseCase _getUserSelectedPairIdUseCase;
  final SaveUserSelectedPairIdUseCase _saveUserSelectedPairIdUseCase;
  final GetUserSelectedLeverageUseCase _getUserSelectedLeverageUseCase;
  final SaveUserSelectedLeverageUseCase _saveUserSelectedLeverageUseCase;
  final GetUserSelectedOrderTypeUseCase _getUserSelectedOrderTypeUseCase;
  final SaveUserSelectedOrderTypeUseCase _saveUserSelectedOrderTypeUseCase;
  final GetUserSelectedOpenOrderTypeUseCase _getUserSelectedOpenOrderTypeUseCase;
  final SaveUserSelectedOpenOrderTypeUseCase _saveUserSelectedOpenOrderTypeUseCase;
  final GetUserSelectedPositionModeUseCase _getUserSelectedPositionModeUseCase;
  final SaveUserSelectedPositionModeUseCase _saveUserSelectedPositionModeUseCase;
  final GetUserSelectedPositionTypeUseCase _getUserSelectedPositionTypeUseCase;
  final SaveUserSelectedPositionTypeUseCase _saveUserSelectedPositionTypeUseCase;
  final GetUserSelectedFeeModeUseCase _getUserSelectedFeeModeUseCase;
  final SaveUserSelectedFeeModeUseCase _saveUserSelectedFeeModeUseCase;
  final GetUserSelectedCollateralAmountUseCase _getUserSelectedCollateralAmountUseCase;
  final SaveUserSelectedCollateralAmountUseCase _saveUserSelectedCollateralAmountUseCase;
  final GetShowOrderConfirmUseCase _getShowOrderConfirmUseCase;
  final SaveShowOrderConfirmUseCase _saveShowOrderConfirmUseCase;
  final TradeFillService _tradeFillService;
  final GetUseAutoSwitchToMaxLeverageUseCase _getUseAutoSwitchToMaxLeverageUseCase;
  final SaveUseAutoSwitchToMaxLeverageUseCase _saveUseAutoSwitchToMaxLeverageUseCase;
  final GetMaxLeverageChangeAlertUseCase _getMaxLeverageChangeAlertUseCase;
  final SaveMaxLeverageChangeAlertUseCase _saveMaxLeverageChangeAlertUseCase;

  TradeBloc(
    this._pairService,
    this._websocketDispatchService,
    this._accountPositionService,
    this._userAssetsService,
    this._accountCrossEquityService,
    this._decimalConfigService,
    this._coinService,
    this._isLoginUseCase,
    this._getKLineDataUseCase,
    this._getPairConfigUseCase,
    this._getCollateralListUseCase,
    this._getUserAssetsUseCase,
    this._subscribeTickerUseCase,
    this._submitOpenOrderUseCase,
    this._submitMarketPriceCloseOrderUseCase,
    this._submitLimitPriceCloseOrderUseCase,
    this._changePairFavStateUseCase,
    this._getPairFavStateUseCase,
    this._getKLineGranularityUseCase,
    this._getKLineMainIndicatorUseCase,
    this._getKLineSubIndicatorUseCase,
    this._getKLineCandlestickStyleUseCase,
    this._saveKLineGranularityUseCase,
    this._saveKLineMainIndicatorUseCase,
    this._saveKLineSubIndicatorUseCase,
    this._saveKLineCandlestickStyleUseCase,
    this._getUserSelectedCollateralCoinUseCase,
    this._saveUserSelectedCollateralCoinUseCase,
    this._getUserSelectedPairIdUseCase,
    this._saveUserSelectedPairIdUseCase,
    this._getUserSelectedLeverageUseCase,
    this._saveUserSelectedLeverageUseCase,
    this._getUserSelectedOrderTypeUseCase,
    this._saveUserSelectedOrderTypeUseCase,
    this._getUserSelectedOpenOrderTypeUseCase,
    this._saveUserSelectedOpenOrderTypeUseCase,
    this._getUserSelectedPositionModeUseCase,
    this._saveUserSelectedPositionModeUseCase,
    this._getUserSelectedPositionTypeUseCase,
    this._saveUserSelectedPositionTypeUseCase,
    this._getUserSelectedFeeModeUseCase,
    this._saveUserSelectedFeeModeUseCase,
    this._getUserSelectedCollateralAmountUseCase,
    this._saveUserSelectedCollateralAmountUseCase,
    this._getShowOrderConfirmUseCase,
    this._saveShowOrderConfirmUseCase,
    this._tradeFillService,
    this._getUseAutoSwitchToMaxLeverageUseCase,
    this._saveUseAutoSwitchToMaxLeverageUseCase,
    this._getMaxLeverageChangeAlertUseCase,
    this._saveMaxLeverageChangeAlertUseCase,
  ) : super(TradeState()) {
    on<Initialize>(_onInitialized);
    on<UpdateTicker>(_onUpdateTicker);
    on<UpdatePositions>(_onUpdatePositions);
    on<UpdateLeverage>(_onUpdateLeverage);
    on<UpdatePositionMode>(_onUpdatePositionMode);
    on<UpdateCollateralCoin>(_onUpdateCollateralCoin);
    on<UpdateOrderType>(_onUpdateOrderType);
    on<UpdateOpenOrderType>(_onUpdateOpenOrderType);
    on<UpdateLimitOrderPrice>(_onUpdateLimitOrderPrice);
    on<UpdateCollateralAmountOfU>(_onUpdateCollateralAmountOfU);
    on<UpdateTpSlType>(_onUpdateTpSlType);
    on<UpdateTakeProfit>(_onUpdateTakeProfit);
    on<UpdateStopLoss>(_onUpdateStopLoss);
    on<UpdatePositionType>(_onUpdatePositionType);
    on<UpdateFeeMode>(_onUpdateFeeMode);
    on<UpdateClosePositionSize>(_onUpdateClosePositionSize);
    on<SetClosePositionSizeToMax>(_onSetClosePositionSizeToMax);
    on<UpdateUserAssets>(_onUpdateUserAssets);
    on<SubmitOpenOrder>(_onSubmitOpenOrder);
    on<SubmitCloseOrder>(_onSubmitCloseOrder);
    on<ChangeFavState>(_onChangeFavState);
    on<UpdateCrossEquity>(_onUpdateCrossEquity);
    on<UpdateKLineGranularity>(_onUpdateKLineGranularity);
    on<UpdateKLineMainIndicator>(_onUpdateKLineMainIndicator);
    on<UpdateKLineSubIndicator>(_onUpdateKLineSubIndicator);
    on<UpdateKLineCandlestickStyle>(_onUpdateKLineCandlestickStyle);
    on<ToggleShowOrderConfirm>(_onToggleShowOrderConfirm);
    on<DisableShowOrderConfirm>(_onDisableShowOrderConfirm);
    on<UpdateTradeFill>(_onUpdateTradeFill);
    on<ToggleUseAutoSwitchToMaxLeverage>(_onToggleUseAutoSwitchToMaxLeverage);
    on<UpdateNewMaxLeverage>(_onUpdateNewMaxLeverage);
    on<UpdateCollateral>(_onUpdateCollateral);
    on<ToggleMaxLeverageChangeAlert>(_onToggleMaxLeverageChangeAlert);
  }

  StreamSubscription<SingleTicker>? _singleTickerStream;
  StreamSubscription<List<PositionItem>>? _positionsStream;
  StreamSubscription<UserAssets>? _userAssetStream;
  StreamSubscription<Map<String, CrossEquityItem>>? _crossEquityStream;
  StreamSubscription<TradeFillItem>? _tradeFillStream;
  StreamSubscription<List<PairListItem>>? _pairStream;

  Future<void> _onInitialized(Initialize event, Emitter<TradeState> emit) async {
    final lastSelectedPairId = await _getUserSelectedPairIdUseCase.call(params: null);
    final pairId = event.pairId ?? lastSelectedPairId ?? TradeConfigConstants.defaultBtcUsdtPairId;
    await _saveUserSelectedPairIdUseCase.call(params: pairId);

    await _subscribeAll(emit, pairId);
    await _loadedPairInfo(emit, pairId);
    await _loadedOrderParamsInfo(emit, pairId);
    await _loadedUiOptionsParams(emit, pairId);
    await _fillToDefaultUserEnterOrderParams(emit, pairId);
  }

  @override
  Future<void> close() {
    _singleTickerStream?.cancel();
    _positionsStream?.cancel();
    _userAssetStream?.cancel();
    _crossEquityStream?.cancel();
    _tradeFillStream?.cancel();
    _pairStream?.cancel();
    return super.close();
  }

  FutureOr<void> _onUpdateTicker(UpdateTicker event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          pairInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo()).copyWith(
            tradePairPrice:
                ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo?.tradePairPrice, TradePairPrice()).copyWith(
              price: event.singleTicker.p1,
              volume24: event.singleTicker.v24,
              changePercentage: event.singleTicker.c,
              fundingFeeRate: event.singleTicker.ff,
            ),
          ),
          kLineData: _updateKLineFromTicker(event.singleTicker, state.uiNeedShowParams?.kLineData),
        ),
      ),
    );
  }

  List<KLineItem> _updateKLineFromTicker(SingleTicker singleTicker, List<KLineItem>? kLineData) {
    if (kLineData == null || kLineData.isEmpty) return [];

    final newKLineData = <KLineItem>[...kLineData];

    final granularity = newKLineData.first.granularity;

    // 从ticker数据中提取价格信息
    // 注意：ticker中的h和l可能是24小时最高最低价，不适合直接用于K线更新
    final double currentPrice = double.parse(singleTicker.p1 ?? "0"); // 使用p1作为当前价格

    // 获取当前真实时间（而不是ticker时间）来判断K线周期
    final int currentTimestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    // 计算时间粒度秒数
    final int granularitySeconds = _parseGranularityToSeconds(granularity);

    // 计算当前时间所属的K线周期起始时间
    final int currentPeriodStart = (currentTimestamp ~/ granularitySeconds) * granularitySeconds;

    if (newKLineData.isNotEmpty) {
      final lastKLine = newKLineData.last;

      // 计算最后一根K线所属的周期起始时间
      final int lastPeriodStart = (lastKLine.timestamp ~/ granularitySeconds) * granularitySeconds;

      // 判断是否在同一个时间周期内
      if (currentPeriodStart == lastPeriodStart) {
        // 在同一个周期内，更新最后一根K线
        final double newHigh = currentPrice > lastKLine.high ? currentPrice : lastKLine.high;
        final double newLow = currentPrice < lastKLine.low ? currentPrice : lastKLine.low;

        newKLineData[newKLineData.length - 1] = KLineItem(
          open: lastKLine.open, // 保持开盘价不变
          high: newHigh,
          low: newLow,
          close: currentPrice,
          timestamp: lastKLine.timestamp, // 保持原始时间戳
          granularity: granularity,
        );
      } else if (currentPeriodStart > lastPeriodStart) {
        // 进入新的时间周期，创建新K线
        // 新K线的开盘价应该是上一根K线的收盘价
        newKLineData.add(
          KLineItem(
            open: lastKLine.close, // 新K线开盘价为上一根的收盘价
            high: currentPrice, // 初始最高价为当前价格
            low: currentPrice, // 初始最低价为当前价格
            close: currentPrice,
            timestamp: currentPeriodStart, // 使用新周期的起始时间
            granularity: granularity,
          ),
        );

        // 保持最多1000条数据
        if (newKLineData.length > 1000) {
          newKLineData.removeAt(0);
        }
      }
    } else {
      // 如果没有历史数据，创建第一根K线
      newKLineData.add(
        KLineItem(
          open: currentPrice,
          high: currentPrice,
          low: currentPrice,
          close: currentPrice,
          timestamp: currentPeriodStart,
          granularity: granularity,
        ),
      );
    }
    return newKLineData;
  }

  int _parseGranularityToSeconds(String granularity) {
    // 直接根据 GranularityType 的值进行映射，确保所有粒度都能正确处理
    switch (granularity.toLowerCase()) {
      case '1s':
        return 1;
      case '1m':
        return 60;
      case '5m':
        return 5 * 60;
      case '15m':
        return 15 * 60;
      case '30m':
        return 30 * 60;
      case '1h':
        return 3600;
      case '2h':
        return 2 * 3600;
      case '4h':
        return 4 * 3600;
      case '6h':
        return 6 * 3600;
      case '12h':
        return 12 * 3600;
      case '1d':
        return 86400;
      case '3d':
        return 3 * 86400;
      case '5d':
        return 5 * 86400;
      case '1w':
        return 7 * 86400;
      default:
        // 如果没有匹配的预定义值，尝试使用正则表达式解析
        final RegExp regExp = RegExp(r'(\d+)([smhdw])');
        final match = regExp.firstMatch(granularity.toLowerCase());

        if (match != null) {
          final int value = int.parse(match.group(1)!);
          final String unit = match.group(2)!;

          switch (unit) {
            case 's':
              return value;
            case 'm':
              return value * 60;
            case 'h':
              return value * 3600;
            case 'd':
              return value * 86400;
            case 'w':
              return value * 7 * 86400;
            default:
              return 60; // 默认1分钟
          }
        }
        return 60; // 默认1分钟
    }
  }

  FutureOr<void> _onUpdatePositions(UpdatePositions event, Emitter<TradeState> emit) {
    final pairId = state.uiNeedShowParams?.pairInfo?.pairId;
    if (pairId.isNullOrEmpty()) return null;
    _loadedOrderParamsInfo(emit, pairId!);
  }

  FutureOr<void> _onUpdateLeverage(UpdateLeverage event, Emitter<TradeState> emit) async {
    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          leverage: event.leverage,
        ),
      ),
    );

    await _saveUserSelectedLeverageUseCase.call(params: event.leverage);
  }

  FutureOr<void> _onUpdatePositionMode(UpdatePositionMode event, Emitter<TradeState> emit) async {
    final context = BuildContextService.getGlobalBuildContext();
    if (context == null) return;

    if (!PositionModeUtils.isHedge(event.positionMode) && _accountPositionService.hasHedgePositions()) {
      _emitMessage(
        emit,
        TradeMessageType.failurePositionModeNoSwitch,
        extra: [PositionModeUtils.getTextForMode(context, PositionMode.hedge)],
      );
      return null;
    } else if (!PositionModeUtils.isOneWay(event.positionMode) && _accountPositionService.hasOneWayPositions()) {
      _emitMessage(
        emit,
        TradeMessageType.failurePositionModeNoSwitch,
        extra: [PositionModeUtils.getTextForMode(context, PositionMode.oneWay)],
      );
      return null;
    } else if (!PositionModeUtils.isAtomic(event.positionMode) && _accountPositionService.hasAtomicPositions()) {
      _emitMessage(
        emit,
        TradeMessageType.failurePositionModeNoSwitch,
        extra: [PositionModeUtils.getTextForMode(context, PositionMode.atomic)],
      );
      return null;
    }

    if (PositionModeUtils.isAtomic(event.positionMode) &&
        PositionTypeUtils.isCross(state.userEnterOrderParams?.positionType)) {
      _emitMessage(emit, TradeMessageType.failurePositionModeNoSwitchWithCrossPositionType);
      return null;
    }

    await _saveUserSelectedPositionModeUseCase.call(params: event.positionMode.name);

    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          positionMode: event.positionMode,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateCollateralCoin(UpdateCollateralCoin event, Emitter<TradeState> emit) {
    final collateralAmount = OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)
        ? NumberUtils.divide(
            state.userEnterOrderParams?.collateralAmountOfU ?? "0", event.collateral.price.ifNullOrEmpty("1"))
        : NumberUtils.divide(
            NumberUtils.divide(
              state.userEnterOrderParams?.collateralAmountOfU.ifNullOrEmpty("0") ?? "0",
              state.userEnterOrderParams?.leverage.ifNullOrEmpty(TradeConfigConstants.defaultLeverage.toString()) ??
                  TradeConfigConstants.defaultLeverage.toString(),
            ),
            event.collateral.price.ifNullOrEmpty("1"));

    final flatFee = FlatFee.getFlatFee(
      state.uiNeedShowParams?.pairInfo?.pairConfig?.baseFeeRate ?? "0",
      NumberUtils.multiply(collateralAmount, state.userEnterOrderParams?.leverage?.toString() ?? "0"),
    );

    final slippageFee = SlippageFee.getSlippageFee(
      OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)
          ? NumberUtils.multiply(state.userEnterOrderParams?.collateralAmountOfU ?? "0",
              state.userEnterOrderParams?.leverage?.toString() ?? "0")
          : state.userEnterOrderParams?.collateralAmountOfU ?? "0",
      state.uiNeedShowParams?.pairInfo?.pairConfig?.priceImpactScalar ?? "0",
      state.uiNeedShowParams?.pairInfo?.pairConfig?.maxSlippage ?? "0",
      state.uiNeedShowParams?.pairInfo?.pairConfig?.fixedSlippage ?? "0",
      event.collateral.price ?? "0",
    );
    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
            collateralAmount: collateralAmount,
            flatFee: flatFee,
            slippageFee: slippageFee,
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          collateralCoin: event.collateral,
        ),
      ),
    );

    if (event.collateral.coinCode.isNullOrEmpty() == false) {
      _saveUserSelectedCollateralCoinUseCase.call(params: event.collateral.coinCode!);
    }
  }

  FutureOr<void> _onUpdateOrderType(UpdateOrderType event, Emitter<TradeState> emit) async {
    await _saveUserSelectedOrderTypeUseCase.call(params: event.orderType.name);

    final limitOrderPrice = OrderTypeUtils.isLimit(event.orderType)
        ? NumberUtils.formatThousandSeparator(
            state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price.ifNullOrEmpty("0") ?? "0",
            decimalDigits: state.uiNeedShowParams?.pairInfo?.priceDecimal ?? DecimalConfigConstants.defaultPriceDecimal,
          )
        : null;

    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          pairInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo()).copyWith(
            limitOrderPriceForUi: limitOrderPrice,
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          orderType: event.orderType,
          limitOrderPrice: limitOrderPrice,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateLimitOrderPrice(UpdateLimitOrderPrice event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          limitOrderPrice: event.limitOrderPrice,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateCollateralAmountOfU(UpdateCollateralAmountOfU event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
            collateralAmount: NumberUtils.divide(event.collateralAmountOfU.ifNullOrEmpty("0"),
                state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1"),
            flatFee: FlatFee.getFlatFee(
              state.uiNeedShowParams?.pairInfo?.pairConfig?.baseFeeRate ?? "0",
              NumberUtils.multiply(
                  NumberUtils.divide(event.collateralAmountOfU,
                      state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1"),
                  state.userEnterOrderParams?.leverage?.toString() ?? TradeConfigConstants.defaultLeverage.toString()),
            ),
            slippageFee: SlippageFee.getSlippageFee(
              OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)
                  ? NumberUtils.multiply(
                      event.collateralAmountOfU, state.userEnterOrderParams?.leverage?.toString() ?? "0")
                  : event.collateralAmountOfU,
              state.uiNeedShowParams?.pairInfo?.pairConfig?.priceImpactScalar ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.maxSlippage ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.fixedSlippage ?? "0",
              state.userEnterOrderParams?.collateralCoin?.price ?? "0",
            ),
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          collateralAmountOfU: event.collateralAmountOfU,
        ),
        calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
          openOrderParams:
              ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams, CalculatedOpenOrderParams())
                  .copyWith(
            positionSize: state.userEnterOrderParams?.openOrderType == OpenOrderType.collateral
                ? NumberUtils.multiply(
                    event.collateralAmountOfU,
                    state.userEnterOrderParams?.leverage?.toString() ?? TradeConfigConstants.defaultLeverage.toString(),
                  )
                : event.collateralAmountOfU,
          ),
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateTpSlType(UpdateTpSlType event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          tpslType: event.tpslType,
          takeProfit: null,
          stopLoss: null,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateTakeProfit(UpdateTakeProfit event, Emitter<TradeState> emit) {
    final takeProfitAmount = event.takeProfit;
    if (takeProfitAmount.isNullOrEmpty()) {
      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            takeProfit: null,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams:
                ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams, CalculatedOpenOrderParams())
                    .copyWith(
              tpslByPrice:
                  ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPrice, TpslByPrice())
                      .copyWith(
                tpLong: null,
                tpShort: null,
              ),
              tpslByPnl: ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPnl, TpslByPnl())
                  .copyWith(
                tpLong: null,
                tpShort: null,
              ),
            ),
          ),
        ),
      );
      return null;
    }

    if (TpSlTypeUtils.isPnl(state.userEnterOrderParams?.tpslType)) {
      final positionSize = state.userEnterOrderParams?.openOrderType == OpenOrderType.collateral
          ? NumberUtils.multiply(
              state.userEnterOrderParams?.collateralAmountOfU ?? TradeConfigConstants.defaultCollateralAmountOfU,
              state.userEnterOrderParams?.leverage?.toString() ?? TradeConfigConstants.defaultLeverage.toString(),
            )
          : state.userEnterOrderParams?.collateralAmountOfU ??
              NumberUtils.multiply(
                TradeConfigConstants.defaultCollateralAmountOfU,
                TradeConfigConstants.defaultLeverage.toString(),
              );
      final entryPrice = OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType)
          ? state.userEnterOrderParams?.limitOrderPrice.ifNullOrEmpty("0")
          : state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price.ifNullOrEmpty("0");

      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            takeProfit: takeProfitAmount,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams: ModelUtils.getOrDefault(
              state.calculatedOrderParams?.openOrderParams,
              CalculatedOpenOrderParams(),
            ).copyWith(
              tpslByPnl: ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPnl, TpslByPnl())
                  .copyWith(
                tpLong: TpslPnlToPrice.calculateLongTpByPnl(
                  takeProfitAmount: takeProfitAmount,
                  positionSize: positionSize,
                  entryPrice: entryPrice.ifNullOrEmpty("0"),
                ),
                tpShort: TpslPnlToPrice.calculateShortTpByPnl(
                  takeProfitAmount: takeProfitAmount,
                  positionSize: positionSize,
                  entryPrice: entryPrice.ifNullOrEmpty("0"),
                ),
              ),
              tpslByPrice: null,
            ),
          ),
        ),
      );
    } else if (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType)) {
      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            takeProfit: takeProfitAmount,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams: ModelUtils.getOrDefault(
              state.calculatedOrderParams?.openOrderParams,
              CalculatedOpenOrderParams(),
            ).copyWith(
              tpslByPnl: null,
              tpslByPrice: ModelUtils.getOrDefault(
                state.calculatedOrderParams?.openOrderParams?.tpslByPrice,
                TpslByPrice(),
              ).copyWith(
                tpLong: takeProfitAmount,
                tpShort: takeProfitAmount,
              ),
            ),
          ),
        ),
      );
    }
  }

  FutureOr<void> _onUpdateStopLoss(UpdateStopLoss event, Emitter<TradeState> emit) {
    final stopLossAmount = event.stopLoss;
    if (stopLossAmount.isNullOrEmpty()) {
      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            stopLoss: null,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams:
                ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams, CalculatedOpenOrderParams())
                    .copyWith(
              tpslByPrice:
                  ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPrice, TpslByPrice())
                      .copyWith(
                slLong: null,
                slShort: null,
              ),
              tpslByPnl: ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPnl, TpslByPnl())
                  .copyWith(
                slLong: null,
                slShort: null,
              ),
            ),
          ),
        ),
      );
      return null;
    }

    if (TpSlTypeUtils.isPnl(state.userEnterOrderParams?.tpslType)) {
      final margin = state.userEnterOrderParams?.openOrderType == OpenOrderType.collateral
          ? state.userEnterOrderParams?.collateralAmountOfU ?? TradeConfigConstants.defaultCollateralAmountOfU
          : NumberUtils.multiply(
              state.userEnterOrderParams?.collateralAmountOfU.ifNullOrEmpty("0") ?? "0",
              state.userEnterOrderParams?.leverage?.toString() ?? TradeConfigConstants.defaultLeverage.toString(),
            );
      final leverage =
          state.userEnterOrderParams?.leverage?.toString() ?? TradeConfigConstants.defaultLeverage.toString();
      final entryPrice = OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType)
          ? state.userEnterOrderParams?.limitOrderPrice.ifNullOrEmpty("0")
          : state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price.ifNullOrEmpty("0");

      final bufferRate =
          state.uiNeedShowParams?.pairInfo?.pairConfig?.bufferRate.ifNullOrEmpty(TradeConfigConstants.minBufferRate);

      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            stopLoss: stopLossAmount,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams:
                ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams, CalculatedOpenOrderParams())
                    .copyWith(
              tpslByPnl: ModelUtils.getOrDefault(state.calculatedOrderParams?.openOrderParams?.tpslByPnl, TpslByPnl())
                  .copyWith(
                slLong: TpslPnlToPrice.calculateLongSlByLoss(
                  lossAmount: NumberUtils.abs(stopLossAmount),
                  margin: margin,
                  leverage: leverage.toString(),
                  entryPrice: entryPrice!,
                  bufferRate: bufferRate!,
                ),
                slShort: TpslPnlToPrice.calculateShortSlByLoss(
                  lossAmount: NumberUtils.abs(stopLossAmount),
                  margin: margin,
                  leverage: leverage.toString(),
                  entryPrice: entryPrice,
                  bufferRate: bufferRate,
                ),
              ),
              tpslByPrice: null,
            ),
          ),
        ),
      );
    } else if (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType)) {
      emit(
        state.copyWith(
          userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
            stopLoss: stopLossAmount,
          ),
          calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
            openOrderParams: ModelUtils.getOrDefault(
              state.calculatedOrderParams?.openOrderParams,
              CalculatedOpenOrderParams(),
            ).copyWith(
              tpslByPnl: null,
              tpslByPrice: ModelUtils.getOrDefault(
                state.calculatedOrderParams?.openOrderParams?.tpslByPrice,
                TpslByPrice(),
              ).copyWith(
                slLong: stopLossAmount,
                slShort: stopLossAmount,
              ),
            ),
          ),
        ),
      );
    }
  }

  FutureOr<void> _onUpdatePositionType(UpdatePositionType event, Emitter<TradeState> emit) async {
    if (PositionTypeUtils.isCross(event.positionType) &&
        PositionModeUtils.isAtomic(state.userEnterOrderParams?.positionMode)) {
      _emitMessage(emit, TradeMessageType.failurePositionTypeNoSwitchWithAtomicPositionMode);
      return null;
    }

    await _saveUserSelectedPositionTypeUseCase.call(params: event.positionType.name);

    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          positionType: event.positionType,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateFeeMode(UpdateFeeMode event, Emitter<TradeState> emit) async {
    final context = BuildContextService.getGlobalBuildContext();
    if (context == null) return;

    if (FeeModeUtils.isProfitShare(event.feeMode) && _accountPositionService.hasFlatFeeModePosition()) {
      _emitMessage(
        emit,
        TradeMessageType.failureFeeModeNoSwitch,
        extra: [
          FeeModeUtils.getTextForMode(
            context,
            FeeMode.flat,
          )
        ],
      );
      return null;
    } else if (FeeModeUtils.isFlat(event.feeMode) && _accountPositionService.hasPnlFeeModePosition()) {
      _emitMessage(
        emit,
        TradeMessageType.failureFeeModeNoSwitch,
        extra: [
          FeeModeUtils.getTextForMode(
            context,
            FeeMode.profitShare,
          )
        ],
      );
      return null;
    }

    await _saveUserSelectedFeeModeUseCase.call(params: event.feeMode.name);

    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          feeMode: event.feeMode,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateClosePositionSize(UpdateClosePositionSize event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          closePositionSize: event.closePositionSize,
        ),
      ),
    );
  }

  FutureOr<void> _onSetClosePositionSizeToMax(SetClosePositionSizeToMax event, Emitter<TradeState> emit) {
    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          closePositionSize: state.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize?.toString(),
        ),
      ),
    );
  }

  FutureOr<void> _onSubmitOpenOrder(SubmitOpenOrder event, Emitter<TradeState> emit) async {
    if (state.isExecuting) return;

    if (NumberUtils.isZero(state.userEnterOrderParams?.collateralAmountOfU)) {
      _emitMessage(emit, TradeMessageType.failureCollateralNeedEnter);
      return null;
    }

    if (NumberUtils.isZero(state.userEnterOrderParams?.leverage)) {
      _emitMessage(emit, TradeMessageType.failureLeverageNeedEnter);
      return null;
    }

    String collateralAmount = "0";
    String collateralOfU = state.userEnterOrderParams?.collateralAmountOfU.ifNullOrEmpty("0") ?? "0";

    if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) {
      collateralAmount = NumberUtils.divide(
        collateralOfU,
        state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1",
      );
    } else if (OpenOrderTypeUtils.isPositionSize(state.userEnterOrderParams?.openOrderType)) {
      final targetPositionSize = collateralOfU;
      collateralAmount = NumberUtils.divide(
        NumberUtils.divide(
          targetPositionSize,
          state.userEnterOrderParams?.leverage.ifNullOrEmpty(TradeConfigConstants.defaultLeverage.toString()) ??
              TradeConfigConstants.defaultLeverage.toString(),
        ),
        state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1",
      );
    }

    final collateralAndBalanceCompareResult = PositionTypeUtils.isCross(state.userEnterOrderParams?.positionType)
        ? NumberUtils.compareStringNumbers(state.userEnterOrderParams?.collateralCoin?.crossBalance, collateralAmount)
        : NumberUtils.compareStringNumbers(state.userEnterOrderParams?.collateralCoin?.balance, collateralAmount);

    if (collateralAndBalanceCompareResult == CompareResult.less) {
      _emitMessage(emit, TradeMessageType.failureInsufficientBalance);
      return null;
    }

    if (OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType) &&
        state.userEnterOrderParams?.limitOrderPrice.isNullOrEmpty() == true) {
      _emitMessage(emit, TradeMessageType.failureLimitOrderNeedEnterPrice);
      return null;
    }

    if (event.orderWay == OrderWay.openShort) {
      await _submitOpenOrderForShort(emit, state, collateralAmount);
    } else if (event.orderWay == OrderWay.openLong) {
      await _submitOpenOrderForLong(emit, state, collateralAmount);
    }
  }

  Future<void> _submitOpenOrderForShort(Emitter<TradeState> emit, TradeState state, String collateralAmount) async {
    await _saveUserSelectedCollateralAmountUseCase.call(
        params: state.userEnterOrderParams?.collateralAmountOfU ?? TradeConfigConstants.defaultCollateralAmountOfU);

    emit(state.copyWith(isExecuting: true));
    final submitOpenOrderRequest = _getOpenOrderParams(state, OrderWay.openShort, collateralAmount);
    final result = await _submitOpenOrderUseCase.call(params: submitOpenOrderRequest);
    result.fold(
      (left) {
        emit(state.copyWith(isExecuting: false));
        _emitMessage(emit, TradeMessageType.failureSubmitOpenOrder, extra: [left.message]);
      },
      (right) {
        emit(state.copyWith(isExecuting: false));
        _emitMessage(emit, TradeMessageType.successSubmitOpenOrder, isError: false);
        add(TradeEvent.updateTakeProfit(""));
        add(TradeEvent.updateStopLoss(""));
      },
    );
  }

  Future<void> _submitOpenOrderForLong(Emitter<TradeState> emit, TradeState state, String collateralAmount) async {
    await _saveUserSelectedCollateralAmountUseCase.call(
        params: state.userEnterOrderParams?.collateralAmountOfU ?? TradeConfigConstants.defaultCollateralAmountOfU);

    emit(state.copyWith(isExecuting: true));
    final submitOpenOrderRequest = _getOpenOrderParams(state, OrderWay.openLong, collateralAmount);
    final result = await _submitOpenOrderUseCase.call(params: submitOpenOrderRequest);
    result.fold(
      (left) {
        emit(state.copyWith(isExecuting: false));
        _emitMessage(emit, TradeMessageType.failureSubmitOpenOrder, extra: [left.message]);
      },
      (right) {
        emit(state.copyWith(isExecuting: false));
        _emitMessage(emit, TradeMessageType.successSubmitOpenOrder, isError: false);
        add(TradeEvent.updateTakeProfit(""));
        add(TradeEvent.updateStopLoss(""));
      },
    );
  }

  SubmitOpenOrderRequest _getOpenOrderParams(TradeState state, OrderWay orderWay, String collateralAmount) {
    String? tpPrice;
    String? slPrice;
    if (orderWay == OrderWay.openShort) {
      if (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType)) {
        tpPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPrice?.tpShort;
        slPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPrice?.slShort;
      } else if (TpSlTypeUtils.isPnl(state.userEnterOrderParams?.tpslType)) {
        tpPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpShort;
        slPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slShort;
      }
    } else if (orderWay == OrderWay.openLong) {
      if (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType)) {
        tpPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPrice?.tpLong;
        slPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPrice?.slLong;
      } else if (TpSlTypeUtils.isPnl(state.userEnterOrderParams?.tpslType)) {
        tpPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpLong;
        slPrice = state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slLong;
      }
    }

    String? vol = collateralAmount;

    return SubmitOpenOrderRequest(
      timeInForce: "GTC",
      requestId: DateTime.now().millisecondsSinceEpoch,
      poolId: state.userEnterOrderParams!.collateralCoin!.poolId!,
      orderWay: orderWay.type,
      orderMode: OrderMode.normal.value,
      marginType: state.userEnterOrderParams!.positionType!.type,
      feeMode: state.userEnterOrderParams!.feeMode!.type,
      positionMode: state.userEnterOrderParams!.positionMode!.type,
      coinCode: state.userEnterOrderParams!.collateralCoin!.coinCode!,
      pairId: state.uiNeedShowParams!.pairInfo!.pairId!,
      orderType:
          OrderTypeUtils.isMarket(state.userEnterOrderParams!.orderType) ? OrderType.market.type : OrderType.limit.type,
      slPrice: slPrice?.ifNullOrZeroToNull(),
      tpPrice: tpPrice?.ifNullOrZeroToNull(),
      price: OrderTypeUtils.isMarket(state.userEnterOrderParams!.orderType)
          ? null
          : NumberUtils.clearNumberComma(state.userEnterOrderParams!.limitOrderPrice ?? ""),
      vol: vol,
      leverage: int.tryParse(state.userEnterOrderParams!.leverage ?? ""),
    );
  }

  FutureOr<void> _onSubmitCloseOrder(SubmitCloseOrder event, Emitter<TradeState> emit) async {
    if (state.isExecuting) return;
    final isLimitPriceMode = OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType);

    if (event.orderWay == OrderWay.closeLong) {
      if (state.calculatedOrderParams?.closeOrderParams?.hasLongPosition == false) {
        _emitMessage(emit, TradeMessageType.failureNoPositionForClose);
        return;
      }

      emit(state.copyWith(isExecuting: true));
      if (isLimitPriceMode) {
        final submitCloseOrderRequest = _getLimitPriceCloseOrderParams(state, OrderWay.closeLong);
        final result = await (_submitLimitPriceCloseOrderUseCase.call(params: submitCloseOrderRequest));
        result.fold(
          (left) {
            emit(state.copyWith(isExecuting: false));
            _emitMessage(emit, TradeMessageType.failureSubmitCloseOrder, extra: [left.message]);
          },
          (right) {
            emit(state.copyWith(isExecuting: false));
            emit(state.copyWith(
              userEnterOrderParams:
                  ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
                closePositionSize: null,
              ),
            ));
            _emitMessage(emit, TradeMessageType.successSubmitCloseOrder, isError: false);
          },
        );
      } else {
        final submitCloseOrderRequest = _getMarketPriceCloseOrderParams(state, OrderWay.closeLong);
        final result = await (_submitMarketPriceCloseOrderUseCase.call(params: submitCloseOrderRequest));
        result.fold(
          (left) {
            emit(state.copyWith(isExecuting: false));
            _emitMessage(emit, TradeMessageType.failureSubmitCloseOrder, extra: [left.message]);
          },
          (right) {
            emit(state.copyWith(isExecuting: false));
            emit(state.copyWith(
              userEnterOrderParams:
                  ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
                closePositionSize: null,
              ),
            ));
            _emitMessage(emit, TradeMessageType.successSubmitCloseOrder, isError: false);
          },
        );
      }
    } else if (event.orderWay == OrderWay.closeShort) {
      if (state.calculatedOrderParams?.closeOrderParams?.hasShortPosition == false) {
        _emitMessage(emit, TradeMessageType.failureNoPositionForClose);
        return;
      }
      emit(state.copyWith(isExecuting: true));
      if (isLimitPriceMode) {
        final submitCloseOrderRequest = _getLimitPriceCloseOrderParams(state, OrderWay.closeShort);
        final result = await _submitLimitPriceCloseOrderUseCase.call(params: submitCloseOrderRequest);
        result.fold(
          (left) {
            emit(state.copyWith(isExecuting: false));
            _emitMessage(emit, TradeMessageType.failureSubmitCloseOrder, extra: [left.message]);
          },
          (right) {
            emit(state.copyWith(isExecuting: false));
            emit(state.copyWith(
              userEnterOrderParams:
                  ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
                closePositionSize: null,
              ),
            ));
            _emitMessage(emit, TradeMessageType.successSubmitCloseOrder, isError: false);
          },
        );
      } else {
        final submitCloseOrderRequest = _getMarketPriceCloseOrderParams(state, OrderWay.closeShort);
        final result = await _submitMarketPriceCloseOrderUseCase.call(params: submitCloseOrderRequest);
        result.fold(
          (left) {
            emit(state.copyWith(isExecuting: false));
            _emitMessage(emit, TradeMessageType.failureSubmitCloseOrder, extra: [left.message]);
          },
          (right) {
            emit(state.copyWith(isExecuting: false));
            emit(state.copyWith(
              userEnterOrderParams:
                  ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
                closePositionSize: null,
              ),
            ));
            _emitMessage(emit, TradeMessageType.successSubmitCloseOrder, isError: false);
          },
        );
      }
    }
  }

  SubmitMarketPriceCloseOrderRequest _getMarketPriceCloseOrderParams(TradeState state, OrderWay orderWay) {
    final position = OrderWayUtils.isLong(orderWay)
        ? state.calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem
        : state.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem;

    return SubmitMarketPriceCloseOrderRequest(
      size: state.userEnterOrderParams?.closePositionSize ?? "",
      pairId: position?.pairId ?? "",
      coinCode: position?.coinCode ?? "",
      orderType: OrderType.market.type,
      marginType: position?.marginType ?? PositionType.cross.type,
      orderWay: orderWay.type,
      poolId: position?.poolId ?? 0,
      positionMode: position?.positionMode ?? PositionMode.oneWay.type,
      positionId: position?.id ?? "",
      requestId: DateTime.now().millisecondsSinceEpoch,
    );
  }

  SubmitLimitPriceCloseOrderRequest _getLimitPriceCloseOrderParams(TradeState state, OrderWay orderWay) {
    final position = OrderWayUtils.isLong(orderWay)
        ? state.calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem
        : state.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem;

    return SubmitLimitPriceCloseOrderRequest(
      orderType: OrderType.limit.type,
      pairId: position?.pairId ?? "",
      coinCode: position?.coinCode ?? "",
      marginType: position?.marginType ?? PositionType.cross.type,
      orderWay: orderWay.type,
      poolId: position?.poolId ?? 0,
      positionMode: position?.positionMode ?? PositionMode.oneWay.type,
      requestId: DateTime.now().millisecondsSinceEpoch,
      orderMode: OrderMode.normal.value,
      price: NumberUtils.clearNumberComma(state.userEnterOrderParams!.limitOrderPrice ?? ""),
      size: state.userEnterOrderParams?.closePositionSize ?? "",
    );
  }

  FutureOr<void> _onUpdateUserAssets(UpdateUserAssets event, Emitter<TradeState> emit) async {
    // Re-fetch the original collateral list to avoid type casting issues
    final pairId = state.uiNeedShowParams?.pairInfo?.pairId;
    if (pairId == null) return;

    final allSupportedCollateralListEither = await _getCollateralListUseCase.call(params: pairId);
    if (allSupportedCollateralListEither is Left) {
      return;
    }
    final allSupportedCollateralList =
        (allSupportedCollateralListEither as Right<Failure, List<CollateralListItem>>).value;

    final collateralListForUser = _mergeAllSupportedCollateralAndUserAssets(
      allSupportedCollateralList,
      event.userAssets.list,
    );

    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
            collateralList: collateralListForUser,
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          collateralCoin: collateralListForUser.singleWhere(
            (item) => item.coinCode == (state.userEnterOrderParams?.collateralCoin?.coinCode ?? CoinCodeConstants.usdt),
          ),
        ),
      ),
    );
  }

  FutureOr<void> _onChangeFavState(ChangeFavState event, Emitter<TradeState> emit) async {
    final pairId = state.uiNeedShowParams?.pairInfo?.pairId;
    if (pairId.isNullOrEmpty()) return;

    final targetFavState = !(state.uiNeedShowParams?.pairInfo?.isFav ?? false);
    (await _changePairFavStateUseCase.call(
      params: ChangePairFavStateUseCaseParams(pairId: pairId!, isFav: targetFavState),
    ))
        .fold(
      (error) {},
      (newFavState) {
        emit(
          state.copyWith(
            uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
              pairInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo()).copyWith(
                isFav: newFavState,
              ),
            ),
          ),
        );
      },
    );
  }

  FutureOr<void> _onUpdateCrossEquity(UpdateCrossEquity event, Emitter<TradeState> emit) {
    final currentCollateralCoinCode = state.userEnterOrderParams?.collateralCoin?.coinCode ?? CoinCodeConstants.usdt;
    final crossEquity = event.crossEquity[currentCollateralCoinCode];

    TradeState newState = state.copyWith(
      uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
        collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
          crossMarginReview: ModelUtils.getOrDefault(
            state.uiNeedShowParams?.collateralInfo?.crossMarginReview,
            CrossMarginReview(),
          ).copyWith(
            marginEquity: crossEquity?.crossEquity,
            marginUpnl: crossEquity?.crossUnpnl,
            marginLeverage: crossEquity?.crossLeverage,
            marginHealth: crossEquity?.crossHealth,
            marginAvailable: NumberUtils.isZero(crossEquity?.crossAvailable)
                ? state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginAvailable
                : crossEquity?.crossAvailable,
          ),
        ),
      ),
    );

    final isolatedBalance = crossEquity?.isolatedAvailable ?? "0";
    final isolatedBalanceOfU = NumberUtils.multiply(
      isolatedBalance,
      state.userEnterOrderParams?.collateralCoin?.price ?? "1",
    );

    if (!NumberUtils.isZero(isolatedBalance)) {
      newState = newState.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(newState.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          collateralCoin:
              ModelUtils.getOrDefault(newState.userEnterOrderParams?.collateralCoin, TradeCollateralListItem())
                  .copyWith(
            balance: isolatedBalance.ifNullOrZero("--"),
            balanceOfU: isolatedBalanceOfU.ifNullOrZero("--"),
          ),
        ),
      );
    }

    final crossBalance = crossEquity?.crossAvailable ?? "0";
    final crossBalanceOfU = NumberUtils.multiply(
      crossBalance,
      state.userEnterOrderParams?.collateralCoin?.price ?? "1",
    );
    if (!NumberUtils.isZero(crossBalance)) {
      newState = newState.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(newState.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          collateralCoin:
              ModelUtils.getOrDefault(newState.userEnterOrderParams?.collateralCoin, TradeCollateralListItem())
                  .copyWith(
            crossBalance: crossBalance.ifNullOrZero("--"),
            crossBalanceOfU: crossBalanceOfU.ifNullOrZero("--"),
          ),
        ),
      );
    }

    emit(newState);
  }

  Future<void> _loadedPairInfo(Emitter<TradeState> emit, String pairId) async {
    _clearOldUiData(emit);

    await Future.wait([
      _loadPairConfig(emit, pairId),
      _loadedCollateralInfo(emit, pairId),
      _loadPriceDecimal(emit, pairId),
      _loadSimplePair(emit, pairId),
      _loadFavState(emit, pairId),
      _loadKLineData(emit, pairId),
    ]);
  }

  Future<void> _loadedCollateralInfo(Emitter<TradeState> emit, String pairId) async {
    final allSupportedCollateralListEither = await _getCollateralListUseCase.call(params: pairId);
    if (allSupportedCollateralListEither is Left) {
      _emitMessage(emit, TradeMessageType.failureFetchData);
      return;
    }
    final allSupportedCollateralList =
        (allSupportedCollateralListEither as Right<Failure, List<CollateralListItem>>).value;

    final List<TradeCollateralListItem> collateralListForUser = [];
    final isLogin = await _isLoginUseCase.call(params: null);
    if (isLogin) {
      final userAssetsResponse = await _getUserAssetsUseCase.call(params: null);
      if (userAssetsResponse is Left) {
        _emitMessage(emit, TradeMessageType.failureFetchData);
        return;
      } else {
        final userAssets = (userAssetsResponse as Right<Failure, UserAssets>).value.list;
        collateralListForUser.addAll(_mergeAllSupportedCollateralAndUserAssets(allSupportedCollateralList, userAssets));
      }
    } else {
      collateralListForUser.addAll(_mergeAllSupportedCollateralAndUserAssets(allSupportedCollateralList, null));
    }

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          collateralInfo: (state.uiNeedShowParams?.collateralInfo ?? CollateralInfo()).copyWith(
            collateralList: collateralListForUser,
          ),
        ),
        userEnterOrderParams: (ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams())).copyWith(
            collateralCoin: collateralListForUser.singleWhere((item) {
          return item.coinCode == CoinCodeConstants.usdt;
        })),
      ),
    );
  }

  List<TradeCollateralListItem> _mergeAllSupportedCollateralAndUserAssets(
    List<CollateralListItem> allSupportedCollateralList,
    List<UserAssetsItem>? userAssetsList,
  ) {
    final List<TradeCollateralListItem> result = [];

    for (final supportedCollateral in allSupportedCollateralList) {
      String? balance;
      String? price;
      String? balanceFreezeForCross;
      String? balanceFreezeForIsolated;

      if (userAssetsList != null) {
        final userAsset = userAssetsList.firstWhereOrNull((asset) => asset.coinCode == supportedCollateral.coinCode);
        balance = userAsset?.availableBalance;
        price = userAsset?.coinSubInfo?.price;
        balanceFreezeForCross = userAsset?.freezeBalance;
        balanceFreezeForIsolated = userAsset?.isolFrz;
      }

      final coin = _coinService.getCoinByCode(supportedCollateral.coinCode ?? "");

      final isolatedBalance = NumberUtils.sub(
        NumberUtils.multiply(
          balance ?? "0",
          NumberUtils.sub("1", supportedCollateral.hairCut ?? "0"),
        ),
        NumberUtils.add(balanceFreezeForIsolated ?? "0", balanceFreezeForCross ?? "0"),
      );
      final isolatedBalanceOfU = NumberUtils.multiply(isolatedBalance, price ?? "1");

      final crossBalance = NumberUtils.sub(
        NumberUtils.multiply(
          balance ?? "0",
          NumberUtils.sub("1", supportedCollateral.hairCut ?? "0"),
        ),
        NumberUtils.add(balanceFreezeForIsolated ?? "0", balanceFreezeForCross ?? "0"),
      );
      final crossBalanceOfU = NumberUtils.multiply(crossBalance, price ?? "1");

      result.add(
        TradeCollateralListItem(
          coinCode: supportedCollateral.coinCode.ifNullOrEmpty(""),
          tokenLogo: supportedCollateral.collateralLogo.ifNullOrEmpty(""),
          tokenName: supportedCollateral.coinName.ifNullOrEmpty(""),
          tokenFullName: coin?.tokenName,
          balance: isolatedBalance.ifNullOrZero("--"),
          balanceOfU: isolatedBalanceOfU.ifNullOrZero("--"),
          crossBalance: crossBalance.ifNullOrZero("--"),
          crossBalanceOfU: crossBalanceOfU.ifNullOrZero("--"),
          poolId: supportedCollateral.poolId ?? 0,
          decimal: _decimalConfigService.queryByPairId(supportedCollateral.coinCode).balanceDecimal,
          hairCut: supportedCollateral.hairCut,
          price: price,
        ),
      );
    }

    return result;
  }

  Future<void> _loadedOrderParamsInfo(Emitter<TradeState> emit, String pairId) async {
    String? longPositionSize;
    String? shortPositionSize;
    bool? hasLongPosition;
    bool? hasShortPosition;
    PositionItem? currentSelectedLongPositionItem;
    PositionItem? currentSelectedShortPositionItem;
    bool? needShowClosePositionSeekBar;
    String? canCloseMaxPositionSize;
    PositionMode? positionMode = state.userEnterOrderParams?.positionMode;

    final oneWayPositions = _accountPositionService.getOneWayPositions();
    final hedgePositions = _accountPositionService.getHedgePositions();
    final atomicPositions = _accountPositionService.getAtomicPositions();

    if (oneWayPositions.isNotEmpty) {
      positionMode = PositionMode.oneWay;
      needShowClosePositionSeekBar = true;
      longPositionSize = oneWayPositions
          .where((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId)
          .fold("0", (sum, item) => NumberUtils.add(sum, item.holdSize ?? "0"))
          .toString();
      shortPositionSize = oneWayPositions
          .where((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId)
          .fold("0", (sum, item) => NumberUtils.add(sum, item.holdSize ?? "0"))
          .toString();
      hasLongPosition = !NumberUtils.isZero(longPositionSize);
      hasShortPosition = !NumberUtils.isZero(shortPositionSize);
      currentSelectedLongPositionItem =
          oneWayPositions.firstWhereOrNull((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId);
      currentSelectedShortPositionItem =
          oneWayPositions.firstWhereOrNull((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId);

      canCloseMaxPositionSize = NumberUtils.max(longPositionSize, shortPositionSize);
    } else if (hedgePositions.isNotEmpty) {
      positionMode = PositionMode.hedge;
      needShowClosePositionSeekBar = false;

      longPositionSize = hedgePositions
          .where((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId)
          .fold("0", (sum, item) => NumberUtils.add(sum, item.holdSize ?? "0"))
          .toString();
      shortPositionSize = hedgePositions
          .where((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId)
          .fold("0", (sum, item) => NumberUtils.add(sum, item.holdSize ?? "0"))
          .toString();
      hasLongPosition = !NumberUtils.isZero(longPositionSize);
      hasShortPosition = !NumberUtils.isZero(shortPositionSize);
      currentSelectedLongPositionItem =
          hedgePositions.firstWhereOrNull((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId);
      currentSelectedShortPositionItem =
          hedgePositions.firstWhereOrNull((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId);

      canCloseMaxPositionSize = NumberUtils.max(longPositionSize, shortPositionSize);
    } else if (atomicPositions.isNotEmpty) {
      positionMode = PositionMode.atomic;
      needShowClosePositionSeekBar = false;

      longPositionSize = atomicPositions
              .firstWhereOrNull((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId)
              ?.holdSize ??
          "0";
      shortPositionSize = atomicPositions
              .firstWhereOrNull((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId)
              ?.holdSize ??
          "0";
      hasLongPosition = !NumberUtils.isZero(longPositionSize);
      hasShortPosition = !NumberUtils.isZero(shortPositionSize);
      currentSelectedLongPositionItem =
          atomicPositions.firstWhereOrNull((item) => OrderWayUtils.isLongByType(item.side) && item.pairId == pairId);
      currentSelectedShortPositionItem =
          atomicPositions.firstWhereOrNull((item) => OrderWayUtils.isShortByType(item.side) && item.pairId == pairId);

      canCloseMaxPositionSize = NumberUtils.max(longPositionSize, shortPositionSize);
    }

    FeeMode? feeMode = state.userEnterOrderParams?.feeMode;
    if (_accountPositionService.hasFlatFeeModePosition()) {
      feeMode = FeeMode.flat;
    } else if (_accountPositionService.hasPnlFeeModePosition()) {
      feeMode = FeeMode.profitShare;
    }

    final hasIsolatedPosition = _accountPositionService.hasIsolatedPosition();
    final hasCrossPosition = _accountPositionService.hasCrossPosition();
    PositionType? positionType = state.userEnterOrderParams?.positionType;
    if (hasIsolatedPosition) {
      positionType = PositionType.isolated;
    } else if (hasCrossPosition) {
      positionType = PositionType.cross;
    }

    emit(
      state.copyWith(
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          positionMode: positionMode,
          feeMode: feeMode,
          positionType: positionType,
          closePositionSize: canCloseMaxPositionSize,
        ),
        calculatedOrderParams: ModelUtils.getOrDefault(state.calculatedOrderParams, CalculatedOrderParams()).copyWith(
          closeOrderParams: ModelUtils.getOrDefault(
            state.calculatedOrderParams?.closeOrderParams,
            CalculatedCloseOrderParams(),
          ).copyWith(
            longPositionSize: longPositionSize,
            shortPositionSize: shortPositionSize,
            hasLongPosition: hasLongPosition,
            hasShortPosition: hasShortPosition,
            currentSelectedLongPositionItem: currentSelectedLongPositionItem,
            currentSelectedShortPositionItem: currentSelectedShortPositionItem,
            needShowClosePositionSeekBar: needShowClosePositionSeekBar,
            canCloseMaxPositionSize: canCloseMaxPositionSize,
          ),
        ),
      ),
    );
  }

  Future<void> _fillToDefaultUserEnterOrderParams(Emitter<TradeState> emit, String pairId) async {
    final userSelectedCollateralCoinId = await _getUserSelectedCollateralCoinUseCase.call(params: null);

    final userSelectedLeverage = await _getUserSelectedLeverageUseCase.call(params: null);
    final maxLeverage = state.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage
            ?.toString()
            .ifNullOrEmpty(TradeConfigConstants.defaultLeverage) ??
        TradeConfigConstants.defaultLeverage;
    final defaultLeverage = TradeConfigConstants.defaultLeverage;

    final String leverage;
    if (userSelectedLeverage.isNullOrEmpty() || NumberUtils.isZero(userSelectedLeverage)) {
      if (NumberUtils.compareStringNumbers(maxLeverage, defaultLeverage) == CompareResult.less) {
        leverage = maxLeverage;
      } else {
        leverage = defaultLeverage;
      }
    } else {
      if (NumberUtils.compareStringNumbers(userSelectedLeverage, maxLeverage) == CompareResult.greater) {
        leverage = maxLeverage;
      } else {
        leverage = userSelectedLeverage!;
      }
    }
    await _saveUserSelectedLeverageUseCase.call(params: leverage);

    final userSelectedOrderType = await _getUserSelectedOrderTypeUseCase.call(params: null);
    final OrderType orderType;
    if (userSelectedOrderType.isNullOrEmpty()) {
      await _saveUserSelectedOrderTypeUseCase.call(params: OrderType.market.name);
      orderType = OrderType.market;
    } else {
      orderType = OrderType.values.firstWhereOrNull((e) => e.name == userSelectedOrderType) ?? OrderType.market;
    }

    final userSelectedPositionMode = await _getUserSelectedPositionModeUseCase.call(params: null);
    PositionMode positionMode =
        PositionMode.values.firstWhereOrNull((e) => e.name == userSelectedPositionMode) ?? PositionMode.oneWay;
    if (_accountPositionService.hasHedgePositions()) {
      positionMode = PositionMode.hedge;
    } else if (_accountPositionService.hasOneWayPositions()) {
      positionMode = PositionMode.oneWay;
    } else if (_accountPositionService.hasAtomicPositions()) {
      positionMode = PositionMode.atomic;
    }
    await _saveUserSelectedPositionModeUseCase.call(params: positionMode.name);

    final userSelectedPositionType = await _getUserSelectedPositionTypeUseCase.call(params: null);
    PositionType positionType =
        PositionType.values.firstWhereOrNull((e) => e.name == userSelectedPositionType) ?? PositionType.isolated;
    if (_accountPositionService.hasCrossPosition()) {
      positionType = PositionType.cross;
    } else if (_accountPositionService.hasIsolatedPosition()) {
      positionType = PositionType.isolated;
    }
    await _saveUserSelectedPositionTypeUseCase.call(params: positionType.name);

    final userSelectedFeeMode = await _getUserSelectedFeeModeUseCase.call(params: null);
    FeeMode feeMode;
    feeMode = FeeMode.values.firstWhereOrNull((e) => e.name == userSelectedFeeMode) ?? FeeMode.profitShare;
    if (_accountPositionService.hasFlatFeeModePosition()) {
      feeMode = FeeMode.flat;
    } else {
      feeMode = FeeMode.profitShare;
    }
    await _saveUserSelectedFeeModeUseCase.call(params: feeMode.name);

    final userSelectedCollateralAmountOfU = await _getUserSelectedCollateralAmountUseCase.call(params: null);
    String? collateralAmountOfU;
    if (userSelectedCollateralAmountOfU.isNullOrEmpty()) {
      await _saveUserSelectedCollateralAmountUseCase.call(params: TradeConfigConstants.defaultCollateralAmountOfU);
      collateralAmountOfU = TradeConfigConstants.defaultCollateralAmountOfU;
    } else {
      if (NumberUtils.compareStringNumbers(
            userSelectedCollateralAmountOfU,
            state.userEnterOrderParams?.collateralCoin?.balanceOfU ?? "0",
          ) ==
          CompareResult.greater) {
        collateralAmountOfU = state.userEnterOrderParams?.collateralCoin?.balanceOfU;
      } else {
        collateralAmountOfU = userSelectedCollateralAmountOfU;
      }
    }

    if (NumberUtils.compareStringNumbers(collateralAmountOfU, "1") == CompareResult.less) {
      collateralAmountOfU = "1";
    }

    final userSelectedOpenOrderType = await _getUserSelectedOpenOrderTypeUseCase.call(params: null);
    final OpenOrderType openOrderType =
        OpenOrderType.values.firstWhereOrNull((e) => e.name == userSelectedOpenOrderType) ?? OpenOrderType.collateral;
    await _saveUserSelectedOpenOrderTypeUseCase.call(params: openOrderType.name);
    final limitOrderPrice = OrderTypeUtils.isLimit(orderType)
        ? NumberUtils.formatThousandSeparator(
            state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price.ifNullOrEmpty("0") ?? "0",
            decimalDigits: state.uiNeedShowParams?.pairInfo?.priceDecimal ?? DecimalConfigConstants.defaultPriceDecimal,
          )
        : null;

    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          pairInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo()).copyWith(
            limitOrderPriceForUi: limitOrderPrice,
          ),
          collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
            collateralAmount: NumberUtils.divide(
              collateralAmountOfU ?? "0",
              state.uiNeedShowParams?.collateralInfo?.collateralList
                      ?.firstWhere(
                        (item) {
                          if (userSelectedCollateralCoinId.isNullOrEmpty()) {
                            return item.coinCode == CoinCodeConstants.usdt;
                          } else {
                            return item.coinCode == userSelectedCollateralCoinId;
                          }
                        },
                      )
                      .price
                      .ifNullOrEmpty("1") ??
                  "1",
            ),
            flatFee: FlatFee.getFlatFee(
              state.uiNeedShowParams?.pairInfo?.pairConfig?.baseFeeRate ?? "0",
              NumberUtils.multiply(
                  NumberUtils.divide(
                    collateralAmountOfU ?? "0",
                    state.uiNeedShowParams?.collateralInfo?.collateralList
                            ?.firstWhere(
                              (item) {
                                if (userSelectedCollateralCoinId.isNullOrEmpty()) {
                                  return item.coinCode == CoinCodeConstants.usdt;
                                } else {
                                  return item.coinCode == userSelectedCollateralCoinId;
                                }
                              },
                            )
                            .price
                            .ifNullOrEmpty("1") ??
                        "1",
                  ),
                  leverage),
            ),
            slippageFee: SlippageFee.getSlippageFee(
              OpenOrderTypeUtils.isCollateral(openOrderType)
                  ? NumberUtils.multiply(collateralAmountOfU ?? "0", leverage.toString())
                  : collateralAmountOfU ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.priceImpactScalar ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.maxSlippage ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.fixedSlippage ?? "0",
              state.uiNeedShowParams?.collateralInfo?.collateralList?.firstWhere(
                    (item) {
                      if (userSelectedCollateralCoinId.isNullOrEmpty()) {
                        return item.coinCode == CoinCodeConstants.usdt;
                      } else {
                        return item.coinCode == userSelectedCollateralCoinId;
                      }
                    },
                  ).price ??
                  "0",
            ),
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          leverage: leverage,
          positionType: positionType,
          positionMode: positionMode,
          feeMode: feeMode,
          collateralCoin: state.uiNeedShowParams?.collateralInfo?.collateralList?.firstWhere(
            (item) {
              if (userSelectedCollateralCoinId.isNullOrEmpty()) {
                return item.coinCode == CoinCodeConstants.usdt;
              } else {
                return item.coinCode == userSelectedCollateralCoinId;
              }
            },
          ),
          orderType: orderType,
          openOrderType: openOrderType,
          limitOrderPrice: limitOrderPrice,
          collateralAmountOfU: collateralAmountOfU,
          tpslType: TpSlType.price,
          takeProfit: null,
          stopLoss: null,
          closePositionSize: state.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize?.toString(),
        ),
      ),
    );
  }

  Future<void> _subscribeAll(Emitter<TradeState> emit, String pairId) async {
    // subscribe user assets update
    _userAssetStream?.cancel();
    _userAssetStream = _userAssetsService.getUserAssetsStream().listen((userAssets) {
      add(TradeEvent.updateUserAssets(userAssets));
    });

    // subscribe cross equity update
    _crossEquityStream?.cancel();
    _crossEquityStream = _accountCrossEquityService.getCrossEquityStream().listen((crossEquity) {
      add(TradeEvent.updateCrossEquity(crossEquity));
    });

    // subscribe pair price update
    final isSubscribeSuccess = await _subscribeTickerUseCase.call(params: pairId);
    if (!isSubscribeSuccess) {
      _emitMessage(emit, TradeMessageType.failureFetchData);
      return;
    }

    // receive pair price update
    _singleTickerStream?.cancel();
    _singleTickerStream = _websocketDispatchService.getSingleTickerStream().listen((SingleTicker singleTicker) {
      if (singleTicker.pairId == pairId) {
        add(TradeEvent.updateTicker(pairId, singleTicker));
      }
    });

    // receive position change
    _positionsStream?.cancel();
    _positionsStream = _accountPositionService.getPositionsStream().listen((newPositions) {
      add(TradeEvent.updatePositions(newPositions));
    });

    // receive trade fill
    _tradeFillStream?.cancel();
    _tradeFillStream = _tradeFillService.getTradeFillStream().listen((tradeFill) {
      add(TradeEvent.updateTradeFill(tradeFill));
    });

    // receive pair max leverage change
    _pairStream?.cancel();
    _pairStream = _pairService.getPairStream().listen((pairList) {
      final newChangePair = pairList.firstWhereOrNull((pair) => pair.pairId == pairId);
      if (newChangePair == null) return;

      final newMaxLeverage = newChangePair.maxLeverage;
      final currentMaxLeverage = state.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage;
      if (newMaxLeverage == null || newMaxLeverage == 0) return;
      if (currentMaxLeverage == null || currentMaxLeverage == 0) return;

      if (newMaxLeverage != currentMaxLeverage) {
        add(TradeEvent.updateNewMaxLeverage(currentMaxLeverage, newMaxLeverage));
      }
    });
  }

  Future<void> _emitMessage(
    Emitter<TradeState> emit,
    TradeMessageType messageType, {
    bool isError = true,
    List<dynamic>? extra,
  }) async {
    if (!emit.isDone) {
      emit(state.copyWith(message: Message(type: messageType, isError: isError, extra: extra)));
      if (!emit.isDone) {
        emit(state.copyWith(message: null));
      }
    }
  }

  FutureOr<void> _onUpdateOpenOrderType(UpdateOpenOrderType event, Emitter<TradeState> emit) async {
    await _saveUserSelectedOpenOrderTypeUseCase.call(params: event.openOrderType.name);

    final currentOpenOrderType = state.userEnterOrderParams?.openOrderType;
    final isCurrentPositionSize = OpenOrderTypeUtils.isPositionSize(currentOpenOrderType);
    final isCurrentCollateral = OpenOrderTypeUtils.isCollateral(currentOpenOrderType);
    String? currentCollateralAmountOfU = state.userEnterOrderParams?.collateralAmountOfU;
    final currentLeverage = state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage;
    String? currentCollateralAmount;

    if (currentCollateralAmountOfU.isNotEmpty()) {
      if (isCurrentPositionSize && event.openOrderType == OpenOrderType.collateral) {
        currentCollateralAmountOfU = NumberUtils.divide(currentCollateralAmountOfU!, currentLeverage);
        if (NumberUtils.compareStringNumbers(currentCollateralAmountOfU, "1") == CompareResult.less) {
          currentCollateralAmountOfU = "1";
        }
        currentCollateralAmount = NumberUtils.divide(
            currentCollateralAmountOfU, state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1");
      } else if (isCurrentCollateral && event.openOrderType == OpenOrderType.positionSize) {
        currentCollateralAmount = NumberUtils.divide(
            currentCollateralAmountOfU!, state.userEnterOrderParams?.collateralCoin?.price.ifNullOrEmpty("1") ?? "1");
        currentCollateralAmountOfU = NumberUtils.multiply(currentCollateralAmountOfU, currentLeverage);
      }
    }

    emit(
      state.copyWith(
        uiNeedShowParams: ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams()).copyWith(
          collateralInfo: ModelUtils.getOrDefault(state.uiNeedShowParams?.collateralInfo, CollateralInfo()).copyWith(
            collateralAmount: currentCollateralAmount,
            flatFee: FlatFee.getFlatFee(
              state.uiNeedShowParams?.pairInfo?.pairConfig?.baseFeeRate ?? "0",
              NumberUtils.multiply(currentCollateralAmount ?? "0", currentLeverage),
            ),
            slippageFee: SlippageFee.getSlippageFee(
              OpenOrderTypeUtils.isCollateral(event.openOrderType)
                  ? NumberUtils.multiply(currentCollateralAmountOfU ?? "0", currentLeverage)
                  : currentCollateralAmountOfU ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.priceImpactScalar ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.maxSlippage ?? "0",
              state.uiNeedShowParams?.pairInfo?.pairConfig?.fixedSlippage ?? "0",
              state.userEnterOrderParams?.collateralCoin?.price ?? "0",
            ),
          ),
        ),
        userEnterOrderParams: ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams()).copyWith(
          openOrderType: event.openOrderType,
          collateralAmountOfU: currentCollateralAmountOfU,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateKLineGranularity(UpdateKLineGranularity event, Emitter<TradeState> emit) async {
    await _saveKLineGranularityUseCase.call(params: event.value);

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          kLineData: null,
          kLineGranularity: event.value,
        ),
      ),
    );

    final kLineData = await _getKLineDataUseCase.call(
        params: GetKLineParams(pairId: state.uiNeedShowParams?.pairInfo?.pairId ?? "", granularity: event.value));
    if (kLineData is Left<Failure, List<KLineItem>>) {
      _emitMessage(emit, TradeMessageType.failureFetchData);
      return;
    }
    final kLineDataList = (kLineData as Right<Failure, List<KLineItem>>).value;

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          kLineData: kLineDataList,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateKLineMainIndicator(UpdateKLineMainIndicator event, Emitter<TradeState> emit) async {
    await _saveKLineMainIndicatorUseCase.call(params: event.value?.name ?? "");

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          kLineMainIndicator: event.value,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateKLineSubIndicator(UpdateKLineSubIndicator event, Emitter<TradeState> emit) async {
    await _saveKLineSubIndicatorUseCase.call(params: event.value?.name ?? "");

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          kLineSubIndicator: event.value,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateKLineCandlestickStyle(UpdateKLineCandlestickStyle event, Emitter<TradeState> emit) async {
    await _saveKLineCandlestickStyleUseCase.call(params: event.value?.name ?? "");

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          kLineCandlestickStyle: event.value,
        ),
      ),
    );
  }

  Future<void> _loadKLineData(Emitter<TradeState> emit, String pairId) async {
    // 先获取保存的时间粒度设置
    final kLineGranularity = await _getKLineGranularityUseCase.call(params: null);
    final kLineMainIndicator = await _getKLineMainIndicatorUseCase.call(params: null);
    final kLineSubIndicator = await _getKLineSubIndicatorUseCase.call(params: null);
    final kLineCandlestickStyle = await _getKLineCandlestickStyleUseCase.call(params: null);

    // 使用正确的时间粒度获取K线数据
    final effectiveGranularity = kLineGranularity.ifNullOrEmpty("1m");
    final kLineData =
        await _getKLineDataUseCase.call(params: GetKLineParams(pairId: pairId, granularity: effectiveGranularity));
    if (kLineData is Left<Failure, List<KLineItem>>) {
      _emitMessage(emit, TradeMessageType.failureFetchData);
      return;
    }
    final kLineDataList = (kLineData as Right<Failure, List<KLineItem>>).value;

    if (!emit.isDone) {
      emit(
        state.copyWith(
          uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
            pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
              pairId: pairId,
            ),
            kLineData: kLineDataList,
            kLineGranularity: effectiveGranularity,
            kLineMainIndicator: IndicatorType.values.firstWhereOrNull((e) => e.name == kLineMainIndicator),
            kLineSubIndicator: SubChartType.values.firstWhereOrNull((e) => e.name == kLineSubIndicator),
            kLineCandlestickStyle: CandlestickStyleType.values.firstWhereOrNull((e) => e.name == kLineCandlestickStyle),
          ),
        ),
      );
    }
  }

  Future<void> _loadFavState(Emitter<TradeState> emit, String pairId) async {
    bool isFav = false;
    final isFavEither = await _getPairFavStateUseCase.call(params: pairId);
    if (isFavEither is Right<Failure, bool>) {
      isFav = isFavEither.value;
    }
    if (!emit.isDone) {
      emit(
        state.copyWith(
          uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
            pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
              pairId: pairId,
              isFav: isFav,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _loadPriceDecimal(Emitter<TradeState> emit, String pairId) async {
    final hasDecimalConfigCache = _decimalConfigService.hasDecimalConfigCache();

    int priceDecimal = DecimalConfigItem.defaultConfig().priceDecimal;
    if (!hasDecimalConfigCache) {
      await _decimalConfigService.reloadAllData(isForce: true);
    }
    priceDecimal = _decimalConfigService.queryByPairId(pairId).priceDecimal;

    if (!emit.isDone) {
      emit(
        state.copyWith(
          uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
            pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
              pairId: pairId,
              priceDecimal: priceDecimal,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _loadSimplePair(Emitter<TradeState> emit, String pairId, {int retryCount = 3}) async {
    final simplePair = _pairService.queryByPairId(pairId);
    if (simplePair == null) {
      if (retryCount > 0) {
        await _pairService.reloadAllData();
        await _loadSimplePair(emit, pairId, retryCount: retryCount - 1);
      } else {
        _emitMessage(emit, TradeMessageType.failureFetchData);
      }
      return;
    }

    if (!emit.isDone) {
      emit(
        state.copyWith(
          uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
            pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
              pairId: pairId,
              baseToken: simplePair.baseToken,
              quoteToken: simplePair.quoteToken,
              baseTokenLogo: simplePair.baseTokenLogo,
              tradePairPrice:
                  ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo?.tradePairPrice, TradePairPrice()).copyWith(
                pairId: pairId,
                price: simplePair.price,
                volume24: simplePair.volume24h,
                changePercentage: simplePair.c,
                fundingFeeRate: null,
              ),
            ),
          ),
        ),
      );
    }
  }

  Future<void> _loadPairConfig(Emitter<TradeState> emit, String pairId, {int retryCount = 3}) async {
    final pairConfigEither = await _getPairConfigUseCase.call(params: pairId);
    if (pairConfigEither is Left<Failure, PairConfig>) {
      if (retryCount > 0) {
        await Future.delayed(const Duration(seconds: 1));
        await _loadPairConfig(emit, pairId, retryCount: retryCount - 1);
      } else {
        _emitMessage(emit, TradeMessageType.failureFetchData);
      }
      return;
    }
    final pairConfig = (pairConfigEither as Right<Failure, PairConfig>).value;

    if (!emit.isDone) {
      emit(
        state.copyWith(
          uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
            pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
              pairId: pairId,
              pairConfig: pairConfig,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _clearOldUiData(Emitter<TradeState> emit) async {
    emit(state.copyWith(uiNeedShowParams: null));
  }

  Future<void> _loadedUiOptionsParams(Emitter<TradeState> emit, String pairId) async {
    final isShowOrderConfirm = await _getShowOrderConfirmUseCase.call(params: null);
    final isUseAutoSwitchToMaxLeverage = await _getUseAutoSwitchToMaxLeverageUseCase.call(params: null);
    final isMaxLeverageChangeAlert = await _getMaxLeverageChangeAlertUseCase.call(params: null);

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          isShowOrderConfirm: isShowOrderConfirm,
          isUseAutoSwitchToMaxLeverage: isUseAutoSwitchToMaxLeverage,
          isEnableMaxLeverageChangeAlert: isMaxLeverageChangeAlert,
        ),
      ),
    );
  }

  Future<void> _onToggleShowOrderConfirm(ToggleShowOrderConfirm event, Emitter<TradeState> emit) async {
    final isShowOrderConfirm = await _getShowOrderConfirmUseCase.call(params: null);
    emit(state.copyWith(uiNeedShowParams: state.uiNeedShowParams?.copyWith(isShowOrderConfirm: !isShowOrderConfirm)));
    await _saveShowOrderConfirmUseCase.call(params: !isShowOrderConfirm);
  }

  Future<void> _onDisableShowOrderConfirm(DisableShowOrderConfirm event, Emitter<TradeState> emit) async {
    emit(state.copyWith(uiNeedShowParams: state.uiNeedShowParams?.copyWith(isShowOrderConfirm: false)));
    await _saveShowOrderConfirmUseCase.call(params: false);
  }

  Future<void> _onToggleUseAutoSwitchToMaxLeverage(
      ToggleUseAutoSwitchToMaxLeverage event, Emitter<TradeState> emit) async {
    final isUseAutoSwitchToMaxLeverage = await _getUseAutoSwitchToMaxLeverageUseCase.call(params: null);
    emit(state.copyWith(
        uiNeedShowParams:
            state.uiNeedShowParams?.copyWith(isUseAutoSwitchToMaxLeverage: !isUseAutoSwitchToMaxLeverage)));
    await _saveUseAutoSwitchToMaxLeverageUseCase.call(params: !isUseAutoSwitchToMaxLeverage);
  }

  Future<void> _onUpdateTradeFill(UpdateTradeFill event, Emitter<TradeState> emit) async {
    final tradeFill = event.tradeFill;

    if (!OrderWayUtils.isClose(tradeFill.orderWay)) return;
    if (!FeeModeUtils.isProfitShare(FeeModeUtils.convert(tradeFill.feeMode))) return;

    String pnl = tradeFill.donePnlUsd ?? "0";
    if (NumberUtils.isLessThanZero(pnl)) {
      if (NumberUtils.isGreaterThanZero(tradeFill.coinPrice ?? "0")) {
        pnl = NumberUtils.divide(pnl, tradeFill.coinPrice ?? "0");
      } else {
        pnl = "0";
      }
    }
    final pnlText = "${NumberUtils.isGreaterThanZero(pnl) ? "+" : ""}$pnl";
    final currency = NumberUtils.isGreaterThanZero(pnl) ? "USDT" : tradeFill.coinName ?? "USDT";
    final feeSavedUsd = tradeFill.feeSavedUsd ?? "0";

    _emitMessage(
      emit,
      TradeMessageType.toastTradeFill,
      isError: false,
      extra: [pnlText, currency, feeSavedUsd],
    );
  }

  Future<void> _onUpdateNewMaxLeverage(UpdateNewMaxLeverage event, Emitter<TradeState> emit) async {
    final newMaxLeverage = event.newMaxLeverage;
    final currentMaxLeverage = event.currentMaxLeverage;
    final isUseAutoSwitchToMaxLeverage = state.uiNeedShowParams?.isUseAutoSwitchToMaxLeverage ?? false;

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          pairInfo: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo, TradePairInfo())).copyWith(
            pairConfig: (ModelUtils.getOrDefault(state.uiNeedShowParams?.pairInfo?.pairConfig, PairConfig())).copyWith(
              maxLeverage: newMaxLeverage,
            ),
          ),
        ),
      ),
    );

    if (isUseAutoSwitchToMaxLeverage) {
      emit(
        state.copyWith(
          userEnterOrderParams: (ModelUtils.getOrDefault(state.userEnterOrderParams, UserEnterOrderParams())).copyWith(
            leverage: newMaxLeverage.toString(),
          ),
        ),
      );

      if (state.uiNeedShowParams?.isEnableMaxLeverageChangeAlert ?? false) {
        _emitMessage(
          isError: false,
          emit,
          TradeMessageType.useAutoSwitchToNewMaxLeverageWhenMaxLeverageChange,
          extra: [
            state.uiNeedShowParams?.pairInfo?.baseToken ?? "",
            currentMaxLeverage.toString(),
            newMaxLeverage.toString(),
          ],
        );
      }
    } else {
      if (state.uiNeedShowParams?.isEnableMaxLeverageChangeAlert ?? false) {
        _emitMessage(
          isError: false,
          emit,
          TradeMessageType.noUseAutoSwitchToNewMaxLeverageWhenMaxLeverageChange,
          extra: [
            state.uiNeedShowParams?.pairInfo?.baseToken ?? "",
            currentMaxLeverage.toString(),
            newMaxLeverage.toString(),
          ],
        );
      }
    }
  }

  Future<void> _onUpdateCollateral(UpdateCollateral event, Emitter<TradeState> emit) async {
    final allSupportedCollateralListEither = await _getCollateralListUseCase.call(params: event.pairId);
    if (allSupportedCollateralListEither is Left) {
      _emitMessage(emit, TradeMessageType.failureFetchData);
      return;
    }
    final allSupportedCollateralList =
        (allSupportedCollateralListEither as Right<Failure, List<CollateralListItem>>).value;

    final List<TradeCollateralListItem> collateralListForUser = [];
    final isLogin = await _isLoginUseCase.call(params: null);
    if (isLogin) {
      final userAssetsResponse = await _getUserAssetsUseCase.call(params: null);
      if (userAssetsResponse is Left) {
        _emitMessage(emit, TradeMessageType.failureFetchData);
        return;
      } else {
        final userAssets = (userAssetsResponse as Right<Failure, UserAssets>).value.list;
        collateralListForUser.addAll(_mergeAllSupportedCollateralAndUserAssets(allSupportedCollateralList, userAssets));
      }
    } else {
      collateralListForUser.addAll(_mergeAllSupportedCollateralAndUserAssets(allSupportedCollateralList, null));
    }

    emit(
      state.copyWith(
        uiNeedShowParams: (ModelUtils.getOrDefault(state.uiNeedShowParams, UiNeedShowParams())).copyWith(
          collateralInfo: (state.uiNeedShowParams?.collateralInfo ?? CollateralInfo()).copyWith(
            collateralList: collateralListForUser,
          ),
        ),
      ),
    );
  }

  Future<void> _onToggleMaxLeverageChangeAlert(ToggleMaxLeverageChangeAlert event, Emitter<TradeState> emit) async {
    final isEnableMaxLeverageChangeAlert = await _getMaxLeverageChangeAlertUseCase.call(params: null);
    emit(state.copyWith(
        uiNeedShowParams:
            state.uiNeedShowParams?.copyWith(isEnableMaxLeverageChangeAlert: !isEnableMaxLeverageChangeAlert)));
    await _saveMaxLeverageChangeAlertUseCase.call(params: !isEnableMaxLeverageChangeAlert);
  }
}
