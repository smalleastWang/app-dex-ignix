import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_about_us_event.freezed.dart';

@freezed
abstract class SettingsAboutUsEvent with _$SettingsAboutUsEvent {
  const factory SettingsAboutUsEvent.initialize() = InitializeVersion;


  const factory SettingsAboutUsEvent.getVersionInfo() = GetVersionInfo;
}
