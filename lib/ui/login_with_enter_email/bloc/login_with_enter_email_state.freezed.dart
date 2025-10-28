// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_with_enter_email_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginWithEnterEmailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginWithEnterEmailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithEnterEmailState()';
  }
}

/// @nodoc
class $LoginWithEnterEmailStateCopyWith<$Res> {
  $LoginWithEnterEmailStateCopyWith(
      LoginWithEnterEmailState _, $Res Function(LoginWithEnterEmailState) __);
}

/// @nodoc

class Initial implements LoginWithEnterEmailState {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithEnterEmailState.initial()';
  }
}

/// @nodoc

class ValidEmail implements LoginWithEnterEmailState {
  const ValidEmail(this.email);

  final String email;

  /// Create a copy of LoginWithEnterEmailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidEmailCopyWith<ValidEmail> get copyWith =>
      _$ValidEmailCopyWithImpl<ValidEmail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidEmail &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithEnterEmailState.validEmail(email: $email)';
  }
}

/// @nodoc
abstract mixin class $ValidEmailCopyWith<$Res>
    implements $LoginWithEnterEmailStateCopyWith<$Res> {
  factory $ValidEmailCopyWith(
          ValidEmail value, $Res Function(ValidEmail) _then) =
      _$ValidEmailCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$ValidEmailCopyWithImpl<$Res> implements $ValidEmailCopyWith<$Res> {
  _$ValidEmailCopyWithImpl(this._self, this._then);

  final ValidEmail _self;
  final $Res Function(ValidEmail) _then;

  /// Create a copy of LoginWithEnterEmailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(ValidEmail(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class InvalidEmail implements LoginWithEnterEmailState {
  const InvalidEmail();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InvalidEmail);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithEnterEmailState.invalidEmail()';
  }
}

/// @nodoc

class SentCode implements LoginWithEnterEmailState {
  const SentCode(this.email);

  final String email;

  /// Create a copy of LoginWithEnterEmailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SentCodeCopyWith<SentCode> get copyWith =>
      _$SentCodeCopyWithImpl<SentCode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SentCode &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithEnterEmailState.sentCode(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SentCodeCopyWith<$Res>
    implements $LoginWithEnterEmailStateCopyWith<$Res> {
  factory $SentCodeCopyWith(SentCode value, $Res Function(SentCode) _then) =
      _$SentCodeCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$SentCodeCopyWithImpl<$Res> implements $SentCodeCopyWith<$Res> {
  _$SentCodeCopyWithImpl(this._self, this._then);

  final SentCode _self;
  final $Res Function(SentCode) _then;

  /// Create a copy of LoginWithEnterEmailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(SentCode(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SentEmailFailure implements LoginWithEnterEmailState {
  const SentEmailFailure();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SentEmailFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithEnterEmailState.sentEmailFailure()';
  }
}

// dart format on
