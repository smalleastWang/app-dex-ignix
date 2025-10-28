import 'package:freezed_annotation/freezed_annotation.dart';

part 'rebate_list_item.freezed.dart';

part 'rebate_list_item.g.dart';

@freezed
abstract class RebateListItem with _$RebateListItem {
  const factory RebateListItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_price') String? coinPrice,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'rebate_rate') String? rebateRate,
    @JsonKey(name: 'trade_size') String? tradeSize,
    @JsonKey(name: 'trade_pnl') String? tradePnl,
    @JsonKey(name: 'trade_pnl_share') String? tradePnlShare,
    @JsonKey(name: 'trade_fee_flat') String? tradeFeeFlat,
    @JsonKey(name: 'trade_fee_usd') String? tradeFeeUsd,
    @JsonKey(name: 'rebate') String? rebate,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _RebateListItem;

  factory RebateListItem.fromJson(Map<String, Object?> json) => _$RebateListItemFromJson(json);
}
