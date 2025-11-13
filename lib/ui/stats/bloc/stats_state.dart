import 'package:iginx/domain/public/entities/pair_profit_item.dart';
import 'package:iginx/domain/public/entities/public_daily_status_item.dart';
import 'package:iginx/domain/public/entities/public_rank_account_item.dart';
import 'package:iginx/domain/public/entities/public_rank_contest_item.dart';
import 'package:iginx/domain/public/entities/public_rank_position_item.dart';
import 'package:iginx/domain/public/entities/public_rank_rebate_item.dart';
import 'package:iginx/domain/public/entities/public_rank_trade_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_state.freezed.dart';

@freezed
abstract class StatsState with _$StatsState {
  const factory StatsState({
    @Default(PublicDailyStatus()) PublicDailyStatus dailyStatus,
    @Default([]) List<PairProfitItem> pairProfitPublicList,
    @Default([]) List<PairProfitItem> pairProfitAccountList,
    @Default(true) bool hasLoadingPairsProfitPublic,
    @Default(true) bool hasLoadingPairsProfitAccount,
    @Default("") String myTotalFeeSaved,
    @Default("") String platformTotalFeeSaved,
  }) = _StatsState;
}
