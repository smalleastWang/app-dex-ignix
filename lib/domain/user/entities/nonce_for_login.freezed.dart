// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nonce_for_login.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NonceForLogin {
  @JsonKey(name: 'nonce')
  String? get nonce;

  /// Create a copy of NonceForLogin
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NonceForLoginCopyWith<NonceForLogin> get copyWith =>
      _$NonceForLoginCopyWithImpl<NonceForLogin>(
          this as NonceForLogin, _$identity);

  /// Serializes this NonceForLogin to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NonceForLogin &&
            (identical(other.nonce, nonce) || other.nonce == nonce));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, nonce);

  @override
  String toString() {
    return 'NonceForLogin(nonce: $nonce)';
  }
}

/// @nodoc
abstract mixin class $NonceForLoginCopyWith<$Res> {
  factory $NonceForLoginCopyWith(
          NonceForLogin value, $Res Function(NonceForLogin) _then) =
      _$NonceForLoginCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'nonce') String? nonce});
}

/// @nodoc
class _$NonceForLoginCopyWithImpl<$Res>
    implements $NonceForLoginCopyWith<$Res> {
  _$NonceForLoginCopyWithImpl(this._self, this._then);

  final NonceForLogin _self;
  final $Res Function(NonceForLogin) _then;

  /// Create a copy of NonceForLogin
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nonce = freezed,
  }) {
    return _then(_self.copyWith(
      nonce: freezed == nonce
          ? _self.nonce
          : nonce // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [NonceForLogin].
extension NonceForLoginPatterns on NonceForLogin {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NonceForLogin value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_NonceForLogin value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NonceForLogin value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'nonce') String? nonce)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin() when $default != null:
        return $default(_that.nonce);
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
  TResult when<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'nonce') String? nonce) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin():
        return $default(_that.nonce);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(@JsonKey(name: 'nonce') String? nonce)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceForLogin() when $default != null:
        return $default(_that.nonce);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NonceForLogin implements NonceForLogin {
  const _NonceForLogin({@JsonKey(name: 'nonce') this.nonce});
  factory _NonceForLogin.fromJson(Map<String, dynamic> json) =>
      _$NonceForLoginFromJson(json);

  @override
  @JsonKey(name: 'nonce')
  final String? nonce;

  /// Create a copy of NonceForLogin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NonceForLoginCopyWith<_NonceForLogin> get copyWith =>
      __$NonceForLoginCopyWithImpl<_NonceForLogin>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NonceForLoginToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NonceForLogin &&
            (identical(other.nonce, nonce) || other.nonce == nonce));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, nonce);

  @override
  String toString() {
    return 'NonceForLogin(nonce: $nonce)';
  }
}

/// @nodoc
abstract mixin class _$NonceForLoginCopyWith<$Res>
    implements $NonceForLoginCopyWith<$Res> {
  factory _$NonceForLoginCopyWith(
          _NonceForLogin value, $Res Function(_NonceForLogin) _then) =
      __$NonceForLoginCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'nonce') String? nonce});
}

/// @nodoc
class __$NonceForLoginCopyWithImpl<$Res>
    implements _$NonceForLoginCopyWith<$Res> {
  __$NonceForLoginCopyWithImpl(this._self, this._then);

  final _NonceForLogin _self;
  final $Res Function(_NonceForLogin) _then;

  /// Create a copy of NonceForLogin
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? nonce = freezed,
  }) {
    return _then(_NonceForLogin(
      nonce: freezed == nonce
          ? _self.nonce
          : nonce // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
