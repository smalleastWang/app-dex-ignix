import 'dart:async';

import 'package:iginx/calculator/tpsl.dart';
import 'package:iginx/core/constants.dart';
import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/data/user/models/submit_update_open_order_tp_sl_request.dart';
import 'package:iginx/domain/user/usecase/cancel_order_use_case.dart';
import 'package:iginx/domain/user/usecase/submit_update_open_order_tpsl_use_case.dart';
import 'package:iginx/service/account_trade_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_event.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_state.dart';
import 'package:async/async.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OpenOrderBloc extends Bloc<OpenOrderEvent, OpenOrderState> {
  final PairService _pairService;
  final AccountTradeService _accountTradeService;
  final SubmitUpdateOpenOrderTpslUseCase _submitUpdateOpenOrderTpslUseCase;
  final CancelOrderUseCase _cancelOrderUseCase;

  StreamSubscription<OpenOrderEvent>? _streamGroup;

  OpenOrderBloc(
    this._pairService,
    this._accountTradeService,
    this._submitUpdateOpenOrderTpslUseCase,
    this._cancelOrderUseCase,
  ) : super(OpenOrderState()) {
    on<Initial>(_onInitial, transformer: sequential());
    on<Cancel>(_onCancel, transformer: sequential());
    on<UpdatePrice>(_onUpdatePrice, transformer: sequential());
    on<UpdateTpSlType>(_onUpdateTpSlType, transformer: sequential());
    on<UpdateTakeProfit>(_onUpdateTakeProfit, transformer: sequential());
    on<UpdateStopLoss>(_onUpdateStopLoss, transformer: sequential());
    on<SubmitAdjustPrice>(_onSubmitAdjustPrice, transformer: sequential());
    on<Clear>(_onClear, transformer: sequential());
    on<SubmitTpSl>(_onSubmitTpSl, transformer: sequential());
    on<UpdateOpenOrders>(_onUpdateOpenOrders, transformer: sequential());
    on<UpdatePairPrice>(_onUpdatePairPrice, transformer: sequential());
    on<ResetTpsl>(_onResetTpsl, transformer: sequential());
  }

  Future<void> _onInitial(Initial event, Emitter<OpenOrderState> emit) async {
    _streamGroup?.cancel();

    _streamGroup?.cancel();
    _streamGroup = StreamGroup.merge([
      _accountTradeService.getTradeStream().map((e) => OpenOrderEvent.updateOpenOrders(e)),
      _pairService.pairStream.stream.map((e) => OpenOrderEvent.updatePairPrice(e)),
    ]).listen(add);

    await _accountTradeService.forceRefresh();
  }

  FutureOr<void> _onUpdateOpenOrders(UpdateOpenOrders event, Emitter<OpenOrderState> emit) {
    emit(state.copyWith(
        items: event.items.map((item) {
      final tpPrice = item.tpPrice;
      final slPrice = item.slPrice;

      String? tpPnl;
      String? slPnl;
      if (OrderWayUtils.isLongByType(item.orderWay)) {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
            tpPrice: tpPrice!,
            positionSize: item.size.ifNullOrEmpty("0"),
            entryPrice: item.price.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateLongSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: item.size.ifNullOrEmpty("0"),
            entryPrice: item.price.ifNullOrEmpty("0"),
          );
        }
      } else {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
            tpPrice: tpPrice!,
            positionSize: item.size.ifNullOrEmpty("0"),
            entryPrice: item.price.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateShortSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: item.size.ifNullOrEmpty("0"),
            entryPrice: item.price.ifNullOrEmpty("0"),
          );
        }
      }

      final collateralForUi = NumberUtils.isZero(item.vol) ? "--" : item.vol ?? "--";
      final askPriceForUi = NumberUtils.isZero(item.price)
          ? (NumberUtils.isZero(item.stopPrice) ? "--" : item.stopPrice ?? "--")
          : item.price ?? "--";

      return OpenOrderItemWrap(
        indexPrice: "--",
        openOrderItem: item,
        collateralForUi: collateralForUi,
        askPriceForUi: askPriceForUi,
        calculatedOpenOrderParams: CalculatedOpenOrderParams(
          tpPnl: tpPnl,
          slPnl: slPnl,
          tpPrice: tpPrice,
          slPrice: slPrice,
        ),
        userEnterOpenOrderParams: UserEnterOpenOrderParams(
          price: item.price.ifNullOrEmpty("0"),
          tpslType: TpSlType.price,
          takeProfit: tpPrice.ifNullOrEmpty(""),
          stopLoss: slPrice.ifNullOrEmpty(""),
        ),
        closeOpenOrderSuccess: null,
        updateTpSlSuccess: null,
        updateAdjustPriceSuccess: null,
      );
    }).toList()));
  }

  FutureOr<void> _onUpdatePairPrice(UpdatePairPrice event, Emitter<OpenOrderState> emit) {
    emit(state.copyWith(
        items: state.items.map((item) {
      final pair = event.pairs.singleWhereOrNull((pair) => pair.pairId == item.openOrderItem.pairId);
      final indexPrice = pair?.price.ifNullOrEmpty("0") ?? "0";

      return item.copyWith(indexPrice: indexPrice);
    }).toList()));
  }

  @override
  Future<void> close() {
    _streamGroup?.cancel();
    return super.close();
  }

  FutureOr<void> _onCancel(Cancel event, Emitter<OpenOrderState> emit) async {
    if (state.isExecuting) return;

    emit(state.copyWith(isExecuting: true));

    (await _cancelOrderUseCase.call(
            params: CancelOrderUseCaseParams(
      pairId: event.pairId,
      orderId: event.orderId,
      poolId: event.poolId,
    )))
        .fold(
      (failure) {
        _emitMessage(emit, OpenOrderMessageType.failureCancelOrder, extra: [failure.message]);
        emit(state.copyWith(isExecuting: false));
      },
      (result) {
        add(OpenOrderEvent.initial());
        _emitMessage(emit, OpenOrderMessageType.successCancelOrder, isError: false);
        emit(state.copyWith(
          isExecuting: false,
          items: state.items.where((item) => item.openOrderItem.id != event.orderId).toList(),
        ));
      },
    );
  }

  FutureOr<void> _onUpdatePrice(UpdatePrice event, Emitter<OpenOrderState> emit) {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

    emit(state.copyWith(
      items: state.items.map((item) {
        if (item.openOrderItem.id == event.openOrderId) {
          return item.copyWith(
            userEnterOpenOrderParams: item.userEnterOpenOrderParams.copyWith(
              price: event.price,
            ),
          );
        }
        return item;
      }).toList(),
    ));

    add(OpenOrderEvent.updateTakeProfit(event.openOrderId, currentState.userEnterOpenOrderParams.takeProfit));
    add(OpenOrderEvent.updateStopLoss(event.openOrderId, currentState.userEnterOpenOrderParams.stopLoss));
  }

  FutureOr<void> _onUpdateTpSlType(UpdateTpSlType event, Emitter<OpenOrderState> emit) {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

    emit(
      state.copyWith(
        items: state.items.map((item) {
          if (item.openOrderItem.id == event.openOrderId) {
            return item.copyWith(
              userEnterOpenOrderParams: item.userEnterOpenOrderParams.copyWith(
                tpslType: event.tpSlType,
              ),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateTakeProfit(UpdateTakeProfit event, Emitter<OpenOrderState> emit) {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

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
      state.copyWith(
        items: state.items.map((item) {
          if (item.openOrderItem.id == event.openOrderId) {
            return item.copyWith(
              userEnterOpenOrderParams: item.userEnterOpenOrderParams.copyWith(
                takeProfit: event.takeProfit,
              ),
              calculatedOpenOrderParams: item.calculatedOpenOrderParams.copyWith(
                tpPrice: tpPrice,
                tpPnl: tpPnl,
              ),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateStopLoss(UpdateStopLoss event, Emitter<OpenOrderState> emit) {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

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
      state.copyWith(
        items: state.items.map((item) {
          if (item.openOrderItem.id == event.openOrderId) {
            return item.copyWith(
              userEnterOpenOrderParams: item.userEnterOpenOrderParams.copyWith(
                stopLoss: event.stopLoss,
              ),
              calculatedOpenOrderParams: item.calculatedOpenOrderParams.copyWith(
                slPrice: slPrice,
                slPnl: slPnl,
              ),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onClear(Clear event, Emitter<OpenOrderState> emit) {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

    emit(state.copyWith(
      items: state.items.map((item) {
        if (item.openOrderItem.id == event.openOrderId) {
          return item.copyWith(
            userEnterOpenOrderParams: item.userEnterOpenOrderParams.copyWith(
              takeProfit: "",
              stopLoss: "",
            ),
            calculatedOpenOrderParams: item.calculatedOpenOrderParams.copyWith(
              tpPrice: null,
              tpPnl: null,
              slPrice: null,
              slPnl: null,
            ),
          );
        }
        return item;
      }).toList(),
    ));
  }

  FutureOr<void> _onSubmitTpSl(SubmitTpSl event, Emitter<OpenOrderState> emit) async {
    final openOrderWrapItem = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (openOrderWrapItem == null) return null;

    final askPrice = openOrderWrapItem.openOrderItem.price.ifNullOrEmpty("0");

    (await _submitUpdateOpenOrderTpslUseCase.call(
      params: SubmitUpdateOpenOrderTpSlRequest(
        orderId: openOrderWrapItem.openOrderItem.id!,
        slPrice: openOrderWrapItem.calculatedOpenOrderParams.slPrice?.ifNullOrZeroToNull(),
        tpPrice: openOrderWrapItem.calculatedOpenOrderParams.tpPrice?.ifNullOrZeroToNull(),
        price: askPrice,
      ),
    ))
        .fold(
      (error) {
        emit(
          state.copyWith(
            items: state.items.map((item) {
              if (item.openOrderItem.id == event.openOrderId) {
                return item.copyWith(updateTpSlSuccess: null);
              }
              return item;
            }).toList(),
            message: Message(
              type: OpenOrderMessageType.failureUpdateTpSl,
              isError: true,
              extra: [error.message],
            ),
          ),
        );
      },
      (response) {
        emit(
          state.copyWith(
            items: state.items.map((item) {
              if (item.openOrderItem.id == event.openOrderId) {
                return item.copyWith(updateTpSlSuccess: true);
              }
              return item;
            }).toList(),
            message: Message(type: OpenOrderMessageType.successUpdateTpSl, isError: false),
          ),
        );

        _accountTradeService.forceRefresh();
      },
    );

    emit(state.copyWith(
        message: null,
        items: state.items.map((item) {
          if (item.openOrderItem.id == event.openOrderId) {
            return item.copyWith(updateTpSlSuccess: null);
          }
          return item;
        }).toList()));
  }

  FutureOr<void> _onSubmitAdjustPrice(SubmitAdjustPrice event, Emitter<OpenOrderState> emit) async {
    final currentState = state.items.firstWhereOrNull((item) => item.openOrderItem.id == event.openOrderId);
    if (currentState == null) return null;

    (await _submitUpdateOpenOrderTpslUseCase.call(
      params: SubmitUpdateOpenOrderTpSlRequest(
        orderId: currentState.openOrderItem.id!,
        slPrice: currentState.openOrderItem.slPrice,
        tpPrice: currentState.openOrderItem.tpPrice,
        price: currentState.userEnterOpenOrderParams.price,
      ),
    ))
        .fold(
      (error) {
        emit(
          state.copyWith(
            items: state.items.map((item) {
              if (item.openOrderItem.id == event.openOrderId) {
                return item.copyWith(updateTpSlSuccess: null);
              }
              return item;
            }).toList(),
            message: Message(
              type: OpenOrderMessageType.failureUpdateAdjustPrice,
              isError: true,
              extra: [error.message],
            ),
          ),
        );
      },
      (response) {
        emit(
          state.copyWith(
            items: state.items.map((item) {
              if (item.openOrderItem.id == event.openOrderId) {
                return item.copyWith(updateAdjustPriceSuccess: true);
              }
              return item;
            }).toList(),
            message: Message(
              type: OpenOrderMessageType.successUpdateAdjustPrice,
              isError: false,
            ),
          ),
        );

        _accountTradeService.forceRefresh();
      },
    );

    emit(state.copyWith(
        message: null,
        items: state.items.map((item) {
          if (item.openOrderItem.id == event.openOrderId) {
            return item.copyWith(updateAdjustPriceSuccess: null);
          }
          return item;
        }).toList()));
  }

  Future<void> _emitMessage(
    Emitter<OpenOrderState> emit,
    OpenOrderMessageType messageType, {
    bool isError = true,
    List<dynamic>? extra,
  }) async {
    emit(state.copyWith(message: Message(type: messageType, isError: isError, extra: extra)));
    emit(state.copyWith(message: null));
  }

  Future<void> _onResetTpsl(ResetTpsl event, Emitter<OpenOrderState> emit) async {
    emit(state.copyWith(
        items: state.items.map((item) {
      if (item.openOrderItem.id != event.openOrderId) {
        return item;
      }

      final tpPrice = item.openOrderItem.tpPrice;
      final slPrice = item.openOrderItem.slPrice;

      String? tpPnl;
      String? slPnl;
      if (OrderWayUtils.isLongByType(item.openOrderItem.orderWay)) {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
            tpPrice: tpPrice!,
            positionSize: item.openOrderItem.size.ifNullOrEmpty("0"),
            entryPrice: item.openOrderItem.price.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateLongSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: item.openOrderItem.size.ifNullOrEmpty("0"),
            entryPrice: item.openOrderItem.price.ifNullOrEmpty("0"),
          );
        }
      } else {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
            tpPrice: tpPrice!,
            positionSize: item.openOrderItem.size.ifNullOrEmpty("0"),
            entryPrice: item.openOrderItem.price.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateShortSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: item.openOrderItem.size.ifNullOrEmpty("0"),
            entryPrice: item.openOrderItem.price.ifNullOrEmpty("0"),
          );
        }
      }

      final collateralForUi = NumberUtils.isZero(item.openOrderItem.vol) ? "--" : item.openOrderItem.vol ?? "--";
      final askPriceForUi = NumberUtils.isZero(item.openOrderItem.price)
          ? (NumberUtils.isZero(item.openOrderItem.stopPrice) ? "--" : item.openOrderItem.stopPrice ?? "--")
          : item.openOrderItem.price ?? "--";

      return OpenOrderItemWrap(
        indexPrice: "--",
        openOrderItem: item.openOrderItem,
        collateralForUi: collateralForUi,
        askPriceForUi: askPriceForUi,
        calculatedOpenOrderParams: CalculatedOpenOrderParams(
          tpPnl: tpPnl,
          slPnl: slPnl,
          tpPrice: tpPrice,
          slPrice: slPrice,
        ),
        userEnterOpenOrderParams: UserEnterOpenOrderParams(
          price: item.openOrderItem.price.ifNullOrEmpty("0"),
          tpslType: TpSlType.price,
          takeProfit: tpPrice.ifNullOrEmpty(""),
          stopLoss: slPrice.ifNullOrEmpty(""),
        ),
        closeOpenOrderSuccess: null,
        updateTpSlSuccess: null,
        updateAdjustPriceSuccess: null,
      );
    }).toList()));
  }
}
