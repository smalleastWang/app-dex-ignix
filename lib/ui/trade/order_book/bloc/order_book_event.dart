import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_state.dart';

part 'order_book_event.freezed.dart';

@freezed
abstract class OrderBookEvent with _$OrderBookEvent {
  const factory OrderBookEvent.initial({String? pairId}) = Initial;
  const factory OrderBookEvent.setBuyCurrency(CurrencyType currency) = SetBuyCurrency;
  const factory OrderBookEvent.setSellCurrency(CurrencyType currency) = SetSellCurrency;
  const factory OrderBookEvent.setAccuracyType(AccuracyType accuracyType) = SetAccuracyType;
  const factory OrderBookEvent.updateData(TradeOrderBookResp orderBook) = UpdateData;
}