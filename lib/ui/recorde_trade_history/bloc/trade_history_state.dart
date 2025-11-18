import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_history_state.freezed.dart';

@freezed
abstract class TradeHistoryState with _$TradeHistoryState {
  const factory TradeHistoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default([]) List<TradeHistoryItem> items,
    @Default(false) bool hasReachedMax,
    @Default(1) int currentPage,
    String? errorMessage,
  }) = _TradeHistoryState;
}
