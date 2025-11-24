import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/domain/public/entities/public_daily_status_item.dart';
import 'package:ignix/domain/public/entities/public_platform_status_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_state.freezed.dart';

@freezed
abstract class StatsState with _$StatsState {
  const factory StatsState({
    @Default(PublicDailyStatus()) PublicDailyStatus dailyStatus,
    @Default(PublicPlatformStatus()) PublicPlatformStatus platformStatus,
    @Default([]) List<PairProfitItem> pairProfitPublicList,
    @Default([]) List<PairProfitItem> pairProfitAccountList,
    @Default(true) bool hasLoadingPairsProfitPublic,
    @Default(true) bool hasLoadingPairsProfitAccount,
    @Default("") String myTotalFeeSaved,
    @Default("") String platformTotalFeeSaved,
  }) = _StatsState;
}
