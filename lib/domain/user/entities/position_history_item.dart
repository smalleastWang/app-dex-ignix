import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_history_item.freezed.dart';
part 'position_history_item.g.dart';

@freezed
abstract class PositionHistoryItem with _$PositionHistoryItem {
  const factory PositionHistoryItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'side') int? side,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'pos_mode') int? posMode,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'im') String? im,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'realize_pnl') String? realizePnl,
    @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
    @JsonKey(name: 'roe') String? roe,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'open_max_size') String? openMaxSize,
    @JsonKey(name: 'exit_price') String? exitPrice,
    @JsonKey(name: 'closed_size') String? closedSize,
    @JsonKey(name: 'closed_at') String? closedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'maker_coin') String? makerCoin,
    @JsonKey(name: 'maker_coin_name') String? makerCoinName,
    @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
    @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl,
  }) = _PositionHistoryItem;

  factory PositionHistoryItem.fromJson(Map<String, Object?> json) => _$PositionHistoryItemFromJson(json);
}

