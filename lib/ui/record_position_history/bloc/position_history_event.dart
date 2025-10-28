import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_history_event.freezed.dart';

@freezed
abstract class PositionHistoryEvent with _$PositionHistoryEvent {
  const factory PositionHistoryEvent.loadInitial() = LoadInitial;

  const factory PositionHistoryEvent.loadMore() = LoadMore;

  const factory PositionHistoryEvent.refresh() = Refresh;
}
