// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_quick_survey_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitQuickSurveyRequest _$SubmitQuickSurveyRequestFromJson(
        Map<String, dynamic> json) =>
    _SubmitQuickSurveyRequest(
      accountId: json['account_id'] as String,
      answers: (json['answers'] as List<dynamic>)
          .map((e) => QuickSurveyAnswer.fromJson(e as Map<String, dynamic>))
          .toList(),
      surveyType: json['survey_type'] as String? ?? "quick_survey",
    );

Map<String, dynamic> _$SubmitQuickSurveyRequestToJson(
        _SubmitQuickSurveyRequest instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'answers': instance.answers,
      'survey_type': instance.surveyType,
    };
