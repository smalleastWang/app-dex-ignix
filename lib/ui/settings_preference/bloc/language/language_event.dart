import 'package:freezed_annotation/freezed_annotation.dart';

part 'language_event.freezed.dart';

@freezed
class LanguageEvent with _$LanguageEvent {
  const factory LanguageEvent.initial() = LanguageInitial;

  const factory LanguageEvent.setLanguage({required String languageCode}) = Language;
}
