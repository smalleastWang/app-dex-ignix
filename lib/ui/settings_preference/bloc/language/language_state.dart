import 'dart:ui';

import 'package:ignix/generated/app_localizations.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'language_state.freezed.dart';

@freezed
abstract class LanguageState with _$LanguageState {
  const factory LanguageState({
    @Default("en") String languageCode,
    @Default(AppLocalizations.supportedLocales) List<Locale> list,
  }) = _LanguageState;
}
