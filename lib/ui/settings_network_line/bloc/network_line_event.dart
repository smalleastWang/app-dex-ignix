import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_line_event.freezed.dart';

@freezed
class NetworkLineEvent with _$NetworkLineEvent {
  const factory NetworkLineEvent.initial() = NetworkLineInitial;

  const factory NetworkLineEvent.setNetworkLine({required String url}) = NetworkLine;

  const factory NetworkLineEvent.pingNetworkLine({required List<String> ping}) = PingNetworkLine;

  const factory NetworkLineEvent.autoSwitchToFastest() = AutoSwitchToFastest;
}
