import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_event.freezed.dart';

@freezed
abstract class StatsEvent with _$StatsEvent {
  const factory StatsEvent.initial() = StatsInitial;

  const factory StatsEvent.getPublicDailyStatus() = GetDailyStatus;
  
  const factory StatsEvent.getPlatformStatus() = GetPlatformStatus;

  const factory StatsEvent.getPublicPairProfitStats() = GetPublicPairProfitStats;

  const factory StatsEvent.getAccountPairProfitStats() = GetAccountPairProfitStats;
}
