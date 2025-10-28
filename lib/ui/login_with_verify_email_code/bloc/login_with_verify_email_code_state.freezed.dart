// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_with_verify_email_code_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginWithVerifyEmailCodeState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginWithVerifyEmailCodeState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeState()';
  }
}

/// @nodoc
class $LoginWithVerifyEmailCodeStateCopyWith<$Res> {
  $LoginWithVerifyEmailCodeStateCopyWith(LoginWithVerifyEmailCodeState _,
      $Res Function(LoginWithVerifyEmailCodeState) __);
}

/// @nodoc

class Initial implements LoginWithVerifyEmailCodeState {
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
    return 'LoginWithVerifyEmailCodeState.initial()';
  }
}

/// @nodoc

class SentCode implements LoginWithVerifyEmailCodeState {
  const SentCode(this.email);

  final String email;

  /// Create a copy of LoginWithVerifyEmailCodeState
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
    return 'LoginWithVerifyEmailCodeState.sentCode(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SentCodeCopyWith<$Res>
    implements $LoginWithVerifyEmailCodeStateCopyWith<$Res> {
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

  /// Create a copy of LoginWithVerifyEmailCodeState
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

class SentEmailFailure implements LoginWithVerifyEmailCodeState {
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
    return 'LoginWithVerifyEmailCodeState.sentEmailFailure()';
  }
}

/// @nodoc

class Verifying implements LoginWithVerifyEmailCodeState {
  const Verifying();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Verifying);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeState.verifying()';
  }
}

/// @nodoc

class VerifyEmailFailure implements LoginWithVerifyEmailCodeState {
  const VerifyEmailFailure(this.message);

  final String message;

  /// Create a copy of LoginWithVerifyEmailCodeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyEmailFailureCopyWith<VerifyEmailFailure> get copyWith =>
      _$VerifyEmailFailureCopyWithImpl<VerifyEmailFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyEmailFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeState.verifyEmailFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $VerifyEmailFailureCopyWith<$Res>
    implements $LoginWithVerifyEmailCodeStateCopyWith<$Res> {
  factory $VerifyEmailFailureCopyWith(
          VerifyEmailFailure value, $Res Function(VerifyEmailFailure) _then) =
      _$VerifyEmailFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$VerifyEmailFailureCopyWithImpl<$Res>
    implements $VerifyEmailFailureCopyWith<$Res> {
  _$VerifyEmailFailureCopyWithImpl(this._self, this._then);

  final VerifyEmailFailure _self;
  final $Res Function(VerifyEmailFailure) _then;

  /// Create a copy of LoginWithVerifyEmailCodeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(VerifyEmailFailure(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoginFailure implements LoginWithVerifyEmailCodeState {
  const LoginFailure(this.message);

  final String message;

  /// Create a copy of LoginWithVerifyEmailCodeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginFailureCopyWith<LoginFailure> get copyWith =>
      _$LoginFailureCopyWithImpl<LoginFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeState.loginFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoginFailureCopyWith<$Res>
    implements $LoginWithVerifyEmailCodeStateCopyWith<$Res> {
  factory $LoginFailureCopyWith(
          LoginFailure value, $Res Function(LoginFailure) _then) =
      _$LoginFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$LoginFailureCopyWithImpl<$Res> implements $LoginFailureCopyWith<$Res> {
  _$LoginFailureCopyWithImpl(this._self, this._then);

  final LoginFailure _self;
  final $Res Function(LoginFailure) _then;

  /// Create a copy of LoginWithVerifyEmailCodeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(LoginFailure(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoginSuccess implements LoginWithVerifyEmailCodeState {
  const LoginSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeState.loginSuccess()';
  }
}

// dart format on
