import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_latency_state.freezed.dart';

@freezed
abstract class NetworkLatencyState with _$NetworkLatencyState {
  const factory NetworkLatencyState({
    Duration? lastLatency,
    @Default(false) bool shouldShowDialog,
    @Default(false) bool isStartMonitoring,
    @Default(true) bool switchReminder,
  }) = _NetworkLatencyState;
}
