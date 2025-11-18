import 'dart:async';

import 'package:ignix/calculator/unrealized_pnl.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_mode_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/data/user/models/submit_order_request.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:ignix/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_limit_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_market_price_close_order_use_case.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/service/trading_config_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_event.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CloseOrderConfirmBloc extends Bloc<CloseOrderConfirmEvent, CloseOrderConfirmState> {
  final WebsocketDispatchService _websocketDispatchService;
  final PairService _pairService;
  final AccountPositionService _accountPositionService;
  final SubmitMarketPriceCloseOrderUseCase _submitMarketPriceCloseOrderUseCase;
  final SubmitLimitPriceCloseOrderUseCase _submitLimitPriceCloseOrderUseCase;
  final SubscribeTickerNoCancelOtherTickerUseCase _subscribeTickerUseCase;
  final TradingConfigService _tradingConfigService;
  final SaveShowOrderConfirmUseCase _saveShowOrderConfirmUseCase;

  StreamSubscription<SingleTicker>? _singleTickerStream;
  StreamSubscription<PositionItem>? _singlePositionStream;

  CloseOrderConfirmBloc(
    this._websocketDispatchService,
    this._pairService,
    this._accountPositionService,
    this._submitMarketPriceCloseOrderUseCase,
    this._submitLimitPriceCloseOrderUseCase,
    this._subscribeTickerUseCase,
    this._tradingConfigService,
    this._saveShowOrderConfirmUseCase,
  ) : super(CloseOrderConfirmState.initial()) {
    on<Initialize>(_onInitialize);
    on<UpdateTicker>(_onUpdateTicker);
    on<SubmitCloseOrder>(_onSubmitCloseOrder);
    on<PositionClosed>(_onPositionClosed);
    on<SaveDontShowCloseOrderConfirm>(_onSaveDontShowCloseOrderConfirm);
  }

  Future<void> _onInitialize(Initialize event, Emitter<CloseOrderConfirmState> emit) async {
    final positionItem = _accountPositionService.getPositionById(event.positionId);
    if (positionItem == null) {
      _emitMessage(emit, CloseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final pairId = positionItem.pairId;
    if (pairId.isNullOrEmpty()) {
      _emitMessage(emit, CloseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final pairItem = _pairService.queryByPairId(pairId);
    if (pairItem == null) {
      _emitMessage(emit, CloseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final indexPrice = pairItem.price.ifNullOrEmpty("0");

    final isSubscribeSuccess = await _subscribeTickerUseCase.call(params: positionItem.pairId!);
    if (!isSubscribeSuccess) {
      _emitMessage(emit, CloseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    // receive pair price update
    _singleTickerStream?.cancel();
    _singleTickerStream = _websocketDispatchService.getSingleTickerStream().listen(
      (SingleTicker singleTicker) {
        if (singleTicker.pairId == pairId) {
          add(CloseOrderConfirmEvent.updateTicker(singleTicker));
        }
      },
    );

    _singlePositionStream?.cancel();
    _singlePositionStream = _accountPositionService.getSinglePositionStream().listen((newPositionItem) {
      if (newPositionItem.id == event.positionId) {
        if (newPositionItem.isHolding) {
          add(CloseOrderConfirmEvent.initialize(newPositionItem.id!, event.targetPositionSize, event.limitPrice));
        } else if (newPositionItem.isClosed) {
          add(CloseOrderConfirmEvent.positionClosed(newPositionItem.id!));
        }
      }
    });

    final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
    final collateralOfU = NumberUtils.multiply(
        NumberUtils.sub(
          positionItem.im.ifNullOrEmpty("0"),
          positionItem.accFundingFee.ifNullOrEmpty("0"),
        ),
        collateralPrice);

    final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
      feeMode: FeeModeUtils.convert(positionItem.feeMode),
      entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
      indexPrice: indexPrice,
      collateralOfU: collateralOfU,
      positionSize: event.targetPositionSize,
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

    emit(CloseOrderConfirmState.loaded(
      position: positionItem,
      indexPrice: indexPrice,
      pnl: pnl,
      roi: roi,
      targetPositionSize: event.targetPositionSize,
      limitPrice: event.limitPrice,
      isHolding: positionItem.isHolding,
    ));
  }

  @override
  Future<void> close() async {
    _singleTickerStream?.cancel();
    _singlePositionStream?.cancel();
    return super.close();
  }

  Future<void> _emitMessage(
    Emitter<CloseOrderConfirmState> emit,
    CloseOrderConfirmMessageType messageType, {
    bool isError = false,
    List<dynamic>? extra,
  }) async {
    if (state is! Loaded) return;
    final currentState = state as Loaded;

    if (!emit.isDone) {
      emit(currentState.copyWith(message: Message(type: messageType, isError: isError, extra: extra)));
      if (!emit.isDone) {
        emit(currentState.copyWith(message: null));
      }
    }
  }

  FutureOr<void> _onUpdateTicker(UpdateTicker event, Emitter<CloseOrderConfirmState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;

    final positionItem = currentState.position;

    final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
    final collateralOfU = NumberUtils.multiply(
        NumberUtils.sub(
          positionItem.im.ifNullOrEmpty("0"),
          positionItem.accFundingFee.ifNullOrEmpty("0"),
        ),
        collateralPrice);

    final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
      feeMode: FeeModeUtils.convert(positionItem.feeMode),
      entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
      indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"),
      collateralOfU: collateralOfU,
      positionSize: currentState.targetPositionSize,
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
        indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"),
        pnl: pnl,
        roi: roi,
      ),
    );
  }

  FutureOr<void> _onSubmitCloseOrder(SubmitCloseOrder event, Emitter<CloseOrderConfirmState> emit) async {
    if (state is! Loaded || (state as Loaded).isExecuting) return null;
    final currentState = state as Loaded;

    final positionItem = currentState.position;
    final targetPositionSize = currentState.targetPositionSize;

    emit(currentState.copyWith(isExecuting: true));

    final isLimitPriceMode = OrderTypeUtils.isLimit(event.orderType);

    if (isLimitPriceMode) {
      (await _submitLimitPriceCloseOrderUseCase.call(
        params: SubmitLimitPriceCloseOrderRequest(
          poolId: positionItem.poolId!,
          pairId: positionItem.pairId!,
          orderWay: event.orderWay?.type ??
              (OrderWayUtils.isLongByType(positionItem.side) ? OrderWay.closeLong.type : OrderWay.closeShort.type),
          marginType: positionItem.marginType!,
          coinCode: positionItem.coinCode!,
          orderType: OrderType.limit.type,
          requestId: DateTime.now().millisecondsSinceEpoch,
          positionMode: positionItem.positionMode!,
          orderMode: OrderMode.normal.value,
          price: NumberUtils.clearNumberComma(currentState.limitPrice ?? ""),
          size: targetPositionSize,
        ),
      ))
          .fold((l) {
        _emitMessage(emit, CloseOrderConfirmMessageType.failureSubmitCloseOrder, isError: true, extra: [l.message]);
        emit(currentState.copyWith(isExecuting: false));
      }, (r) {
        _emitMessage(emit, CloseOrderConfirmMessageType.successSubmitCloseOrder);
        emit(currentState.copyWith(isExecuting: false));
      });
    } else {
      (await _submitMarketPriceCloseOrderUseCase.call(
        params: SubmitMarketPriceCloseOrderRequest(
          poolId: positionItem.poolId!,
          pairId: positionItem.pairId!,
          orderWay: event.orderWay?.type ??
              (OrderWayUtils.isLongByType(positionItem.side) ? OrderWay.closeLong.type : OrderWay.closeShort.type),
          marginType: positionItem.marginType!,
          coinCode: positionItem.coinCode!,
          orderType: OrderType.market.type,
          size: targetPositionSize,
          requestId: DateTime.now().millisecondsSinceEpoch,
          positionMode: positionItem.positionMode!,
          positionId: positionItem.id!,
        ),
      ))
          .fold((l) {
        _emitMessage(emit, CloseOrderConfirmMessageType.failureSubmitCloseOrder, isError: true, extra: [l.message]);
        emit(currentState.copyWith(isExecuting: false));
      }, (r) {
        _emitMessage(emit, CloseOrderConfirmMessageType.successSubmitCloseOrder);
        emit(currentState.copyWith(isExecuting: false));
      });
    }
  }

  FutureOr<void> _onPositionClosed(PositionClosed event, Emitter<CloseOrderConfirmState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;
    emit(currentState.copyWith(isClosed: true, isExecuting: false, message: null));
  }

  FutureOr<void> _onSaveDontShowCloseOrderConfirm(
      SaveDontShowCloseOrderConfirm event, Emitter<CloseOrderConfirmState> emit) async {
    await _saveShowOrderConfirmUseCase.call(params: false);
  }
}
