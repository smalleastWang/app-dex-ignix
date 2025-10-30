// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [LoginWithVerifyEmailCodeState].
extension LoginWithVerifyEmailCodeStatePatterns
    on LoginWithVerifyEmailCodeState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(SentCode value)? sentCode,
    TResult Function(SentEmailFailure value)? sentEmailFailure,
    TResult Function(Verifying value)? verifying,
    TResult Function(VerifyEmailFailure value)? verifyEmailFailure,
    TResult Function(LoginFailure value)? loginFailure,
    TResult Function(LoginSuccess value)? loginSuccess,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SentCode() when sentCode != null:
        return sentCode(_that);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure(_that);
      case Verifying() when verifying != null:
        return verifying(_that);
      case VerifyEmailFailure() when verifyEmailFailure != null:
        return verifyEmailFailure(_that);
      case LoginFailure() when loginFailure != null:
        return loginFailure(_that);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(SentCode value) sentCode,
    required TResult Function(SentEmailFailure value) sentEmailFailure,
    required TResult Function(Verifying value) verifying,
    required TResult Function(VerifyEmailFailure value) verifyEmailFailure,
    required TResult Function(LoginFailure value) loginFailure,
    required TResult Function(LoginSuccess value) loginSuccess,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case SentCode():
        return sentCode(_that);
      case SentEmailFailure():
        return sentEmailFailure(_that);
      case Verifying():
        return verifying(_that);
      case VerifyEmailFailure():
        return verifyEmailFailure(_that);
      case LoginFailure():
        return loginFailure(_that);
      case LoginSuccess():
        return loginSuccess(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(SentCode value)? sentCode,
    TResult? Function(SentEmailFailure value)? sentEmailFailure,
    TResult? Function(Verifying value)? verifying,
    TResult? Function(VerifyEmailFailure value)? verifyEmailFailure,
    TResult? Function(LoginFailure value)? loginFailure,
    TResult? Function(LoginSuccess value)? loginSuccess,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SentCode() when sentCode != null:
        return sentCode(_that);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure(_that);
      case Verifying() when verifying != null:
        return verifying(_that);
      case VerifyEmailFailure() when verifyEmailFailure != null:
        return verifyEmailFailure(_that);
      case LoginFailure() when loginFailure != null:
        return loginFailure(_that);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String email)? sentCode,
    TResult Function()? sentEmailFailure,
    TResult Function()? verifying,
    TResult Function(String message)? verifyEmailFailure,
    TResult Function(String message)? loginFailure,
    TResult Function()? loginSuccess,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case SentCode() when sentCode != null:
        return sentCode(_that.email);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure();
      case Verifying() when verifying != null:
        return verifying();
      case VerifyEmailFailure() when verifyEmailFailure != null:
        return verifyEmailFailure(_that.message);
      case LoginFailure() when loginFailure != null:
        return loginFailure(_that.message);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String email) sentCode,
    required TResult Function() sentEmailFailure,
    required TResult Function() verifying,
    required TResult Function(String message) verifyEmailFailure,
    required TResult Function(String message) loginFailure,
    required TResult Function() loginSuccess,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case SentCode():
        return sentCode(_that.email);
      case SentEmailFailure():
        return sentEmailFailure();
      case Verifying():
        return verifying();
      case VerifyEmailFailure():
        return verifyEmailFailure(_that.message);
      case LoginFailure():
        return loginFailure(_that.message);
      case LoginSuccess():
        return loginSuccess();
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String email)? sentCode,
    TResult? Function()? sentEmailFailure,
    TResult? Function()? verifying,
    TResult? Function(String message)? verifyEmailFailure,
    TResult? Function(String message)? loginFailure,
    TResult? Function()? loginSuccess,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case SentCode() when sentCode != null:
        return sentCode(_that.email);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure();
      case Verifying() when verifying != null:
        return verifying();
      case VerifyEmailFailure() when verifyEmailFailure != null:
        return verifyEmailFailure(_that.message);
      case LoginFailure() when loginFailure != null:
        return loginFailure(_that.message);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess();
      case _:
        return null;
    }
  }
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
