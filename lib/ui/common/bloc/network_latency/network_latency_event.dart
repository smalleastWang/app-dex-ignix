import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_latency_event.freezed.dart';

@freezed
abstract class NetworkLatencyEvent with _$NetworkLatencyEvent {
  const factory NetworkLatencyEvent.startMonitoring() = StartMonitoring;
  const factory NetworkLatencyEvent.stopMonitoring() = StopMonitoring;
  const factory NetworkLatencyEvent.latencyTooHigh(Duration latency) = LatencyTooHigh;
  const factory NetworkLatencyEvent.updateLastCloseDialogTime(DateTime time) = UpdateLastCloseDialogTime;
  const factory NetworkLatencyEvent.manualTriggerLatencyTooHigh({Duration? latency}) = ManualTriggerLatencyTooHigh;
  const factory NetworkLatencyEvent.toggleSwitchReminder() = ToggleSwitchReminder;
}
