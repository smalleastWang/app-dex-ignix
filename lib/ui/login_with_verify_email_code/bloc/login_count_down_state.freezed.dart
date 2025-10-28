// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_count_down_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginCountDownState {
  int get seconds;

  /// Create a copy of LoginCountDownState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginCountDownStateCopyWith<LoginCountDownState> get copyWith =>
      _$LoginCountDownStateCopyWithImpl<LoginCountDownState>(
          this as LoginCountDownState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginCountDownState &&
            (identical(other.seconds, seconds) || other.seconds == seconds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, seconds);

  @override
  String toString() {
    return 'LoginCountDownState(seconds: $seconds)';
  }
}

/// @nodoc
abstract mixin class $LoginCountDownStateCopyWith<$Res> {
  factory $LoginCountDownStateCopyWith(
          LoginCountDownState value, $Res Function(LoginCountDownState) _then) =
      _$LoginCountDownStateCopyWithImpl;
  @useResult
  $Res call({int seconds});
}

/// @nodoc
class _$LoginCountDownStateCopyWithImpl<$Res>
    implements $LoginCountDownStateCopyWith<$Res> {
  _$LoginCountDownStateCopyWithImpl(this._self, this._then);

  final LoginCountDownState _self;
  final $Res Function(LoginCountDownState) _then;

  /// Create a copy of LoginCountDownState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seconds = null,
  }) {
    return _then(_self.copyWith(
      seconds: null == seconds
          ? _self.seconds
          : seconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _LoginCountDownState implements LoginCountDownState {
  const _LoginCountDownState({this.seconds = 0});

  @override
  @JsonKey()
  final int seconds;

  /// Create a copy of LoginCountDownState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoginCountDownStateCopyWith<_LoginCountDownState> get copyWith =>
      __$LoginCountDownStateCopyWithImpl<_LoginCountDownState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoginCountDownState &&
            (identical(other.seconds, seconds) || other.seconds == seconds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, seconds);

  @override
  String toString() {
    return 'LoginCountDownState(seconds: $seconds)';
  }
}

/// @nodoc
abstract mixin class _$LoginCountDownStateCopyWith<$Res>
    implements $LoginCountDownStateCopyWith<$Res> {
  factory _$LoginCountDownStateCopyWith(_LoginCountDownState value,
          $Res Function(_LoginCountDownState) _then) =
      __$LoginCountDownStateCopyWithImpl;
  @override
  @useResult
  $Res call({int seconds});
}

/// @nodoc
class __$LoginCountDownStateCopyWithImpl<$Res>
    implements _$LoginCountDownStateCopyWith<$Res> {
  __$LoginCountDownStateCopyWithImpl(this._self, this._then);

  final _LoginCountDownState _self;
  final $Res Function(_LoginCountDownState) _then;

  /// Create a copy of LoginCountDownState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? seconds = null,
  }) {
    return _then(_LoginCountDownState(
      seconds: null == seconds
          ? _self.seconds
          : seconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
