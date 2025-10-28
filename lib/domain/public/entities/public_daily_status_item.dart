import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_daily_status_item.freezed.dart';
part 'public_daily_status_item.g.dart';

@freezed
abstract class PublicDailyStatus with _$PublicDailyStatus {
  const factory PublicDailyStatus({
    @JsonKey(name: 'total_size') String? totalSize,
    @JsonKey(name: 'total_trader') int? totalTrader,
    @JsonKey(name: 'total_pnl') String? totalPnl,
    @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats,
  }) = _PublicDailyStatus;

  factory PublicDailyStatus.fromJson(Map<String, Object?> json) => _$PublicDailyStatusFromJson(json);
}

@freezed
abstract class DailyStats with _$DailyStats {
  const factory DailyStats({
    @JsonKey(name: 'date') String? date,
    @JsonKey(name: 'daily_size') String? dailySize,
    @JsonKey(name: 'daily_trader') int? dailyTrader,
    @JsonKey(name: 'daily_pnl') String? dailyPnl,
    @JsonKey(name: 'daily_collateral') String? dailyCollateral,
  }) = _DailyStats;

  factory DailyStats.fromJson(Map<String, Object?> json) => _$DailyStatsFromJson(json);
}
