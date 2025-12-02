import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_book_state.freezed.dart';

enum CurrencyType {
  eth(1, 'ETH'),
  usdt(2, 'USDT');

  final int value;
  final String label;

  const CurrencyType(this.value, this.label);
}

enum AccuracyType {
  digit2(1, '0.01'),
  digit1(2, '0.1'),
  digit5(3, '0.5'),
  digit(4, '1');

  final int value;
  final String label;

  const AccuracyType(this.value, this.label);
}


@freezed
abstract class OrderBookState with _$OrderBookState {
  const factory OrderBookState({
    @Default(AccuracyType.digit2) AccuracyType accuracyType,
    @Default(CurrencyType.eth) CurrencyType buyCurrency,
    @Default(CurrencyType.eth) CurrencyType sellCurrency,
    @Default('') String pairId,
    @Default([]) List<List<String>> buy,
    @Default([]) List<List<String>> sell,
  }) = _OrderBookState;
}