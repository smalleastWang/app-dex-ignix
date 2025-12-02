import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_order_book_resp.freezed.dart';
part 'trade_order_book_resp.g.dart';

@freezed
abstract class TradeOrderBookResp with _$TradeOrderBookResp {
  const factory TradeOrderBookResp({
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'buy') List<List<String>>? buy,
    @JsonKey(name: 'sell') List<List<String>>? sell,
  }) = _TradeOrderBookResp;

  factory TradeOrderBookResp.fromJson(Map<String, Object?> json) => _$TradeOrderBookRespFromJson(json);
}
