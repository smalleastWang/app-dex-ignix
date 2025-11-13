import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/public/entities/home_pairs_item.dart';
import 'package:iginx/domain/public/entities/notices_info.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discover_state.freezed.dart';

@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory DiscoverState({
    @Default(false) bool hasHiddenAmounted,
    @Default(true) bool hasHiddenAdv,
    @Default(true) bool hasMergeAdv,
    @Default(true) bool hasTradingCurve,
    @Default(true) bool hasLoadingPairs,
    @Default(true) bool hasLoadingFavorites,
    @Default(true) bool hasLoadingNewListings,
    @Default(true) bool hasLoadingMemes,
    @Default(true) bool hasLoadingInnovations,
    @Default(false) bool isDontShowAgain,
    @Default([]) List<PairListItem> poolPairs,
    @Default([]) List<PairListItem> favorites,
    @Default([]) List<PairListItem> newListings,
    @Default([]) List<PairListItem> memes,
    @Default([]) List<PairListItem> innovations,
    @Default([]) List<HomePairsItem> homePairs,
    @Default(NoticesInfo()) NoticesInfo notices,
    @Default(null) String? message,
  }) = _DiscoverState;
}

extension DiscoverStateExt on DiscoverState {
  bool isDuringCompetition() {
    final now = DateTime.now();
    final startTime = DateTime(2025, 8, 14, 16);
    final endTime = DateTime(2025, 8, 21, 16);
    return (now.isAtSameMomentAs(startTime) || now.isAfter(startTime)) && now.isBefore(endTime);
  }
}
