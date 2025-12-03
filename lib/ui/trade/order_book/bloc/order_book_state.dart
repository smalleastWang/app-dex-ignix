import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_book_state.freezed.dart';

class Precision {
  final String label;
  final int decimal;

  const Precision(this.label, this.decimal);
}


@freezed
abstract class OrderBookState with _$OrderBookState {
  const factory OrderBookState({
    @Default('') String defBuyCurrency,
    @Default('') String buyCurrency,
    @Default('') String defSellCurrency,
    @Default('') String sellCurrency,
    @Default('') String pairId,
    @Default([]) List<Precision> precisionList,
    @Default(Precision('0.01', 2)) Precision precision,
    @Default([]) List<List<String>> buy,
    @Default([]) List<List<String>> sell,
  }) = _OrderBookState;
}