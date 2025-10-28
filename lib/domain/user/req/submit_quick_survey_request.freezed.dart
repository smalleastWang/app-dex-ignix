// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_quick_survey_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitQuickSurveyRequest {
  @JsonKey(name: 'account_id')
  String get accountId;
  @JsonKey(name: 'answers')
  List<QuickSurveyAnswer> get answers;
  @JsonKey(name: 'survey_type')
  String get surveyType;

  /// Create a copy of SubmitQuickSurveyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitQuickSurveyRequestCopyWith<SubmitQuickSurveyRequest> get copyWith =>
      _$SubmitQuickSurveyRequestCopyWithImpl<SubmitQuickSurveyRequest>(
          this as SubmitQuickSurveyRequest, _$identity);

  /// Serializes this SubmitQuickSurveyRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitQuickSurveyRequest &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            const DeepCollectionEquality().equals(other.answers, answers) &&
            (identical(other.surveyType, surveyType) ||
                other.surveyType == surveyType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId,
      const DeepCollectionEquality().hash(answers), surveyType);

  @override
  String toString() {
    return 'SubmitQuickSurveyRequest(accountId: $accountId, answers: $answers, surveyType: $surveyType)';
  }
}

/// @nodoc
abstract mixin class $SubmitQuickSurveyRequestCopyWith<$Res> {
  factory $SubmitQuickSurveyRequestCopyWith(SubmitQuickSurveyRequest value,
          $Res Function(SubmitQuickSurveyRequest) _then) =
      _$SubmitQuickSurveyRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String accountId,
      @JsonKey(name: 'answers') List<QuickSurveyAnswer> answers,
      @JsonKey(name: 'survey_type') String surveyType});
}

/// @nodoc
class _$SubmitQuickSurveyRequestCopyWithImpl<$Res>
    implements $SubmitQuickSurveyRequestCopyWith<$Res> {
  _$SubmitQuickSurveyRequestCopyWithImpl(this._self, this._then);

  final SubmitQuickSurveyRequest _self;
  final $Res Function(SubmitQuickSurveyRequest) _then;

  /// Create a copy of SubmitQuickSurveyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = null,
    Object? answers = null,
    Object? surveyType = null,
  }) {
    return _then(_self.copyWith(
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      answers: null == answers
          ? _self.answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<QuickSurveyAnswer>,
      surveyType: null == surveyType
          ? _self.surveyType
          : surveyType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitQuickSurveyRequest implements SubmitQuickSurveyRequest {
  const _SubmitQuickSurveyRequest(
      {@JsonKey(name: 'account_id') required this.accountId,
      @JsonKey(name: 'answers') required final List<QuickSurveyAnswer> answers,
      @JsonKey(name: 'survey_type') this.surveyType = "quick_survey"})
      : _answers = answers;
  factory _SubmitQuickSurveyRequest.fromJson(Map<String, dynamic> json) =>
      _$SubmitQuickSurveyRequestFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String accountId;
  final List<QuickSurveyAnswer> _answers;
  @override
  @JsonKey(name: 'answers')
  List<QuickSurveyAnswer> get answers {
    if (_answers is EqualUnmodifiableListView) return _answers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_answers);
  }

  @override
  @JsonKey(name: 'survey_type')
  final String surveyType;

  /// Create a copy of SubmitQuickSurveyRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitQuickSurveyRequestCopyWith<_SubmitQuickSurveyRequest> get copyWith =>
      __$SubmitQuickSurveyRequestCopyWithImpl<_SubmitQuickSurveyRequest>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitQuickSurveyRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitQuickSurveyRequest &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            const DeepCollectionEquality().equals(other._answers, _answers) &&
            (identical(other.surveyType, surveyType) ||
                other.surveyType == surveyType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId,
      const DeepCollectionEquality().hash(_answers), surveyType);

  @override
  String toString() {
    return 'SubmitQuickSurveyRequest(accountId: $accountId, answers: $answers, surveyType: $surveyType)';
  }
}

/// @nodoc
abstract mixin class _$SubmitQuickSurveyRequestCopyWith<$Res>
    implements $SubmitQuickSurveyRequestCopyWith<$Res> {
  factory _$SubmitQuickSurveyRequestCopyWith(_SubmitQuickSurveyRequest value,
          $Res Function(_SubmitQuickSurveyRequest) _then) =
      __$SubmitQuickSurveyRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String accountId,
      @JsonKey(name: 'answers') List<QuickSurveyAnswer> answers,
      @JsonKey(name: 'survey_type') String surveyType});
}

/// @nodoc
class __$SubmitQuickSurveyRequestCopyWithImpl<$Res>
    implements _$SubmitQuickSurveyRequestCopyWith<$Res> {
  __$SubmitQuickSurveyRequestCopyWithImpl(this._self, this._then);

  final _SubmitQuickSurveyRequest _self;
  final $Res Function(_SubmitQuickSurveyRequest) _then;

  /// Create a copy of SubmitQuickSurveyRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = null,
    Object? answers = null,
    Object? surveyType = null,
  }) {
    return _then(_SubmitQuickSurveyRequest(
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      answers: null == answers
          ? _self._answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<QuickSurveyAnswer>,
      surveyType: null == surveyType
          ? _self.surveyType
          : surveyType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
