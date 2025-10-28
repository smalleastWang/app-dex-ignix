import 'package:freezed_annotation/freezed_annotation.dart';
part 'campaign_user.freezed.dart';
part 'campaign_user.g.dart';

@freezed
abstract class CampaignUser with _$CampaignUser {
  const factory CampaignUser({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'stage') int? stage,
    @JsonKey(name: 'deposit') String? deposit,
    @JsonKey(name: 'trade_size') String? tradeSize,
  }) = _CampaignUser;

  factory CampaignUser.fromJson(Map<String, Object?> json) => _$CampaignUserFromJson(json);
}