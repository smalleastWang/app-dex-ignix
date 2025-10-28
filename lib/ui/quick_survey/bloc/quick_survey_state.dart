import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_survey_state.freezed.dart';

@freezed
abstract class QuickSurveyState with _$QuickSurveyState {
  const factory QuickSurveyState({
    @Default("") String q1,
    @Default("") String q2,
    @Default("") String other,
    @Default("") String q3,
    @Default(false) bool isFormValid,
    @Default(false) bool hasSubmitSuc,
    @Default(null) String? failureMessage,
  }) = _QuickSurveyState;
}
