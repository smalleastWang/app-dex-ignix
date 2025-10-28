import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_history_event.freezed.dart';

@freezed
abstract class TransactionHistoryEvent with _$TransactionHistoryEvent {
  const factory TransactionHistoryEvent.loadInitial() = LoadInitial;

  const factory TransactionHistoryEvent.loadMore() = LoadMore;

  const factory TransactionHistoryEvent.refresh() = Refresh;
}
