import 'package:iginx/domain/public/entities/public_daily_status_item.dart';
import 'package:iginx/domain/public/entities/public_rank_account_item.dart';
import 'package:iginx/domain/public/entities/public_rank_contest_item.dart';
import 'package:iginx/domain/public/entities/public_rank_position_item.dart';
import 'package:iginx/domain/public/entities/public_rank_rebate_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_state.freezed.dart';

@freezed
abstract class LeaderboardState with _$LeaderboardState {
  const factory LeaderboardState({
    @Default(PublicDailyStatus()) PublicDailyStatus dailyStatus,
    @Default([]) List<PublicRankRebateItem> rankRebateList,
    @Default([]) List<PublicRankAccountItem> rankAccountList,
    @Default([]) List<PublicRankAccountItem> rankAccountListWith1D,
    @Default([]) List<PublicRankAccountItem> rankAccountListWith7D,
    @Default([]) List<PublicRankAccountItem> rankAccountListWith1M,
    @Default([]) List<PublicRankPositionItem> rankPositionList,
    @Default([]) List<PublicRankPositionItem> rankPositionListWith1D,
    @Default([]) List<PublicRankPositionItem> rankPositionListWith7D,
    @Default([]) List<PublicRankPositionItem> rankPositionListWith1M,
    @Default([]) List<PublicRankContestItem> rankContestList,
    @Default(true) bool hasLoadingRankRebateList,
    @Default(true) bool hasLoadingRankAccount,
    @Default(true) bool hasLoadingRankAccountWith1D,
    @Default(true) bool hasLoadingRankAccountWith7D,
    @Default(true) bool hasLoadingRankAccountWith1M,
    @Default(true) bool hasLoadingRankPositionList,
    @Default(true) bool hasLoadingRankPositionListWith1D,
    @Default(true) bool hasLoadingRankPositionListWith7D,
    @Default(true) bool hasLoadingRankPositionListWith1M,
    @Default(true) bool hasLoadingRankContestList,
  }) = _LeaderboardState;
}
