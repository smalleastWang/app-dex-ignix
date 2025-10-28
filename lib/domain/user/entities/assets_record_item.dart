import 'package:freezed_annotation/freezed_annotation.dart';

part 'assets_record_item.freezed.dart';
part 'assets_record_item.g.dart';

@freezed
abstract class AssetsRecordItem with _$AssetsRecordItem {
  const factory AssetsRecordItem({
    @JsonKey(name: 'account_id') int? accountId,
    @JsonKey(name: 'action') int? action,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'amount') String? amount,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'chain_id') int? chainId,
    @JsonKey(name: 'from_address') String? fromAddress,
    @JsonKey(name: 'to_address') String? toAddress,
    @JsonKey(name: 'fee') String? fee,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'logo') String? logo,
  }) = _AssetsRecordItem;

  factory AssetsRecordItem.fromJson(Map<String, Object?> json) => _$AssetsRecordItemFromJson(json);
}
