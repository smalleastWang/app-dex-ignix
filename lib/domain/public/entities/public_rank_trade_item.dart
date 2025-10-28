import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_rank_trade_item.freezed.dart';

part 'public_rank_trade_item.g.dart';

@freezed
abstract class PublicRankTradeItem with _$PublicRankTradeItem {
  const factory PublicRankTradeItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'order_way') int? orderWay, // 2、涨 4 跌
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'done_amount') String? doneAmount,
    @JsonKey(name: 'done_size') String? doneSize,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'done_vol') String? doneVol,
    @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'done_price') String? donePrice,
    @JsonKey(name: 'done_pnl') String? donePnl,
    @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
    @JsonKey(name: 'roe') String? roe, // roi
  }) = _PublicRankTradeItem;

  factory PublicRankTradeItem.fromJson(Map<String, Object?> json) => _$PublicRankTradeItemFromJson(json);
}
