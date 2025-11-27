import 'package:freezed_annotation/freezed_annotation.dart';

part 'rebate_list_item_v3.freezed.dart';

part 'rebate_list_item_v3.g.dart';

@freezed
abstract class RebateListItemV3 with _$RebateListItemV3 {
  const factory RebateListItemV3({
    @JsonKey(name: 'time') String? time,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'nickname') String? nickname,
    @JsonKey(name: 'source') num? source,
    @JsonKey(name: 'rebate_rate') num? rebateRate,
    @JsonKey(name: 'coin_price') num? coinPrice,
    @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
    @JsonKey(name: 'total_fee') num? totalFee,
    @JsonKey(name: 'total_profit') num? totalProfit,
    @JsonKey(name: 'earn_point') num? earnPoint,
    @JsonKey(name: 'rebate_amount') num? rebateAmount,
  }) = _RebateListItemV3;

  factory RebateListItemV3.fromJson(Map<String, Object?> json) => _$RebateListItemV3FromJson(json);
}
