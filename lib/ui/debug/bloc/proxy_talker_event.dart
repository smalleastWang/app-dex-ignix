import 'package:freezed_annotation/freezed_annotation.dart';

part 'proxy_talker_event.freezed.dart';

@freezed
abstract class ProxyTalkerEvent with _$ProxyTalkerEvent {
  const factory ProxyTalkerEvent.initial() = Initial;
  const factory ProxyTalkerEvent.setEnable(bool enabled, String proxy) = SetEnable;
  const factory ProxyTalkerEvent.setProxy(String proxy) = SetProxy;
}