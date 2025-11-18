import 'dart:async';

import 'package:ignix/calculator/tpsl.dart';
import 'package:ignix/calculator/unrealized_pnl.dart';
import 'package:ignix/core/constants.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/data/user/models/submit_order_request.dart';
import 'package:ignix/data/user/models/submit_update_position_collateral_request.dart';
import 'package:ignix/data/user/models/submit_update_position_tp_sl_request.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:ignix/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/user/usecase/get_open_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/reverse_order_use_case.dart';
import 'package:ignix/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_market_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_update_position_collateral_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_update_position_tpsl_use_case.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/service/trading_config_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/trade_active_position/bottomsheet/position_details/position_detail_event.dart';
import 'package:ignix/ui/trade_active_position/bottomsheet/position_details/position_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PositionDetailBloc extends Bloc<PositionDetailEvent, PositionDetailState> {
  final WebsocketDispatchService _websocketDispatchService;
  final PairService _pairService;
  final AccountPositionService _accountPositionService;
  final SubscribeTickerNoCancelOtherTickerUseCase _subscribeTickerUseCase;
  final SubmitUpdatePositionTpslUseCase _submitUpdatePositionTpslUseCase;
  final SubmitUpdatePositionCollateralUseCase _submitUpdatePositionCollateralUseCase;
  final ReverseOrderUseCase _reverseOrderUseCase;
  final SubmitMarketPriceCloseOrderUseCase _submitMarketPriceCloseOrderUseCase;
  final GetShowOrderConfirmUseCase _getShowOrderConfirmUseCase;
  final SaveShowOrderConfirmUseCase _saveShowOrderConfirmUseCase;
  final TradingConfigService _tradingConfigService;

  StreamSubscription<SingleTicker>? _singleTickerStream;
  StreamSubscription<PositionItem>? _singlePositionStream;

  PositionDetailBloc(
    this._websocketDispatchService,
    this._pairService,
    this._accountPositionService,
    this._subscribeTickerUseCase,
    this._submitUpdatePositionTpslUseCase,
    this._submitUpdatePositionCollateralUseCase,
    this._reverseOrderUseCase,
    this._submitMarketPriceCloseOrderUseCase,
    this._tradingConfigService,
    this._getShowOrderConfirmUseCase,
    this._saveShowOrderConfirmUseCase,
  ) : super(PositionDetailState.initial()) {
    on<Initialize>(_onInitial);
    on<UpdateTicker>(_onUpdateTicker);
    on<UpdateTpSlType>(_onUpdateTpSlType);
    on<UpdateTakeProfit>(_onUpdateTakeProfit);
    on<UpdateStopLoss>(_onUpdateStopLoss);
    on<ClearTpSl>(_onClearTpSl);
    on<SubmitTpSl>(_onSubmitTpSl);
    on<UpdateCollateral>(_onUpdateCollateral);
    on<SubmitCollateral>(_onSubmitCollateral);
    on<Reverse>(_onReverse);
    on<ClosePosition>(_onClosePosition);
    on<DisableShowOrderConfirm>(_onDisableShowOrderConfirm);
  }

  FutureOr<void> _onInitial(Initialize event, Emitter<PositionDetailState> emit) async {
    final positionItem = event.newPositionItem ?? _accountPositionService.getPositionById(event.positionId);
    if (positionItem == null) {
      _emitMessage(emit, PositionDetailMessageType.failureFetchPosition, isError: true, extra: [event.positionId]);
      return;
    }

    final pairId = positionItem.pairId;
    if (pairId.isNullOrEmpty()) {
      _emitMessage(emit, PositionDetailMessageType.failureFetchPosition, isError: true, extra: [event.positionId]);
      return;
    }

    final pairItem = _pairService.queryByPairId(pairId);
    if (pairItem == null) {
      _emitMessage(emit, PositionDetailMessageType.failureFetchPosition, isError: true, extra: [pairId]);
      return;
    }

    final indexPrice = pairItem.price.ifNullOrEmpty("0");

    final isSubscribeSuccess = await _subscribeTickerUseCase.call(params: positionItem.pairId!);
    if (!isSubscribeSuccess) {
      _emitMessage(
        emit,
        PositionDetailMessageType.failureFetchPosition,
        isError: true,
        extra: [positionItem.pairId],
      );
      return;
    }

    // receive pair price update
    _singleTickerStream?.cancel();
    _singleTickerStream = _websocketDispatchService.getSingleTickerStream().listen(
      (SingleTicker singleTicker) {
        if (singleTicker.pairId == pairId) {
          add(PositionDetailEvent.updateTicker(singleTicker));
        }
      },
    );

    _singlePositionStream?.cancel();
    _singlePositionStream = _accountPositionService.getSinglePositionStream().listen((newPositionItem) {
      if (newPositionItem.id == event.positionId) {
        add(PositionDetailEvent.initialize(positionId: newPositionItem.id!, newPositionItem: newPositionItem));
      }
    });

    final tpPrice = positionItem.tpPrice.ifNullOrEmpty("0") == "0" ? null : positionItem.tpPrice;
    final slPrice = positionItem.slPrice.ifNullOrEmpty("0") == "0" ? null : positionItem.slPrice;

    String? tpPnl;
    String? slPnl;
    if (OrderWayUtils.isLongByType(positionItem.side)) {
      if (!tpPrice.isNullOrEmpty()) {
        tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
          tpPrice: tpPrice!,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
        );
      }
      if (!slPrice.isNullOrEmpty()) {
        slPnl = TpslPriceToPnl.calculateLongSlByPrice(
          stopLossPrice: slPrice!,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
        );
      }
    } else {
      if (!tpPrice.isNullOrEmpty()) {
        tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
          tpPrice: tpPrice!,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
        );
      }
      if (!slPrice.isNullOrEmpty()) {
        slPnl = TpslPriceToPnl.calculateShortSlByPrice(
          stopLossPrice: slPrice!,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
        );
      }
    }

    final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
    final collateralOfU = NumberUtils.multiply(positionItem.im.ifNullOrEmpty("0"), collateralPrice);

    final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
      feeMode: FeeModeUtils.convert(positionItem.feeMode),
      entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
      indexPrice: indexPrice,
      collateralOfU: collateralOfU,
      positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
      feeConfig: positionItem.feeConfig!,
      orderWay: OrderWayUtils.convert(positionItem.side),
    );

    final threshold = _tradingConfigService.getThresholdByPairId(positionItem.pairId);
    final entryPrice = positionItem.holdAv.ifNullOrEmpty("0");

    final priceChange = NumberUtils.sub(indexPrice, entryPrice);
    final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
    final priceVolatility = NumberUtils.abs(priceChangeRatio);

    final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
        ? unrealizedPnl.pnlWithPBefore
        : unrealizedPnl.pnlWithPClose;
    final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
        ? unrealizedPnl.roiWithPBefore
        : unrealizedPnl.roiWithPClose;

    emit(
      PositionDetailState.loaded(
        uiNeedShowParams: UiNeedShowParams(
          isShowOrderConfirm: await _getShowOrderConfirmUseCase.call(params: null),
          indexPrice: indexPrice,
          positionItem: positionItem.copyWith(
            tpPrice: tpPrice,
            slPrice: slPrice,
          ),
          fundingFee: "--",
          pnl: positionItem.isHolding ? pnl : positionItem.realizePnl.ifNullOrEmpty("0"),
          roi: positionItem.isHolding
              ? roi
              : UnrealizedPnl.calculateROI(
                  pnl: positionItem.realizePnl.ifNullOrEmpty("0"),
                  collateralPrice: collateralPrice,
                ),
          isHolding: positionItem.isHolding,
        ),
        userEnterPositionParams: UserEnterPositionParams(
          leverage: 0,
          stopLoss: slPrice.ifNullOrEmpty("0"),
          takeProfit: tpPrice.ifNullOrEmpty("0"),
          tpslType: TpSlType.price,
          addCollateral: "",
          removeCollateral: "",
        ),
        calculatedPositionParams: CalculatedPositionParams(
          tpPnl: tpPnl,
          slPnl: slPnl,
          tpPrice: tpPrice,
          slPrice: slPrice,
          newCollateral: "",
          newLeverage: "",
        ),
        message: null,
      ),
    );
  }

  @override
  Future<void> close() async {
    _singleTickerStream?.cancel();
    _singlePositionStream?.cancel();
    return super.close();
  }

  FutureOr<void> _onUpdateTicker(UpdateTicker event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final positionItem = currentState.uiNeedShowParams.positionItem;
    if (positionItem.isClosed) return null;

    final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
    final collateralOfU = NumberUtils.multiply(positionItem.im.ifNullOrEmpty("0"), collateralPrice);

    final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
      feeMode: FeeModeUtils.convert(positionItem.feeMode),
      entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
      indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"),
      collateralOfU: collateralOfU,
      positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
      feeConfig: positionItem.feeConfig!,
      orderWay: OrderWayUtils.convert(positionItem.side),
    );

    final threshold = _tradingConfigService.getThresholdByPairId(positionItem.pairId);
    final entryPrice = positionItem.holdAv.ifNullOrEmpty("0");
    final indexPrice = event.singleTicker.p1.ifNullOrEmpty("0");

    final priceChange = NumberUtils.sub(indexPrice, entryPrice);
    final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
    final priceVolatility = NumberUtils.abs(priceChangeRatio);

    final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
        ? unrealizedPnl.pnlWithPBefore
        : unrealizedPnl.pnlWithPClose;
    final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
        ? unrealizedPnl.roiWithPBefore
        : unrealizedPnl.roiWithPClose;

    emit(
      currentState.copyWith(
        uiNeedShowParams: currentState.uiNeedShowParams.copyWith(
          indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"),
          fundingFee: _calculateFundingFee(
            positionItem,
            _getFeeRate(
              positionItem,
              event.singleTicker.ff.ifNullOrEmpty("0"),
            ),
          ),
          pnl: pnl,
          roi: roi,
        ),
      ),
    );
  }

  String _calculateFundingFee(PositionItem positionItem, String feeRate) {
    final fundingFee = NumberUtils.multiply(positionItem.holdSize.ifNullOrEmpty("0"), feeRate);
    final result = NumberUtils.compareStringNumbers(fundingFee, "0");
    switch (result) {
      case CompareResult.less:
        return "\$${NumberUtils.formatFixed(fundingFee, padWithZero: true)}";
      case CompareResult.greater:
      case CompareResult.equal:
        return "\$-${NumberUtils.formatFixed(fundingFee, padWithZero: true)}";
    }
  }

  String _getFeeRate(PositionItem positionItem, String ff) {
    final orderWay = OrderWayUtils.convert(positionItem.side);
    final feeRateNum = double.tryParse(ff) ?? 0.0;
    if (orderWay == OrderWay.openLong) {
      return feeRateNum > 0 ? ff : '0';
    } else if (orderWay == OrderWay.openShort) {
      return feeRateNum < 0 ? ff : '0';
    } else {
      return "0";
    }
  }

  FutureOr<void> _onUpdateTpSlType(UpdateTpSlType event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        userEnterPositionParams: currentState.userEnterPositionParams.copyWith(
          tpslType: event.tpSlType,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateTakeProfit(UpdateTakeProfit event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final isPriceType = TpSlTypeUtils.isPrice(currentState.userEnterPositionParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(currentState.uiNeedShowParams.positionItem.side);

    String tpPrice;
    String tpPnl;

    final takeProfit = event.takeProfit.ifNullOrEmpty("0");

    // 如果是 Price 模式，需要计算 PNL 展示到 Est. Profit
    if (takeProfit != "0") {
      if (isPriceType) {
        tpPrice = takeProfit;
        tpPnl = isLong
            ? TpslPriceToPnl.calculateLongTpByPrice(
                tpPrice: takeProfit,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPriceToPnl.calculateShortTpByPrice(
                tpPrice: takeProfit,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              );
      }
      // 如果是 PNL 模式，需要计算 Price 展示到 Trigger Price
      else {
        tpPrice = isLong
            ? TpslPnlToPrice.calculateLongTpByPnl(
                takeProfitAmount: takeProfit,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPnlToPrice.calculateShortTpByPnl(
                takeProfitAmount: takeProfit,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              );
        tpPnl = takeProfit;
      }
    } else {
      tpPrice = "0";
      tpPnl = "0";
    }

    emit(
      currentState.copyWith(
        userEnterPositionParams: currentState.userEnterPositionParams.copyWith(
          takeProfit: takeProfit,
        ),
        calculatedPositionParams: currentState.calculatedPositionParams.copyWith(
          tpPrice: tpPrice,
          tpPnl: tpPnl,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateStopLoss(UpdateStopLoss event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final isPriceType = TpSlTypeUtils.isPrice(currentState.userEnterPositionParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(currentState.uiNeedShowParams.positionItem.side);

    String slPrice;
    String slPnl;

    final stopLoss = event.stopLoss.ifNullOrEmpty("0");
    if (stopLoss != "0") {
      if (isPriceType) {
        slPrice = stopLoss;
        slPnl = isLong
            ? TpslPriceToPnl.calculateLongSlByPrice(
                stopLossPrice: stopLoss,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPriceToPnl.calculateShortSlByPrice(
                stopLossPrice: stopLoss,
                positionSize: currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
              );
      } else {
        slPrice = isLong
            ? TpslPnlToPrice.calculateLongSlByLoss(
                lossAmount: NumberUtils.abs(stopLoss),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
                bufferRate: currentState.uiNeedShowParams.positionItem.feeConfig?.bufferRate ??
                    TradeConfigConstants.minBufferRate,
                leverage: currentState.uiNeedShowParams.positionItem.leverage.ifNullOrEmpty("0"),
                margin: currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"))
            : TpslPnlToPrice.calculateShortSlByLoss(
                lossAmount: NumberUtils.abs(stopLoss),
                entryPrice: currentState.uiNeedShowParams.positionItem.holdAv.ifNullOrEmpty("0"),
                bufferRate: currentState.uiNeedShowParams.positionItem.feeConfig?.bufferRate ??
                    TradeConfigConstants.minBufferRate,
                leverage: currentState.uiNeedShowParams.positionItem.leverage.ifNullOrEmpty("0"),
                margin: currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"));
        slPnl = stopLoss;
      }
    } else {
      slPrice = "0";
      slPnl = "0";
    }

    emit(
      currentState.copyWith(
        userEnterPositionParams: currentState.userEnterPositionParams.copyWith(
          stopLoss: stopLoss,
        ),
        calculatedPositionParams: currentState.calculatedPositionParams.copyWith(
          slPrice: slPrice,
          slPnl: slPnl,
        ),
      ),
    );
  }

  FutureOr<void> _onClearTpSl(ClearTpSl event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        userEnterPositionParams: currentState.userEnterPositionParams.copyWith(
          takeProfit: "0",
          stopLoss: "0",
        ),
        calculatedPositionParams: currentState.calculatedPositionParams.copyWith(
          tpPrice: null,
          tpPnl: null,
          slPrice: null,
          slPnl: null,
        ),
      ),
    );
  }

  FutureOr<void> _onSubmitTpSl(SubmitTpSl event, Emitter<PositionDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    (await _submitUpdatePositionTpslUseCase.call(
            params: SubmitUpdatePositionTpSlRequest(
      slPrice: currentState.calculatedPositionParams.slPrice,
      tpPrice: currentState.calculatedPositionParams.tpPrice,
      size: currentState.uiNeedShowParams.positionItem.holdSize,
      positionId: currentState.uiNeedShowParams.positionItem.id,
    )))
        .fold(
      (error) {
        _emitMessage(emit, PositionDetailMessageType.failureSubmitTpSl, isError: true, extra: [error.message]);
      },
      (response) async {
        _emitMessage(emit, PositionDetailMessageType.successSubmitTpSl);

        await _accountPositionService.forceRefresh();
        final position = _accountPositionService.getPositionById(currentState.uiNeedShowParams.positionItem.id!);
        add(PositionDetailEvent.initialize(positionId: position!.id!, newPositionItem: position));
      },
    );

    _accountPositionService.forceRefresh();
  }

  FutureOr<void> _onUpdateCollateral(UpdateCollateral event, Emitter<PositionDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final collateral = event.collateral.ifNullOrEmpty("0");

    if (event.isAdd) {
      emit(
        currentState.copyWith(
          userEnterPositionParams: currentState.userEnterPositionParams.copyWith(addCollateral: collateral),
          calculatedPositionParams: currentState.calculatedPositionParams.copyWith(
            newCollateral: NumberUtils.formatFixed(
              NumberUtils.add(
                currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"),
                collateral,
              ),
            ),
            newLeverage: NumberUtils.round(
              NumberUtils.divide(
                currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                NumberUtils.add(
                  currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"),
                  collateral,
                ),
              ),
              precision: 1,
            ),
          ),
        ),
      );
    } else {
      emit(
        currentState.copyWith(
          userEnterPositionParams: currentState.userEnterPositionParams.copyWith(removeCollateral: collateral),
          calculatedPositionParams: currentState.calculatedPositionParams.copyWith(
            newCollateral: NumberUtils.formatFixed(
              NumberUtils.sub(
                currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"),
                collateral,
              ),
            ),
            newLeverage: NumberUtils.round(
              NumberUtils.divide(
                currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
                NumberUtils.sub(
                  currentState.uiNeedShowParams.positionItem.im.ifNullOrEmpty("0"),
                  collateral,
                ),
              ),
              precision: 1,
            ),
          ),
        ),
      );
    }
  }

  FutureOr<void> _onSubmitCollateral(SubmitCollateral event, Emitter<PositionDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final margin = event.isAdd
        ? NumberUtils.multiply(currentState.userEnterPositionParams.addCollateral, "1")
        : NumberUtils.multiply(currentState.userEnterPositionParams.removeCollateral, "-1");

    (await _submitUpdatePositionCollateralUseCase.call(
      params: SubmitUpdatePositionCollateralRequest(
        positionId: currentState.uiNeedShowParams.positionItem.id,
        margin: margin,
      ),
    ))
        .fold(
      (error) {
        if (event.isAdd) {
          _emitMessage(emit, PositionDetailMessageType.failureSubmitAddCollateral,
              isError: true, extra: [error.message]);
        } else {
          _emitMessage(emit, PositionDetailMessageType.failureSubmitRemoveCollateral,
              isError: true, extra: [error.message]);
        }
      },
      (response) {
        if (event.isAdd) {
          _emitMessage(emit, PositionDetailMessageType.successSubmitAddCollateral);
        } else {
          _emitMessage(emit, PositionDetailMessageType.successSubmitRemoveCollateral);
        }
      },
    );

    _accountPositionService.forceRefresh();
  }

  FutureOr<void> _onReverse(event, Emitter<PositionDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    (await _reverseOrderUseCase.call(params: currentState.uiNeedShowParams.positionItem.id!)).fold((error) {
      _emitMessage(emit, PositionDetailMessageType.failureSubmitReversePosition, isError: true, extra: [error.message]);
    }, (response) {
      _emitMessage(emit, PositionDetailMessageType.successSubmitReversePosition);
    });

    _accountPositionService.forceRefresh();
  }

  FutureOr<void> _onClosePosition(ClosePosition event, Emitter<PositionDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final closePercentage = event.percentage.ifNullOrEmpty("100");

    (await _submitMarketPriceCloseOrderUseCase.call(
      params: SubmitMarketPriceCloseOrderRequest(
        poolId: currentState.uiNeedShowParams.positionItem.poolId!,
        pairId: currentState.uiNeedShowParams.positionItem.pairId!,
        orderWay: OrderWayUtils.isLongByType(currentState.uiNeedShowParams.positionItem.side)
            ? OrderWay.closeLong.type
            : OrderWay.closeShort.type,
        marginType: currentState.uiNeedShowParams.positionItem.marginType!,
        coinCode: currentState.uiNeedShowParams.positionItem.coinCode!,
        orderType: OrderType.market.type,
        size: NumberUtils.multiply(
          currentState.uiNeedShowParams.positionItem.holdSize.ifNullOrEmpty("0"),
          NumberUtils.divide(closePercentage, "100"),
        ),
        requestId: DateTime.now().millisecondsSinceEpoch,
        positionMode: currentState.uiNeedShowParams.positionItem.positionMode!,
        positionId: currentState.uiNeedShowParams.positionItem.id!,
      ),
    ))
        .fold(
      (error) {
        _emitMessage(emit, PositionDetailMessageType.failureSubmitClosePosition, isError: true, extra: [error.message]);
      },
      (response) {
        _emitMessage(emit, PositionDetailMessageType.successSubmitClosePosition);
      },
    );

    _accountPositionService.forceRefresh();
  }

  Future<void> _emitMessage(
    Emitter<PositionDetailState> emit,
    PositionDetailMessageType messageType, {
    bool isError = false,
    List<dynamic>? extra,
  }) async {
    final currentState = state as Loaded;

    if (!emit.isDone) {
      emit(currentState.copyWith(message: Message(type: messageType, isError: isError, extra: extra)));
      if (!emit.isDone) {
        emit(currentState.copyWith(message: null));
      }
    }
  }

  Future<void> _onDisableShowOrderConfirm(DisableShowOrderConfirm event, Emitter<PositionDetailState> emit) async {
    if (state is! Loaded) return;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        uiNeedShowParams: currentState.uiNeedShowParams.copyWith(isShowOrderConfirm: false),
      ),
    );
    await _saveShowOrderConfirmUseCase.call(params: false);
  }
}
