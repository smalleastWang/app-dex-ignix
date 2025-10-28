import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_fill_item.freezed.dart';
part 'trade_fill_item.g.dart';

@freezed
abstract class TradeFillItem with _$TradeFillItem {
  const factory TradeFillItem({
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
    @JsonKey(name: 'view_type') String? viewType,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'maker_coin') String? makerCoin,
    @JsonKey(name: 'maker_coin_name') String? makerCoinName,
    @JsonKey(name: 'done_price') String? donePrice,
    @JsonKey(name: 'done_vol') String? doneVol,
    @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
    @JsonKey(name: 'done_amount') String? doneAmount,
    @JsonKey(name: 'done_size') String? doneSize,
    @JsonKey(name: 'share_pnl') String? sharePnl,
    @JsonKey(name: 'done_pnl') String? donePnl,
    @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
    @JsonKey(name: 'done_fee') String? doneFee,
    @JsonKey(name: 'funding_fee') String? fundingFee,
    @JsonKey(name: 'sl_fee') String? slFee,
    @JsonKey(name: 'maker_sl_fee') String? makerSlFee,
    @JsonKey(name: 'coin_price') String? coinPrice,
    @JsonKey(name: 'fee_saved_usd') String? feeSavedUsd,
    @JsonKey(name: 'liq_price') String? liqPrice,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _TradeFillItem;

  factory TradeFillItem.fromJson(Map<String, Object?> json) => _$TradeFillItemFromJson(json);
}

