import 'dart:async';

import 'package:ignix/domain/settings/entities/k_line_color_model.dart';
import 'package:flutter/material.dart';

abstract class SettingsRepository {
  Future<KLineColorModel> getColorPreference();

  Future<String> getLanguageCode();

  Future<void> setLanguageCode({required String languageCode});

  Future<String> getNetworkLine();

  Future<bool> getNewListing();

  Future<bool> getPositionStatus();

  Future<ThemeMode> getTheme();

  Future<void> getAccountRelated();

  Future<void> deleteAccountRelated({required String id});

  Future<void> setColorPreference({required KLineColorModel color});

  Future<void> setNetworkLine({required String baseUrl});

  Future<void> setNewListing({required bool isNewListing});

  Future<void> setPositionStatus({required bool isPositionStatus});

  Future<void> setTheme({required ThemeMode themeModel});

  Future<bool> getNetworkLatencyReminderStatus();

  Future<void> setNetworkLatencyReminderStatus({required bool isNetworkLatencyReminderStatus});
}
