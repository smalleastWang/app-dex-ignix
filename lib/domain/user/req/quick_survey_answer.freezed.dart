// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_survey_answer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuickSurveyAnswer {
  @JsonKey(name: 'question')
  String get question;
  @JsonKey(name: 'answer_key')
  String get answerKey;
  @JsonKey(name: 'answer_remark')
  String? get answerRemark;

  /// Create a copy of QuickSurveyAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuickSurveyAnswerCopyWith<QuickSurveyAnswer> get copyWith =>
      _$QuickSurveyAnswerCopyWithImpl<QuickSurveyAnswer>(
          this as QuickSurveyAnswer, _$identity);

  /// Serializes this QuickSurveyAnswer to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuickSurveyAnswer &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answerKey, answerKey) ||
                other.answerKey == answerKey) &&
            (identical(other.answerRemark, answerRemark) ||
                other.answerRemark == answerRemark));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, question, answerKey, answerRemark);

  @override
  String toString() {
    return 'QuickSurveyAnswer(question: $question, answerKey: $answerKey, answerRemark: $answerRemark)';
  }
}

/// @nodoc
abstract mixin class $QuickSurveyAnswerCopyWith<$Res> {
  factory $QuickSurveyAnswerCopyWith(
          QuickSurveyAnswer value, $Res Function(QuickSurveyAnswer) _then) =
      _$QuickSurveyAnswerCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'question') String question,
      @JsonKey(name: 'answer_key') String answerKey,
      @JsonKey(name: 'answer_remark') String? answerRemark});
}

/// @nodoc
class _$QuickSurveyAnswerCopyWithImpl<$Res>
    implements $QuickSurveyAnswerCopyWith<$Res> {
  _$QuickSurveyAnswerCopyWithImpl(this._self, this._then);

  final QuickSurveyAnswer _self;
  final $Res Function(QuickSurveyAnswer) _then;

  /// Create a copy of QuickSurveyAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? question = null,
    Object? answerKey = null,
    Object? answerRemark = freezed,
  }) {
    return _then(_self.copyWith(
      question: null == question
          ? _self.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      answerKey: null == answerKey
          ? _self.answerKey
          : answerKey // ignore: cast_nullable_to_non_nullable
              as String,
      answerRemark: freezed == answerRemark
          ? _self.answerRemark
          : answerRemark // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _QuickSurveyAnswer implements QuickSurveyAnswer {
  const _QuickSurveyAnswer(
      {@JsonKey(name: 'question') required this.question,
      @JsonKey(name: 'answer_key') required this.answerKey,
      @JsonKey(name: 'answer_remark') this.answerRemark});
  factory _QuickSurveyAnswer.fromJson(Map<String, dynamic> json) =>
      _$QuickSurveyAnswerFromJson(json);

  @override
  @JsonKey(name: 'question')
  final String question;
  @override
  @JsonKey(name: 'answer_key')
  final String answerKey;
  @override
  @JsonKey(name: 'answer_remark')
  final String? answerRemark;

  /// Create a copy of QuickSurveyAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuickSurveyAnswerCopyWith<_QuickSurveyAnswer> get copyWith =>
      __$QuickSurveyAnswerCopyWithImpl<_QuickSurveyAnswer>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QuickSurveyAnswerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuickSurveyAnswer &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answerKey, answerKey) ||
                other.answerKey == answerKey) &&
            (identical(other.answerRemark, answerRemark) ||
                other.answerRemark == answerRemark));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, question, answerKey, answerRemark);

  @override
  String toString() {
    return 'QuickSurveyAnswer(question: $question, answerKey: $answerKey, answerRemark: $answerRemark)';
  }
}

/// @nodoc
abstract mixin class _$QuickSurveyAnswerCopyWith<$Res>
    implements $QuickSurveyAnswerCopyWith<$Res> {
  factory _$QuickSurveyAnswerCopyWith(
          _QuickSurveyAnswer value, $Res Function(_QuickSurveyAnswer) _then) =
      __$QuickSurveyAnswerCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'question') String question,
      @JsonKey(name: 'answer_key') String answerKey,
      @JsonKey(name: 'answer_remark') String? answerRemark});
}

/// @nodoc
class __$QuickSurveyAnswerCopyWithImpl<$Res>
    implements _$QuickSurveyAnswerCopyWith<$Res> {
  __$QuickSurveyAnswerCopyWithImpl(this._self, this._then);

  final _QuickSurveyAnswer _self;
  final $Res Function(_QuickSurveyAnswer) _then;

  /// Create a copy of QuickSurveyAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? question = null,
    Object? answerKey = null,
    Object? answerRemark = freezed,
  }) {
    return _then(_QuickSurveyAnswer(
      question: null == question
          ? _self.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      answerKey: null == answerKey
          ? _self.answerKey
          : answerKey // ignore: cast_nullable_to_non_nullable
              as String,
      answerRemark: freezed == answerRemark
          ? _self.answerRemark
          : answerRemark // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
