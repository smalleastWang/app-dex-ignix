import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_survey_answer.freezed.dart';

part 'quick_survey_answer.g.dart';

@freezed
abstract class QuickSurveyAnswer with _$QuickSurveyAnswer {
  @JsonSerializable(includeIfNull: false)
  const factory QuickSurveyAnswer({
    @JsonKey(name: 'question') required String question,
    @JsonKey(name: 'answer_key') required String answerKey,
    @JsonKey(name: 'answer_remark') String? answerRemark,
  }) = _QuickSurveyAnswer;

  factory QuickSurveyAnswer.fromJson(Map<String, Object?> json) => _$QuickSurveyAnswerFromJson(json);
}
