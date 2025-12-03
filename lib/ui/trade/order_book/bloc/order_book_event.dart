import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_state.dart';

part 'order_book_event.freezed.dart';

@freezed
abstract class OrderBookEvent with _$OrderBookEvent {
  const factory OrderBookEvent.initial(TradePairInfo? pairInfo) = Initial;
  const factory OrderBookEvent.setBuyCurrency(String currency) = SetBuyCurrency;
  const factory OrderBookEvent.setSellCurrency(String currency) = SetSellCurrency;
  const factory OrderBookEvent.setPrecision(Precision precision) = SetPrecision;
  const factory OrderBookEvent.updateData(TradeOrderBookResp orderBook) = UpdateData;
}