import 'package:freezed_annotation/freezed_annotation.dart';

part 'pair_profit_item.freezed.dart';
part 'pair_profit_item.g.dart';

@freezed
abstract class PairProfitItem with _$PairProfitItem {
  const factory PairProfitItem({
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'symbol') String? symbol,
    @JsonKey(name: 'pair_logo') String? pairLogo,
    @JsonKey(name: 'total_size') String? totalSize,
    @JsonKey(name: 'share_profit') String? shareProfit,
    @JsonKey(name: 'fee_rate') String? feeRate,
    @JsonKey(name: 'fee_saved') String? feeSaved,
  }) = _PairProfitItem;

  factory PairProfitItem.fromJson(Map<String, Object?> json) => _$PairProfitItemFromJson(json);
}
