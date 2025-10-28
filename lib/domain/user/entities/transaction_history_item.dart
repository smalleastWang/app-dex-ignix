import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_history_item.freezed.dart';
part 'transaction_history_item.g.dart';

@freezed
abstract class TransactionHistoryItem with _$TransactionHistoryItem {
  const factory TransactionHistoryItem({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'order_way') int? orderWay,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'share_rate') String? shareRate,
    @JsonKey(name: 'pair_profit_size') String? pairProfitSize,
    @JsonKey(name: 'size') String? size,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'entry_price') String? entryPrice,
    @JsonKey(name: 'done_pnl') String? donePnl,
    @JsonKey(name: 'share_pnl') String? sharePnl,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'action') int? action,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'coin_logo') String? coinLogo,
    @JsonKey(name: 'coin_price') String? coinPrice,
    @JsonKey(name: 'amount') String? amount,
    @JsonKey(name: 'available_balance') String? availableBalance,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'order_mode') int? orderMode,
  }) = _TransactionHistoryItem;

  factory TransactionHistoryItem.fromJson(Map<String, Object?> json) => _$TransactionHistoryItemFromJson(json);
}
