import 'package:iginx/core/constants.dart';
import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/env.dart';
import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:iginx/domain/settings/entities/k_line_color_model.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';
import 'package:flutter/material.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final PreferenceHelper _helper;

  SettingsRepositoryImpl({
    required PreferenceHelper helper,
  }) : _helper = helper;

  @override
  Future<KLineColorModel> getColorPreference() async {
    String? kLineColorModel = await _helper.get(PreferenceKeys.settingsPreferenceTheme);
    return KLineColorModel.values.firstWhere((e) => e.name == kLineColorModel, orElse: () => KLineColorModel.greenUp);
  }

  @override
  Future<String> getLanguageCode() async {
    String? languageCode = await _helper.get(PreferenceKeys.settingsPreferenceLanguage);
    if (languageCode == null || languageCode.isEmpty) {
      BuildContext? context = BuildContextService.navigatorKey.currentContext;
      if (context != null && context.mounted) {
        Locale systemLocale = Localizations.localeOf(context);
        languageCode = systemLocale.languageCode;
      }
    }

    return languageCode ?? "en";
  }

  @override
  Future<void> setLanguageCode({required String languageCode}) async {
    return _helper.set(PreferenceKeys.settingsPreferenceLanguage, languageCode);
  }

  @override
  Future<String> getNetworkLine() async {
    return await _helper.get(PreferenceKeys.settingsNetworkLine) ?? Env.listEndpoint.first;
  }

  @override
  Future<bool> getNewListing() async {
    return await _helper.getBool(PreferenceKeys.settingsNotificationNewListing) ?? false;
  }

  @override
  Future<bool> getPositionStatus() async {
    return await _helper.getBool(PreferenceKeys.settingsNotificationPositionStatus) ?? false;
  }

  @override
  Future<ThemeMode> getTheme() async {
    String? languageCode = await _helper.get(PreferenceKeys.settingsPreferenceTheme);
    return ThemeMode.values.firstWhere((e) => e.name == languageCode, orElse: () => ThemeMode.system);
  }

  @override
  Future<void> getAccountRelated() async {
    // TODO: implement getAccountRelated
    throw UnimplementedError();
  }

  @override
  Future<void> deleteAccountRelated({required String id}) {
    // TODO: implement deleteAccountRelated
    throw UnimplementedError();
  }

  @override
  Future<void> setColorPreference({required KLineColorModel color}) async {
    return _helper.set(PreferenceKeys.settingsPreferenceTheme, color);
  }

  @override
  Future<void> setNetworkLine({required String baseUrl}) async {
    return _helper.set(PreferenceKeys.settingsNetworkLine, baseUrl);
  }

  @override
  Future<void> setNewListing({required bool isNewListing}) async {
    return _helper.set(PreferenceKeys.settingsNotificationNewListing, isNewListing);
  }

  @override
  Future<void> setPositionStatus({required bool isPositionStatus}) async {
    return _helper.set(PreferenceKeys.settingsNotificationPositionStatus, isPositionStatus);
  }

  @override
  Future<void> setTheme({required ThemeMode themeModel}) async {
    return _helper.set(PreferenceKeys.settingsPreferenceTheme, themeModel);
  }

  @override
  Future<bool> getNetworkLatencyReminderStatus() async {
    return await _helper.getBool(PreferenceKeys.settingsNetworkLatencyReminder) ?? true;
  }

  @override
  Future<void> setNetworkLatencyReminderStatus({required bool isNetworkLatencyReminderStatus}) async {
    return _helper.set(PreferenceKeys.settingsNetworkLatencyReminder, isNetworkLatencyReminderStatus);
  }
}
