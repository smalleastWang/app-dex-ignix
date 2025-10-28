import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_history_item.freezed.dart';
part 'trade_history_item.g.dart';

@freezed
abstract class TradeHistoryItem with _$TradeHistoryItem {
  const factory TradeHistoryItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'order_way') int? orderWay,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'view_type') String? viewType,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'maker_coin') String? makerCoin,
    @JsonKey(name: 'maker_coin_name') String? makerCoinName,
    @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
    @JsonKey(name: 'done_price') String? donePrice,
    @JsonKey(name: 'done_vol') String? doneVol,
    @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
    @JsonKey(name: 'done_amount') String? doneAmount,
    @JsonKey(name: 'done_size') String? doneSize,
    @JsonKey(name: 'done_pnl') String? donePnl,
    @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
    @JsonKey(name: 'done_fee') String? doneFee,
    @JsonKey(name: 'funding_fee') String? fundingFee,
    @JsonKey(name: 'sl_fee') String? slFee,
    @JsonKey(name: 'maker_sl_fee') String? makerSlFee,
    @JsonKey(name: 'coin_price') String? coinPrice,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'order_price') String? orderPrice,
    @JsonKey(name: 'roe') String? roe,
  }) = _TradeHistoryItem;

  factory TradeHistoryItem.fromJson(Map<String, Object?> json) => _$TradeHistoryItemFromJson(json);
}
