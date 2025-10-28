// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_survey_answer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuickSurveyAnswer _$QuickSurveyAnswerFromJson(Map<String, dynamic> json) =>
    _QuickSurveyAnswer(
      question: json['question'] as String,
      answerKey: json['answer_key'] as String,
      answerRemark: json['answer_remark'] as String?,
    );

Map<String, dynamic> _$QuickSurveyAnswerToJson(_QuickSurveyAnswer instance) =>
    <String, dynamic>{
      'question': instance.question,
      'answer_key': instance.answerKey,
      if (instance.answerRemark case final value?) 'answer_remark': value,
    };
