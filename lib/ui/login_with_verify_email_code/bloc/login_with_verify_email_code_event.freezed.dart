// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_with_verify_email_code_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginWithVerifyEmailCodeEvent {
  String get email;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginWithVerifyEmailCodeEventCopyWith<LoginWithVerifyEmailCodeEvent>
      get copyWith => _$LoginWithVerifyEmailCodeEventCopyWithImpl<
              LoginWithVerifyEmailCodeEvent>(
          this as LoginWithVerifyEmailCodeEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginWithVerifyEmailCodeEvent &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeEvent(email: $email)';
  }
}

/// @nodoc
abstract mixin class $LoginWithVerifyEmailCodeEventCopyWith<$Res> {
  factory $LoginWithVerifyEmailCodeEventCopyWith(
          LoginWithVerifyEmailCodeEvent value,
          $Res Function(LoginWithVerifyEmailCodeEvent) _then) =
      _$LoginWithVerifyEmailCodeEventCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$LoginWithVerifyEmailCodeEventCopyWithImpl<$Res>
    implements $LoginWithVerifyEmailCodeEventCopyWith<$Res> {
  _$LoginWithVerifyEmailCodeEventCopyWithImpl(this._self, this._then);

  final LoginWithVerifyEmailCodeEvent _self;
  final $Res Function(LoginWithVerifyEmailCodeEvent) _then;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_self.copyWith(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [LoginWithVerifyEmailCodeEvent].
extension LoginWithVerifyEmailCodeEventPatterns
    on LoginWithVerifyEmailCodeEvent {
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
    TResult Function(Send value)? send,
    TResult Function(Verify value)? verify,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Send() when send != null:
        return send(_that);
      case Verify() when verify != null:
        return verify(_that);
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
    required TResult Function(Send value) send,
    required TResult Function(Verify value) verify,
  }) {
    final _that = this;
    switch (_that) {
      case Send():
        return send(_that);
      case Verify():
        return verify(_that);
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
    TResult? Function(Send value)? send,
    TResult? Function(Verify value)? verify,
  }) {
    final _that = this;
    switch (_that) {
      case Send() when send != null:
        return send(_that);
      case Verify() when verify != null:
        return verify(_that);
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
    TResult Function(String email)? send,
    TResult Function(String email, String pin)? verify,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Send() when send != null:
        return send(_that.email);
      case Verify() when verify != null:
        return verify(_that.email, _that.pin);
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
    required TResult Function(String email) send,
    required TResult Function(String email, String pin) verify,
  }) {
    final _that = this;
    switch (_that) {
      case Send():
        return send(_that.email);
      case Verify():
        return verify(_that.email, _that.pin);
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
    TResult? Function(String email)? send,
    TResult? Function(String email, String pin)? verify,
  }) {
    final _that = this;
    switch (_that) {
      case Send() when send != null:
        return send(_that.email);
      case Verify() when verify != null:
        return verify(_that.email, _that.pin);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Send implements LoginWithVerifyEmailCodeEvent {
  const Send({required this.email});

  @override
  final String email;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendCopyWith<Send> get copyWith =>
      _$SendCopyWithImpl<Send>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Send &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeEvent.send(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SendCopyWith<$Res>
    implements $LoginWithVerifyEmailCodeEventCopyWith<$Res> {
  factory $SendCopyWith(Send value, $Res Function(Send) _then) =
      _$SendCopyWithImpl;
  @override
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$SendCopyWithImpl<$Res> implements $SendCopyWith<$Res> {
  _$SendCopyWithImpl(this._self, this._then);

  final Send _self;
  final $Res Function(Send) _then;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(Send(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Verify implements LoginWithVerifyEmailCodeEvent {
  const Verify({required this.email, required this.pin});

  @override
  final String email;
  final String pin;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyCopyWith<Verify> get copyWith =>
      _$VerifyCopyWithImpl<Verify>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Verify &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.pin, pin) || other.pin == pin));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, pin);

  @override
  String toString() {
    return 'LoginWithVerifyEmailCodeEvent.verify(email: $email, pin: $pin)';
  }
}

/// @nodoc
abstract mixin class $VerifyCopyWith<$Res>
    implements $LoginWithVerifyEmailCodeEventCopyWith<$Res> {
  factory $VerifyCopyWith(Verify value, $Res Function(Verify) _then) =
      _$VerifyCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String pin});
}

/// @nodoc
class _$VerifyCopyWithImpl<$Res> implements $VerifyCopyWith<$Res> {
  _$VerifyCopyWithImpl(this._self, this._then);

  final Verify _self;
  final $Res Function(Verify) _then;

  /// Create a copy of LoginWithVerifyEmailCodeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? pin = null,
  }) {
    return _then(Verify(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      pin: null == pin
          ? _self.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
