import 'package:freezed_annotation/freezed_annotation.dart';

import 'quick_survey_answer.dart';

part 'submit_quick_survey_request.freezed.dart';
part 'submit_quick_survey_request.g.dart';

@freezed
abstract class SubmitQuickSurveyRequest with _$SubmitQuickSurveyRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitQuickSurveyRequest({
    @JsonKey(name: 'account_id') required String accountId,
    @JsonKey(name: 'answers') required List<QuickSurveyAnswer> answers,
    @JsonKey(name: 'survey_type') @Default("quick_survey") String surveyType,
  }) = _SubmitQuickSurveyRequest;

  factory SubmitQuickSurveyRequest.fromJson(Map<String, Object?> json) => _$SubmitQuickSurveyRequestFromJson(json);
}