import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_history_event.freezed.dart';

@freezed
abstract class TradeHistoryEvent with _$TradeHistoryEvent {
  const factory TradeHistoryEvent.loadInitial() = LoadInitial;

  const factory TradeHistoryEvent.loadMore() = LoadMore;

  const factory TradeHistoryEvent.refresh() = Refresh;
}
