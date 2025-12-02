
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.exec.g.dart';
import 'package:ignix/domain/shared/entities/subscribe_params.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';
import 'package:ignix/service/websocket_dispatch_service_v1.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_event.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_state.dart';

class OrderBookBloc extends Bloc<OrderBookEvent, OrderBookState> {

  final WebsocketManagerV1 websocketManagerV1;
  final WebsocketDispatchServiceV1 websocketDispatchServiceV1;
  final TransferApiService transferApiService;


  OrderBookBloc(
    this.websocketManagerV1,
    this.websocketDispatchServiceV1,
    this.transferApiService,
  ) : super(OrderBookState()) {
    on<Initial>(_onInitial);
    on<SetBuyCurrency>(_onSetBuyCurrency);
    on<SetSellCurrency>(_onSetSellCurrency);
    on<SetAccuracyType>(_onSetAccuracyType);
    on<UpdateData>(_onUpdateData);
    
  }

  Future<void> _onInitial(Initial event, Emitter<OrderBookState> emit) async {
    if (event.pairId == null) return;
    final resp = await transferApiService.getTradeOrderBookE(pairId: event.pairId!);
    resp.fold(
      (failure) {},
      (result) {
        return emit(state.copyWith(
          pairId: result.pairId ?? "",
          buy: result.buy ?? [],
          sell: result.sell ?? [],
        ));
      }
    );

    websocketManagerV1.subscribe(SubscribeParams(
      arg: OrdersBookTopic.instance.value,
      pairId: event.pairId,
    ));

    websocketDispatchServiceV1.getTradeOrderBookStream().listen((TradeOrderBookResp orderBook) {
      add(OrderBookEvent.updateData(orderBook));
    });
  }
  _onSetBuyCurrency(SetBuyCurrency event, Emitter<OrderBookState> emit) {
    emit(state.copyWith(buyCurrency: event.currency));
  }
  _onSetSellCurrency(SetSellCurrency event, Emitter<OrderBookState> emit) {
    emit(state.copyWith(sellCurrency: event.currency));
  }

  _onSetAccuracyType(SetAccuracyType event, Emitter<OrderBookState> emit) {
    emit(state.copyWith(accuracyType: event.accuracyType));
  }
  _onUpdateData(UpdateData event, Emitter<OrderBookState> emit) {
    emit(state.copyWith(
      pairId: event.orderBook.pairId ?? "",
      buy: event.orderBook.buy ?? [],
      sell: event.orderBook.sell ?? [],
    ));
  }
}
