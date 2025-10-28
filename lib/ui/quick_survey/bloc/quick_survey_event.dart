import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_survey_event.freezed.dart';

@freezed
abstract class QuickSurveyEvent with _$QuickSurveyEvent {
  const factory QuickSurveyEvent.initialize() = InitializeQuickSurvey;

  const factory QuickSurveyEvent.validateQ1({
    required String q1,
    String? other,
  }) = ValidateQ1;

  const factory QuickSurveyEvent.validateQ2({
    required String q2,
  }) = ValidateQ2;

  const factory QuickSurveyEvent.validateQ3({
    required String q3,
  }) = ValidateQ3;

  const factory QuickSurveyEvent.validate() = Validate;

  const factory QuickSurveyEvent.submit() = Submit;
}
