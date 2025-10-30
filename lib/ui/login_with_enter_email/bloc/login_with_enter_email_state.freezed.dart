// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [LoginWithEnterEmailState].
extension LoginWithEnterEmailStatePatterns on LoginWithEnterEmailState {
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
    TResult Function(ValidEmail value)? validEmail,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(SentCode value)? sentCode,
    TResult Function(SentEmailFailure value)? sentEmailFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidEmail() when validEmail != null:
        return validEmail(_that);
      case InvalidEmail() when invalidEmail != null:
        return invalidEmail(_that);
      case SentCode() when sentCode != null:
        return sentCode(_that);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure(_that);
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
    required TResult Function(ValidEmail value) validEmail,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(SentCode value) sentCode,
    required TResult Function(SentEmailFailure value) sentEmailFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case ValidEmail():
        return validEmail(_that);
      case InvalidEmail():
        return invalidEmail(_that);
      case SentCode():
        return sentCode(_that);
      case SentEmailFailure():
        return sentEmailFailure(_that);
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
    TResult? Function(ValidEmail value)? validEmail,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(SentCode value)? sentCode,
    TResult? Function(SentEmailFailure value)? sentEmailFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidEmail() when validEmail != null:
        return validEmail(_that);
      case InvalidEmail() when invalidEmail != null:
        return invalidEmail(_that);
      case SentCode() when sentCode != null:
        return sentCode(_that);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure(_that);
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
    TResult Function(String email)? validEmail,
    TResult Function()? invalidEmail,
    TResult Function(String email)? sentCode,
    TResult Function()? sentEmailFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidEmail() when validEmail != null:
        return validEmail(_that.email);
      case InvalidEmail() when invalidEmail != null:
        return invalidEmail();
      case SentCode() when sentCode != null:
        return sentCode(_that.email);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure();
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
    required TResult Function(String email) validEmail,
    required TResult Function() invalidEmail,
    required TResult Function(String email) sentCode,
    required TResult Function() sentEmailFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case ValidEmail():
        return validEmail(_that.email);
      case InvalidEmail():
        return invalidEmail();
      case SentCode():
        return sentCode(_that.email);
      case SentEmailFailure():
        return sentEmailFailure();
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
    TResult? Function(String email)? validEmail,
    TResult? Function()? invalidEmail,
    TResult? Function(String email)? sentCode,
    TResult? Function()? sentEmailFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidEmail() when validEmail != null:
        return validEmail(_that.email);
      case InvalidEmail() when invalidEmail != null:
        return invalidEmail();
      case SentCode() when sentCode != null:
        return sentCode(_that.email);
      case SentEmailFailure() when sentEmailFailure != null:
        return sentEmailFailure();
      case _:
        return null;
    }
  }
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
