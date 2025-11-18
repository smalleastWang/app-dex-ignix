import 'package:ignix/domain/user/entities/transaction_history_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_history_state.freezed.dart';

@freezed
abstract class TransactionHistoryState with _$TransactionHistoryState {
  const factory TransactionHistoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default([]) List<TransactionHistoryItemState> items,
    @Default(false) bool hasReachedMax,
    @Default(1) int currentPage,
    String? errorMessage,
  }) = _TransactionHistoryState;
}

@freezed
abstract class TransactionHistoryItemState with _$TransactionHistoryItemState {
  const factory TransactionHistoryItemState({
    TransactionHistoryItem? item,
  }) = _TransactionHistoryItemState;
}

@freezed
abstract class TransactionHistoryDetailState with _$TransactionHistoryDetailState {
  const factory TransactionHistoryDetailState({
    required String orderProfit,
    required String profitShare,
    required String feeSaved,
    required String myEffectiveFeeRate,
    required String otherExchangeFeeRate,
    required String cumulativeFeeSavings,
  }) = _TransactionHistoryDetailState;
}
