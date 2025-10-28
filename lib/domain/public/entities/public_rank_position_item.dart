import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_rank_position_item.freezed.dart';
part 'public_rank_position_item.g.dart';

@freezed
abstract class PublicRankPositionItem with _$PublicRankPositionItem {
  const factory PublicRankPositionItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'side') int? side,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'pos_mode') int? posMode,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'im') String? im,
    @JsonKey(name: 'realize_pnl') String? realizePnl,
    @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
    @JsonKey(name: 'roe') String? roe,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'open_max_size') String? openMaxSize,
    @JsonKey(name: 'exit_price') String? exitPrice,
    @JsonKey(name: 'closed_size') String? closedSize,
    @JsonKey(name: 'closed_at') String? closedAt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _PublicRankPositionItem;

  factory PublicRankPositionItem.fromJson(Map<String, Object?> json) =>
      _$PublicRankPositionItemFromJson(json);
}
