import 'package:freezed_annotation/freezed_annotation.dart';
part 'invitee_list_item_v3.freezed.dart';
part 'invitee_list_item_v3.g.dart';

@freezed
abstract class InviteeListItemV3 with _$InviteeListItemV3 {
  const factory InviteeListItemV3({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'nickname') String? nickname,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'total_fee') String? totalFee,
    @JsonKey(name: 'total_profit') String? totalProfit,
    @JsonKey(name: 'total_rebate') int? totalRebate,
  }) = _InviteeListItemV3;

  factory InviteeListItemV3.fromJson(Map<String, Object?> json) =>
      _$InviteeListItemV3FromJson(json);
}