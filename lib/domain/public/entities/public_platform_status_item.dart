import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_platform_status_item.freezed.dart';
part 'public_platform_status_item.g.dart';

@freezed
abstract class PublicPlatformStatus with _$PublicPlatformStatus {
  const factory PublicPlatformStatus({
    @JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
    @JsonKey(name: 'total_users') double? totalUsers,
    @JsonKey(name: 'saved_fees') double? savedFees,
    @JsonKey(name: 'user_saved_fees') double? userSavedFees,
  }) = _PublicPlatformStatus;

  factory PublicPlatformStatus.fromJson(Map<String, Object?> json) => _$PublicPlatformStatusFromJson(json);
}