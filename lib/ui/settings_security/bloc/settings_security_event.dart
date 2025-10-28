import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_security_event.freezed.dart';

@freezed
class SettingsSecurityEvent with _$SettingsSecurityEvent {
  const factory SettingsSecurityEvent.initial() = SecurityInitial;

  const factory SettingsSecurityEvent.deleteDevice({required String deviceId}) = DeleteDevice;
}
