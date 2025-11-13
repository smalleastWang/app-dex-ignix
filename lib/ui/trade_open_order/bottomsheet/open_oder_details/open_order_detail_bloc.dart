import 'dart:async';

import 'package:iginx/calculator/tpsl.dart';
import 'package:iginx/core/constants.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/data/user/models/submit_update_open_order_tp_sl_request.dart';
import 'package:iginx/domain/shared/entities/single_ticker.dart';
import 'package:iginx/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:iginx/domain/user/entities/open_order_item.dart';
import 'package:iginx/domain/user/usecase/cancel_order_use_case.dart';
import 'package:iginx/domain/user/usecase/submit_update_open_order_tpsl_use_case.dart';
import 'package:iginx/service/account_trade_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/service/websocket_dispatch_service.dart';
import 'package:iginx/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_event.dart';
import 'package:iginx/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OpenOrderDetailBloc extends Bloc<OpenOrderDetailEvent, OpenOrderDetailState> {
  final WebsocketDispatchService _websocketDispatchService;
  final PairService _pairService;
  final AccountTradeService _accountTradeService;
  final SubscribeTickerNoCancelOtherTickerUseCase _subscribeTickerUseCase;
  final SubmitUpdateOpenOrderTpslUseCase _submitUpdateOpenOrderTpslUseCase;
  final CancelOrderUseCase _cancelOrderUseCase;

  StreamSubscription<SingleTicker>? _singleTickerStream;
  StreamSubscription<List<OpenOrderItem>>? _tradeStream;

  OpenOrderDetailBloc(
    this._websocketDispatchService,
    this._pairService,
    this._accountTradeService,
    this._subscribeTickerUseCase,
    this._submitUpdateOpenOrderTpslUseCase,
    this._cancelOrderUseCase,
  ) : super(OpenOrderDetailState.initial()) {
    on<Initialize>(_onInitial);
    on<UpdateTicker>(_onUpdateTicker);
    on<UpdatePrice>(_onUpdatePrice);
    on<UpdateTpSlType>(_onUpdateTpSlType);
    on<UpdateTakeProfit>(_onUpdateTakeProfit);
    on<UpdateStopLoss>(_onUpdateStopLoss);
    on<Clear>(_onClear);
    on<SubmitTpSl>(_onSubmitTpSl);
    on<CloseOpenOrder>(_onCloseOpenOrder);
  }

  FutureOr<void> _onInitial(Initialize event, Emitter<OpenOrderDetailState> emit) async {
    final openOrderItem = _accountTradeService.getOpenOrderById(event.openOrderId);
    if (openOrderItem == null) {
      emit(OpenOrderDetailState.loadedFailure(error: "No found open order", openOrderId: event.openOrderId));
      return;
    }

    final pairId = openOrderItem.pairId;
    if (pairId.isNullOrEmpty()) {
      emit(OpenOrderDetailState.loadedFailure(error: "Server response pairId is null", openOrderId: event.openOrderId));
      return;
    }

    final pairItem = _pairService.queryByPairId(pairId);
    if (pairItem == null) {
      emit(
          OpenOrderDetailState.loadedFailure(error: "No found pair($pairId) in cache", openOrderId: event.openOrderId));
      return;
    }

    final indexPrice = pairItem.price.ifNullOrEmpty("0");

    final isSubscribeSuccess = await _subscribeTickerUseCase.call(params: pairId!);
    if (!isSubscribeSuccess) {
      emit(
          OpenOrderDetailState.loadedFailure(error: "Subscribe pair($pairId) failure", openOrderId: event.openOrderId));
      return;
    }

    // receive pair price update
    _singleTickerStream?.cancel();
    _singleTickerStream = _websocketDispatchService.getSingleTickerStream().listen(
      (SingleTicker singleTicker) {
        if (singleTicker.pairId == pairId) {
          add(OpenOrderDetailEvent.updateTicker(singleTicker));
        }
      },
    );

    _tradeStream?.cancel();
    _tradeStream = _accountTradeService.getTradeStream().listen((newOpenOrderItems) {
      final newOpenOrderItem = _accountTradeService.getOpenOrderById(event.openOrderId);
      if (newOpenOrderItem != null && newOpenOrderItem.id != null) {
        add(OpenOrderDetailEvent.initialize(newOpenOrderItem.id!));
      }
    });

    final tpPrice = openOrderItem.tpPrice.ifNullOrEmpty("0") == "0" ? null : openOrderItem.tpPrice;
    final slPrice = openOrderItem.slPrice.ifNullOrEmpty("0") == "0" ? null : openOrderItem.slPrice;

    String? tpPnl;
    String? slPnl;
    if (OrderWayUtils.isLongByType(openOrderItem.orderWay)) {
      if (!tpPrice.isNullOrEmpty()) {
        tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
          tpPrice: tpPrice!,
          positionSize: openOrderItem.size.ifNullOrEmpty("0"),
          entryPrice: openOrderItem.price.ifNullOrEmpty("0"),
        );
      }
      if (!slPrice.isNullOrEmpty()) {
        slPnl = TpslPriceToPnl.calculateLongSlByPrice(
          stopLossPrice: slPrice!,
          positionSize: openOrderItem.size.ifNullOrEmpty("0"),
          entryPrice: openOrderItem.price.ifNullOrEmpty("0"),
        );
      }
    } else {
      if (!tpPrice.isNullOrEmpty()) {
        tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
          tpPrice: tpPrice!,
          positionSize: openOrderItem.size.ifNullOrEmpty("0"),
          entryPrice: openOrderItem.price.ifNullOrEmpty("0"),
        );
      }
      if (!slPrice.isNullOrEmpty()) {
        slPnl = TpslPriceToPnl.calculateShortSlByPrice(
          stopLossPrice: slPrice!,
          positionSize: openOrderItem.size.ifNullOrEmpty("0"),
          entryPrice: openOrderItem.price.ifNullOrEmpty("0"),
        );
      }
    }

    final collateralForUi = NumberUtils.isZero(openOrderItem.vol) ? "--" : openOrderItem.vol ?? "--";
    final askPriceForUi = NumberUtils.isZero(openOrderItem.price)
        ? (NumberUtils.isZero(openOrderItem.stopPrice) ? "--" : openOrderItem.stopPrice ?? "--")
        : openOrderItem.price ?? "--";

    emit(
      OpenOrderDetailState.loaded(
        openOrderItem: openOrderItem.copyWith(
          tpPrice: tpPrice,
          slPrice: slPrice,
        ),
        indexPrice: indexPrice,
        collateralForUi: collateralForUi,
        askPriceForUi: askPriceForUi,
        calculatedOpenOrderParams: CalculatedOpenOrderParams(
          tpPnl: tpPnl,
          slPnl: slPnl,
          tpPrice: tpPrice,
          slPrice: slPrice,
        ),
        userEnterOpenOrderParams: UserEnterOpenOrderParams(
          price: openOrderItem.price.ifNullOrEmpty("0"),
          tpslType: TpSlType.price,
          takeProfit: tpPrice.ifNullOrEmpty("0"),
          stopLoss: slPrice.ifNullOrEmpty("0"),
        ),
        updateTpSlSuccess: null,
        closeOpenOrderSuccess: null,
        errorMessage: null,
      ),
    );
  }

  @override
  Future<void> close() async {
    _singleTickerStream?.cancel();
    _tradeStream?.cancel();
    return super.close();
  }

  FutureOr<void> _onUpdateTicker(UpdateTicker event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"),
      ),
    );
  }

  FutureOr<void> _onUpdatePrice(UpdatePrice event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        userEnterOpenOrderParams: currentState.userEnterOpenOrderParams.copyWith(
          price: event.price,
        ),
      ),
    );

    add(UpdateTakeProfit(currentState.userEnterOpenOrderParams.takeProfit));
    add(UpdateStopLoss(currentState.userEnterOpenOrderParams.stopLoss));
  }

  FutureOr<void> _onUpdateTpSlType(UpdateTpSlType event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        userEnterOpenOrderParams: currentState.userEnterOpenOrderParams.copyWith(
          tpslType: event.tpSlType,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateTakeProfit(UpdateTakeProfit event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final isPriceType = TpSlTypeUtils.isPrice(currentState.userEnterOpenOrderParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(currentState.openOrderItem.orderWay);

    String tpPrice;
    String tpPnl;

    // 如果是 Price 模式，需要计算 PNL 展示到 Est. Profit
    if (isPriceType) {
      tpPrice = event.takeProfit;
      tpPnl = isLong
          ? TpslPriceToPnl.calculateLongTpByPrice(
              tpPrice: event.takeProfit,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            )
          : TpslPriceToPnl.calculateShortTpByPrice(
              tpPrice: event.takeProfit,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            );
    }
    // 如果是 PNL 模式，需要计算 Price 展示到 Trigger Price
    else {
      tpPrice = isLong
          ? TpslPnlToPrice.calculateLongTpByPnl(
              takeProfitAmount: event.takeProfit,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            )
          : TpslPnlToPrice.calculateShortTpByPnl(
              takeProfitAmount: event.takeProfit,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            );
      tpPnl = event.takeProfit;
    }

    emit(
      currentState.copyWith(
        userEnterOpenOrderParams: currentState.userEnterOpenOrderParams.copyWith(
          takeProfit: event.takeProfit,
        ),
        calculatedOpenOrderParams: currentState.calculatedOpenOrderParams.copyWith(
          tpPrice: tpPrice,
          tpPnl: tpPnl,
        ),
      ),
    );
  }

  FutureOr<void> _onUpdateStopLoss(UpdateStopLoss event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final isPriceType = TpSlTypeUtils.isPrice(currentState.userEnterOpenOrderParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(currentState.openOrderItem.orderWay);

    String slPrice;
    String slPnl;

    if (isPriceType) {
      slPrice = event.stopLoss;
      slPnl = isLong
          ? TpslPriceToPnl.calculateLongSlByPrice(
              stopLossPrice: event.stopLoss,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            )
          : TpslPriceToPnl.calculateShortSlByPrice(
              stopLossPrice: event.stopLoss,
              positionSize: currentState.openOrderItem.size.ifNullOrEmpty("0"),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
            );
    } else {
      slPrice = isLong
          ? TpslPnlToPrice.calculateLongSlByLoss(
              lossAmount: NumberUtils.abs(event.stopLoss),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
              bufferRate: TradeConfigConstants.minBufferRate,
              leverage: currentState.openOrderItem.leverage.ifNullOrEmpty("0"),
              margin: currentState.openOrderItem.vol.ifNullOrEmpty("0"))
          : TpslPnlToPrice.calculateShortSlByLoss(
              lossAmount: NumberUtils.abs(event.stopLoss),
              entryPrice: currentState.userEnterOpenOrderParams.price.ifNullOrEmpty("0"),
              bufferRate: TradeConfigConstants.minBufferRate,
              leverage: currentState.openOrderItem.leverage.ifNullOrEmpty("0"),
              margin: currentState.openOrderItem.vol.ifNullOrEmpty("0"));
      slPnl = event.stopLoss;
    }

    emit(
      currentState.copyWith(
        userEnterOpenOrderParams: currentState.userEnterOpenOrderParams.copyWith(
          stopLoss: event.stopLoss,
        ),
        calculatedOpenOrderParams: currentState.calculatedOpenOrderParams.copyWith(
          slPrice: slPrice,
          slPnl: slPnl,
        ),
      ),
    );
  }

  FutureOr<void> _onClear(Clear event, Emitter<OpenOrderDetailState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    emit(
      currentState.copyWith(
        userEnterOpenOrderParams: currentState.userEnterOpenOrderParams.copyWith(
          takeProfit: "0",
          stopLoss: "0",
          price: "0",
        ),
        calculatedOpenOrderParams: currentState.calculatedOpenOrderParams.copyWith(
          tpPrice: null,
          tpPnl: null,
          slPrice: null,
          slPnl: null,
        ),
      ),
    );
  }

  FutureOr<void> _onSubmitTpSl(SubmitTpSl event, Emitter<OpenOrderDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    (await _submitUpdateOpenOrderTpslUseCase.call(
      params: SubmitUpdateOpenOrderTpSlRequest(
        orderId: currentState.openOrderItem.id,
        slPrice: currentState.calculatedOpenOrderParams.slPrice,
        tpPrice: currentState.calculatedOpenOrderParams.tpPrice,
        price: currentState.userEnterOpenOrderParams.price,
      ),
    ))
        .fold(
      (error) {
        emit(currentState.copyWith(updateTpSlSuccess: null, errorMessage: error.message));
      },
      (response) {
        emit(currentState.copyWith(updateTpSlSuccess: true, errorMessage: null));
      },
    );

    emit(currentState.copyWith(updateTpSlSuccess: null, errorMessage: null));

    _accountTradeService.forceRefresh();
  }

  FutureOr<void> _onCloseOpenOrder(CloseOpenOrder event, Emitter<OpenOrderDetailState> emit) async {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    (await _cancelOrderUseCase.call(
      params: CancelOrderUseCaseParams(
        pairId: currentState.openOrderItem.pairId!,
        orderId: currentState.openOrderItem.id!,
        poolId: currentState.openOrderItem.poolId!,
      ),
    ))
        .fold(
      (error) {
        emit(currentState.copyWith(closeOpenOrderSuccess: null, errorMessage: error.message));
      },
      (response) {
        emit(currentState.copyWith(closeOpenOrderSuccess: true, errorMessage: null));
      },
    );

    emit(currentState.copyWith(closeOpenOrderSuccess: null, errorMessage: null));

    _accountTradeService.forceRefresh();
  }
}
