import 'package:iginx/domain/public/entities/public_app_info.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_about_us_state.freezed.dart';

@freezed
abstract class SettingsAboutUsState with _$SettingsAboutUsState {
  const factory SettingsAboutUsState({
    @Default("1.0") String oldVersion,
    @Default(false) bool isLoading,
    @Default(null) String? failureMessage,
    @Default(false) bool isNew,
    @Default(PublicAppInfo()) PublicAppInfo appInfo,
  }) = _SettingsAboutUsState;
}