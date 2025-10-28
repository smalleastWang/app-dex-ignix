// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_survey_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuickSurveyState {
  String get q1;
  String get q2;
  String get other;
  String get q3;
  bool get isFormValid;
  bool get hasSubmitSuc;
  String? get failureMessage;

  /// Create a copy of QuickSurveyState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QuickSurveyStateCopyWith<QuickSurveyState> get copyWith =>
      _$QuickSurveyStateCopyWithImpl<QuickSurveyState>(
          this as QuickSurveyState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuickSurveyState &&
            (identical(other.q1, q1) || other.q1 == q1) &&
            (identical(other.q2, q2) || other.q2 == q2) &&
            (identical(other.other, this.other) || other.other == this.other) &&
            (identical(other.q3, q3) || other.q3 == q3) &&
            (identical(other.isFormValid, isFormValid) ||
                other.isFormValid == isFormValid) &&
            (identical(other.hasSubmitSuc, hasSubmitSuc) ||
                other.hasSubmitSuc == hasSubmitSuc) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, q1, q2, other, q3, isFormValid,
      hasSubmitSuc, failureMessage);

  @override
  String toString() {
    return 'QuickSurveyState(q1: $q1, q2: $q2, other: $other, q3: $q3, isFormValid: $isFormValid, hasSubmitSuc: $hasSubmitSuc, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class $QuickSurveyStateCopyWith<$Res> {
  factory $QuickSurveyStateCopyWith(
          QuickSurveyState value, $Res Function(QuickSurveyState) _then) =
      _$QuickSurveyStateCopyWithImpl;
  @useResult
  $Res call(
      {String q1,
      String q2,
      String other,
      String q3,
      bool isFormValid,
      bool hasSubmitSuc,
      String? failureMessage});
}

/// @nodoc
class _$QuickSurveyStateCopyWithImpl<$Res>
    implements $QuickSurveyStateCopyWith<$Res> {
  _$QuickSurveyStateCopyWithImpl(this._self, this._then);

  final QuickSurveyState _self;
  final $Res Function(QuickSurveyState) _then;

  /// Create a copy of QuickSurveyState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? q1 = null,
    Object? q2 = null,
    Object? other = null,
    Object? q3 = null,
    Object? isFormValid = null,
    Object? hasSubmitSuc = null,
    Object? failureMessage = freezed,
  }) {
    return _then(_self.copyWith(
      q1: null == q1
          ? _self.q1
          : q1 // ignore: cast_nullable_to_non_nullable
              as String,
      q2: null == q2
          ? _self.q2
          : q2 // ignore: cast_nullable_to_non_nullable
              as String,
      other: null == other
          ? _self.other
          : other // ignore: cast_nullable_to_non_nullable
              as String,
      q3: null == q3
          ? _self.q3
          : q3 // ignore: cast_nullable_to_non_nullable
              as String,
      isFormValid: null == isFormValid
          ? _self.isFormValid
          : isFormValid // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSubmitSuc: null == hasSubmitSuc
          ? _self.hasSubmitSuc
          : hasSubmitSuc // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _QuickSurveyState implements QuickSurveyState {
  const _QuickSurveyState(
      {this.q1 = "",
      this.q2 = "",
      this.other = "",
      this.q3 = "",
      this.isFormValid = false,
      this.hasSubmitSuc = false,
      this.failureMessage = null});

  @override
  @JsonKey()
  final String q1;
  @override
  @JsonKey()
  final String q2;
  @override
  @JsonKey()
  final String other;
  @override
  @JsonKey()
  final String q3;
  @override
  @JsonKey()
  final bool isFormValid;
  @override
  @JsonKey()
  final bool hasSubmitSuc;
  @override
  @JsonKey()
  final String? failureMessage;

  /// Create a copy of QuickSurveyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QuickSurveyStateCopyWith<_QuickSurveyState> get copyWith =>
      __$QuickSurveyStateCopyWithImpl<_QuickSurveyState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QuickSurveyState &&
            (identical(other.q1, q1) || other.q1 == q1) &&
            (identical(other.q2, q2) || other.q2 == q2) &&
            (identical(other.other, this.other) || other.other == this.other) &&
            (identical(other.q3, q3) || other.q3 == q3) &&
            (identical(other.isFormValid, isFormValid) ||
                other.isFormValid == isFormValid) &&
            (identical(other.hasSubmitSuc, hasSubmitSuc) ||
                other.hasSubmitSuc == hasSubmitSuc) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, q1, q2, other, q3, isFormValid,
      hasSubmitSuc, failureMessage);

  @override
  String toString() {
    return 'QuickSurveyState(q1: $q1, q2: $q2, other: $other, q3: $q3, isFormValid: $isFormValid, hasSubmitSuc: $hasSubmitSuc, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class _$QuickSurveyStateCopyWith<$Res>
    implements $QuickSurveyStateCopyWith<$Res> {
  factory _$QuickSurveyStateCopyWith(
          _QuickSurveyState value, $Res Function(_QuickSurveyState) _then) =
      __$QuickSurveyStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String q1,
      String q2,
      String other,
      String q3,
      bool isFormValid,
      bool hasSubmitSuc,
      String? failureMessage});
}

/// @nodoc
class __$QuickSurveyStateCopyWithImpl<$Res>
    implements _$QuickSurveyStateCopyWith<$Res> {
  __$QuickSurveyStateCopyWithImpl(this._self, this._then);

  final _QuickSurveyState _self;
  final $Res Function(_QuickSurveyState) _then;

  /// Create a copy of QuickSurveyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? q1 = null,
    Object? q2 = null,
    Object? other = null,
    Object? q3 = null,
    Object? isFormValid = null,
    Object? hasSubmitSuc = null,
    Object? failureMessage = freezed,
  }) {
    return _then(_QuickSurveyState(
      q1: null == q1
          ? _self.q1
          : q1 // ignore: cast_nullable_to_non_nullable
              as String,
      q2: null == q2
          ? _self.q2
          : q2 // ignore: cast_nullable_to_non_nullable
              as String,
      other: null == other
          ? _self.other
          : other // ignore: cast_nullable_to_non_nullable
              as String,
      q3: null == q3
          ? _self.q3
          : q3 // ignore: cast_nullable_to_non_nullable
              as String,
      isFormValid: null == isFormValid
          ? _self.isFormValid
          : isFormValid // ignore: cast_nullable_to_non_nullable
              as bool,
      hasSubmitSuc: null == hasSubmitSuc
          ? _self.hasSubmitSuc
          : hasSubmitSuc // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
