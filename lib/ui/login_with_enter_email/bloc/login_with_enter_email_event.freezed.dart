// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_with_enter_email_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginWithEnterEmailEvent {
  String get email;

  /// Create a copy of LoginWithEnterEmailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginWithEnterEmailEventCopyWith<LoginWithEnterEmailEvent> get copyWith =>
      _$LoginWithEnterEmailEventCopyWithImpl<LoginWithEnterEmailEvent>(
          this as LoginWithEnterEmailEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginWithEnterEmailEvent &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithEnterEmailEvent(email: $email)';
  }
}

/// @nodoc
abstract mixin class $LoginWithEnterEmailEventCopyWith<$Res> {
  factory $LoginWithEnterEmailEventCopyWith(LoginWithEnterEmailEvent value,
          $Res Function(LoginWithEnterEmailEvent) _then) =
      _$LoginWithEnterEmailEventCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$LoginWithEnterEmailEventCopyWithImpl<$Res>
    implements $LoginWithEnterEmailEventCopyWith<$Res> {
  _$LoginWithEnterEmailEventCopyWithImpl(this._self, this._then);

  final LoginWithEnterEmailEvent _self;
  final $Res Function(LoginWithEnterEmailEvent) _then;

  /// Create a copy of LoginWithEnterEmailEvent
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

/// Adds pattern-matching-related methods to [LoginWithEnterEmailEvent].
extension LoginWithEnterEmailEventPatterns on LoginWithEnterEmailEvent {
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
    TResult Function(Check value)? check,
    TResult Function(Send value)? send,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Check() when check != null:
        return check(_that);
      case Send() when send != null:
        return send(_that);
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
    required TResult Function(Check value) check,
    required TResult Function(Send value) send,
  }) {
    final _that = this;
    switch (_that) {
      case Check():
        return check(_that);
      case Send():
        return send(_that);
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
    TResult? Function(Check value)? check,
    TResult? Function(Send value)? send,
  }) {
    final _that = this;
    switch (_that) {
      case Check() when check != null:
        return check(_that);
      case Send() when send != null:
        return send(_that);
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
    TResult Function(String email)? check,
    TResult Function(String email)? send,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Check() when check != null:
        return check(_that.email);
      case Send() when send != null:
        return send(_that.email);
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
    required TResult Function(String email) check,
    required TResult Function(String email) send,
  }) {
    final _that = this;
    switch (_that) {
      case Check():
        return check(_that.email);
      case Send():
        return send(_that.email);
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
    TResult? Function(String email)? check,
    TResult? Function(String email)? send,
  }) {
    final _that = this;
    switch (_that) {
      case Check() when check != null:
        return check(_that.email);
      case Send() when send != null:
        return send(_that.email);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Check implements LoginWithEnterEmailEvent {
  const Check({required this.email});

  @override
  final String email;

  /// Create a copy of LoginWithEnterEmailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckCopyWith<Check> get copyWith =>
      _$CheckCopyWithImpl<Check>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Check &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'LoginWithEnterEmailEvent.check(email: $email)';
  }
}

/// @nodoc
abstract mixin class $CheckCopyWith<$Res>
    implements $LoginWithEnterEmailEventCopyWith<$Res> {
  factory $CheckCopyWith(Check value, $Res Function(Check) _then) =
      _$CheckCopyWithImpl;
  @override
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$CheckCopyWithImpl<$Res> implements $CheckCopyWith<$Res> {
  _$CheckCopyWithImpl(this._self, this._then);

  final Check _self;
  final $Res Function(Check) _then;

  /// Create a copy of LoginWithEnterEmailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(Check(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Send implements LoginWithEnterEmailEvent {
  const Send({required this.email});

  @override
  final String email;

  /// Create a copy of LoginWithEnterEmailEvent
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
    return 'LoginWithEnterEmailEvent.send(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SendCopyWith<$Res>
    implements $LoginWithEnterEmailEventCopyWith<$Res> {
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

  /// Create a copy of LoginWithEnterEmailEvent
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

// dart format on
