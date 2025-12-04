
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.exec.g.dart';
import 'package:ignix/domain/shared/entities/subscribe_params.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/websocket_dispatch_service_v1.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_event.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_state.dart';

class OrderBookBloc extends Bloc<OrderBookEvent, OrderBookState> {

  final WebsocketManagerV1 websocketManagerV1;
  final WebsocketDispatchServiceV1 websocketDispatchServiceV1;
  final TransferApiService transferApiService;
  final DecimalConfigService _decimalConfigService = getIt<DecimalConfigService>();


  OrderBookBloc(
    this.websocketManagerV1,
    this.websocketDispatchServiceV1,
    this.transferApiService,
  ) : super(OrderBookState()) {
    on<Initial>(_onInitial);
    on<SetBuyCurrency>(_onSetBuyCurrency);
    on<SetSellCurrency>(_onSetSellCurrency);
    on<SetPrecision>(_onSetPrecision);
    on<UpdateData>(_onUpdateData);
    
  }

  Future<void> _onInitial(Initial event, Emitter<OrderBookState> emit) async {
    if (event.pairInfo == null || event.pairInfo!.pairId == null  || event.pairInfo!.pairId == state.pairId) return;
    
    // 取消之前的订阅
    websocketManagerV1.unsubscribe(SubscribeParams(
      arg: OrdersBookTopic.instance.value,
      pairId: state.pairId,
    ));
    
    // 订阅订单簿数据
    websocketManagerV1.subscribe(SubscribeParams(
      arg: OrdersBookTopic.instance.value,
      pairId: event.pairInfo!.pairId!,
    ));
    
    // 获取当前币种的精度
    final config = _decimalConfigService.queryByPairId(event.pairInfo!.pairId);
    int priceDecimal = config.priceDecimal;
    // 生成精度下拉
    final List<Precision> precisionList = () {
      // if (priceDecimal <= 0) {
      //   return const [Precision('1', 0)];
      // } else {
        final List<Precision> list = [];
        for (int k = priceDecimal; k >= 1; k--) {
          final label = '0.${List.filled(k - 1, '0').join()}1';
          list.add(Precision(label, k));
        }
        list.addAll(const [
          // Precision('0.5', 1),
          Precision('1', 0),
        ]);
        return list;
      // }
    }();

    emit(state.copyWith(
      precisionList: precisionList,
      precision: precisionList.first,
    ));



    // 获取订单簿数据
    final resp = await transferApiService.getTradeOrderBookE(pairId: event.pairInfo!.pairId!);
    resp.fold(
      (failure) {},
      (result) {
        return emit(state.copyWith(
          pairId: result.pairId ?? "",
          buy: result.buy ?? [],
          sell: result.sell ?? [],
          buyCurrency: event.pairInfo!.baseToken ?? '',
          sellCurrency: event.pairInfo!.baseToken ?? '',
          defBuyCurrency: event.pairInfo!.baseToken ?? '',
          defSellCurrency: event.pairInfo!.baseToken ?? '',
          // precisionList: precisionList,
          // precision: precisionList.first,
        ));
      }
    );
    
    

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
  _onSetPrecision(SetPrecision event, Emitter<OrderBookState> emit) {
    emit(state.copyWith(precision: event.precision));
  }
  _onUpdateData(UpdateData event, Emitter<OrderBookState> emit) {
    if (event.orderBook.pairId != state.pairId) return;
    emit(state.copyWith(
      // pairId: event.orderBook.pairId ?? "",
      buy: event.orderBook.buy ?? [],
      sell: event.orderBook.sell ?? [],
    ));
  }
}
