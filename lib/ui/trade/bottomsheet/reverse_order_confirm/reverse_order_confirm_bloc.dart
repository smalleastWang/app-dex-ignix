import 'dart:async';

import 'package:iginx/calculator/unrealized_pnl.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/domain/shared/entities/single_ticker.dart';
import 'package:iginx/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/domain/user/usecase/reverse_order_use_case.dart';
import 'package:iginx/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:iginx/service/account_position_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/service/trading_config_service.dart';
import 'package:iginx/service/websocket_dispatch_service.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:iginx/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_event.dart';
import 'package:iginx/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReverseOrderConfirmBloc extends Bloc<ReverseOrderConfirmEvent, ReverseOrderConfirmState> {
  final WebsocketDispatchService _websocketDispatchService;
  final PairService _pairService;
  final AccountPositionService _accountPositionService;
  final ReverseOrderUseCase _reverseOrderUseCase;
  final SubscribeTickerNoCancelOtherTickerUseCase _subscribeTickerUseCase;
  final TradingConfigService _tradingConfigService;
  final SaveShowOrderConfirmUseCase _saveShowOrderConfirmUseCase;

  StreamSubscription<SingleTicker>? _singleTickerStream;
  StreamSubscription<PositionItem>? _singlePositionStream;

  ReverseOrderConfirmBloc(
    this._websocketDispatchService,
    this._pairService,
    this._accountPositionService,
    this._reverseOrderUseCase,
    this._subscribeTickerUseCase,
    this._tradingConfigService,
    this._saveShowOrderConfirmUseCase,
  ) : super(ReverseOrderConfirmState.initial()) {
    on<Initialize>(_onInitialize);
    on<UpdateTicker>(_onUpdateTicker);
    on<SubmitReverseOrder>(_onSubmitReverseOrder);
    on<PositionClosed>(_onPositionClosed);
    on<SaveDontShowReverseOrderConfirm>(_onSaveDontShowReverseOrderConfirm);
  }

  Future<void> _onInitialize(Initialize event, Emitter<ReverseOrderConfirmState> emit) async {
    final positionItem = _accountPositionService.getPositionById(event.positionId);
    if (positionItem == null) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final pairId = positionItem.pairId;
    if (pairId.isNullOrEmpty()) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final pairItem = _pairService.queryByPairId(pairId);
    if (pairItem == null) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    final indexPrice = pairItem.price.ifNullOrEmpty("0");

    final isSubscribeSuccess = await _subscribeTickerUseCase.call(params: positionItem.pairId!);
    if (!isSubscribeSuccess) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.failureFetchPosition, isError: true);
      return;
    }

    // receive pair price update
    _singleTickerStream?.cancel();
    _singleTickerStream = _websocketDispatchService.getSingleTickerStream().listen(
      (SingleTicker singleTicker) {
        if (singleTicker.pairId == pairId) {
          add(ReverseOrderConfirmEvent.updateTicker(singleTicker));
        }
      },
    );

    _singlePositionStream?.cancel();
    _singlePositionStream = _accountPositionService.getSinglePositionStream().listen((newPositionItem) {
      if (newPositionItem.id == event.positionId) {
        if (newPositionItem.isHolding) {
          add(ReverseOrderConfirmEvent.initialize(newPositionItem.id!, event.positionSize));
        } else if (newPositionItem.isClosed) {
          add(ReverseOrderConfirmEvent.positionClosed(newPositionItem.id!));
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
      positionSize: event.positionSize,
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

    emit(ReverseOrderConfirmState.loaded(
      position: positionItem,
      indexPrice: indexPrice,
      pnl: pnl,
      roi: roi,
      positionSize: event.positionSize,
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
    Emitter<ReverseOrderConfirmState> emit,
    ReverseOrderConfirmMessageType messageType, {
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

  FutureOr<void> _onUpdateTicker(UpdateTicker event, Emitter<ReverseOrderConfirmState> emit) {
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

    emit(currentState.copyWith(indexPrice: event.singleTicker.p1.ifNullOrEmpty("0"), pnl: pnl, roi: roi));
  }

  FutureOr<void> _onSubmitReverseOrder(SubmitReverseOrder event, Emitter<ReverseOrderConfirmState> emit) async {
    if (state is! Loaded || (state as Loaded).isExecuting) return null;
    final currentState = state as Loaded;

    emit(currentState.copyWith(isExecuting: true));

    (await _reverseOrderUseCase.call(params: event.positionId)).fold((l) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.failureSubmitReverseOrder, isError: true, extra: [l.message]);
      emit(currentState.copyWith(isExecuting: false));
    }, (r) {
      _emitMessage(emit, ReverseOrderConfirmMessageType.successSubmitReverseOrder);
      emit(currentState.copyWith(isExecuting: false));
    });
  }

  FutureOr<void> _onPositionClosed(PositionClosed event, Emitter<ReverseOrderConfirmState> emit) {
    if (state is! Loaded) return null;
    final currentState = state as Loaded;
    emit(currentState.copyWith(isClosed: true, isExecuting: false, message: null));
  }

  FutureOr<void> _onSaveDontShowReverseOrderConfirm(
      SaveDontShowReverseOrderConfirm event, Emitter<ReverseOrderConfirmState> emit) async {
    await _saveShowOrderConfirmUseCase.call(params: false);
  }
}
