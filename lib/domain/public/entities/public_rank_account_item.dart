import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_rank_account_item.freezed.dart';
part 'public_rank_account_item.g.dart';

@freezed
abstract class PublicRankAccountItem with _$PublicRankAccountItem {
  const factory PublicRankAccountItem({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'total_size') String? totalSize,
    @JsonKey(name: 'total_pnl') String? totalPnl,
    @JsonKey(name: 'user_name') String? userName,
  }) = _PublicRankAccountItem;

  factory PublicRankAccountItem.fromJson(Map<String, Object?> json) => _$PublicRankAccountItemFromJson(json);
}
