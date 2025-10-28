import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_notification_state.freezed.dart';

@freezed
abstract class SettingsNotificationState with _$SettingsNotificationState {
  const factory SettingsNotificationState({
    @Default(false) bool isPositionStatus,
    @Default(false) bool isNewListing,
  }) = _SettingsNotificationState;
}
