import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_notification_event.freezed.dart';

@freezed
abstract class SettingsNotificationEvent with _$SettingsNotificationEvent {
  const factory SettingsNotificationEvent.initial() = SettingsNotificationInitial;

  const factory SettingsNotificationEvent.setPositionStatus({required bool isPositionStatus}) = SetPositionStatus;

  const factory SettingsNotificationEvent.setNewListing({required bool isNewListing}) = SetNewListing;
}
