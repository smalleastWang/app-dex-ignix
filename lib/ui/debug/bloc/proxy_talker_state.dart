
import 'package:freezed_annotation/freezed_annotation.dart';

part 'proxy_talker_state.freezed.dart';

@freezed
abstract class ProxyTalkerState with _$ProxyTalkerState {
  const factory ProxyTalkerState({
    @Default(false) bool isEnabled,
    @Default('') String proxy,
  }) = _ProxyTalkerState; 
}