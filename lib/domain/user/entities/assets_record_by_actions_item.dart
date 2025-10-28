import 'package:freezed_annotation/freezed_annotation.dart';

part 'assets_record_by_actions_item.freezed.dart';

part 'assets_record_by_actions_item.g.dart';

@freezed
abstract class AssetsRecordByActionsItem with _$AssetsRecordByActionsItem {
  const factory AssetsRecordByActionsItem({
    @JsonKey(name: 'account_id') int? accountId,
    @JsonKey(name: 'action') int? action,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'amount') String? amount,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'logo') String? logo,
    @JsonKey(name: 'extra') String? extra,
  }) = _AssetsRecordByActionsItem;

  factory AssetsRecordByActionsItem.fromJson(Map<String, Object?> json) => _$AssetsRecordByActionsItemFromJson(json);
}
