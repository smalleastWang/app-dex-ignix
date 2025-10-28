import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_security_state.freezed.dart';

@freezed
abstract class SettingsSecurityState with _$SettingsSecurityState {
  const factory SettingsSecurityState({
    @Default(["设备1信息", "设备2信息"]) List<String> list,
  }) = _SettingsSecurityState;
}
