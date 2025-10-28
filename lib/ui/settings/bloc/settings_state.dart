import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default("1.0") String version,
    String? invalidUserNameMessage,
    @Default(false) bool isFormValid,
  }) = _SettingsState;
}
