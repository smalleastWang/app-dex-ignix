import 'package:iginx/domain/public/usecase/get_rank_account_use_case.dart';
import 'package:iginx/domain/public/usecase/get_rank_position_use_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_event.freezed.dart';

@freezed
abstract class LeaderboardEvent with _$LeaderboardEvent {
  const factory LeaderboardEvent.initial() = StatsInitial;

  const factory LeaderboardEvent.getPublicRankRebate() = GetRankRebate;

  const factory LeaderboardEvent.getPublicRankPosition({required RankPositionParams params, bool? force}) = GetRankPosition;

  const factory LeaderboardEvent.getPublicRankAccount({required RankAccountParams params, bool? force}) = GetRankAccount;

  const factory LeaderboardEvent.getPublicRankContest() = GetRankContest;
}
