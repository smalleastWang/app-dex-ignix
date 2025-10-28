import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_rank_rebate_item.freezed.dart';
part 'public_rank_rebate_item.g.dart';

@freezed
abstract class PublicRankRebateItem with _$PublicRankRebateItem {
  const factory PublicRankRebateItem({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'referral_level') int? referralLevel,
    @JsonKey(name: 'referral_num') int? referralNum,
    @JsonKey(name: 'referral_rebate') String? referralRebate,
    @JsonKey(name: 'user_name') String? userName,
  }) = _PublicRankRebateItem;

  factory PublicRankRebateItem.fromJson(Map<String, Object?> json) => _$PublicRankRebateItemFromJson(json);
}
