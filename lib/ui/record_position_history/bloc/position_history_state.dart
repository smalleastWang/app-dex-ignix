import 'package:iginx/domain/user/entities/position_history_item.dart';
import 'package:iginx/domain/user/entities/trade_history_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_history_state.freezed.dart';

@freezed
abstract class PositionHistoryState with _$PositionHistoryState {
  const factory PositionHistoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default([]) List<PositionHistoryItem> items,
    @Default(false) bool hasReachedMax,
    @Default(1) int currentPage,
    String? errorMessage,
  }) = _PositionHistoryState;
}
