// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_app_grant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginAppGrant {
  @JsonKey(name: 'str_account_id')
  String? get accountId;
  @JsonKey(name: 'token')
  String? get token;
  @JsonKey(name: 'code')
  String? get code;
  @JsonKey(name: 'type')
  LoginAppGrantType? get type;

  /// Create a copy of LoginAppGrant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginAppGrantCopyWith<LoginAppGrant> get copyWith =>
      _$LoginAppGrantCopyWithImpl<LoginAppGrant>(
          this as LoginAppGrant, _$identity);

  /// Serializes this LoginAppGrant to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginAppGrant &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, token, code, type);

  @override
  String toString() {
    return 'LoginAppGrant(accountId: $accountId, token: $token, code: $code, type: $type)';
  }
}

/// @nodoc
abstract mixin class $LoginAppGrantCopyWith<$Res> {
  factory $LoginAppGrantCopyWith(
          LoginAppGrant value, $Res Function(LoginAppGrant) _then) =
      _$LoginAppGrantCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'str_account_id') String? accountId,
      @JsonKey(name: 'token') String? token,
      @JsonKey(name: 'code') String? code,
      @JsonKey(name: 'type') LoginAppGrantType? type});
}

/// @nodoc
class _$LoginAppGrantCopyWithImpl<$Res>
    implements $LoginAppGrantCopyWith<$Res> {
  _$LoginAppGrantCopyWithImpl(this._self, this._then);

  final LoginAppGrant _self;
  final $Res Function(LoginAppGrant) _then;

  /// Create a copy of LoginAppGrant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? token = freezed,
    Object? code = freezed,
    Object? type = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as LoginAppGrantType?,
    ));
  }
}

/// Adds pattern-matching-related methods to [LoginAppGrant].
extension LoginAppGrantPatterns on LoginAppGrant {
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
    TResult Function(_LoginAppGrant value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant() when $default != null:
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
    TResult Function(_LoginAppGrant value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant():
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
    TResult? Function(_LoginAppGrant value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant() when $default != null:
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
    TResult Function(
            @JsonKey(name: 'str_account_id') String? accountId,
            @JsonKey(name: 'token') String? token,
            @JsonKey(name: 'code') String? code,
            @JsonKey(name: 'type') LoginAppGrantType? type)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant() when $default != null:
        return $default(_that.accountId, _that.token, _that.code, _that.type);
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
    TResult Function(
            @JsonKey(name: 'str_account_id') String? accountId,
            @JsonKey(name: 'token') String? token,
            @JsonKey(name: 'code') String? code,
            @JsonKey(name: 'type') LoginAppGrantType? type)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant():
        return $default(_that.accountId, _that.token, _that.code, _that.type);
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
    TResult? Function(
            @JsonKey(name: 'str_account_id') String? accountId,
            @JsonKey(name: 'token') String? token,
            @JsonKey(name: 'code') String? code,
            @JsonKey(name: 'type') LoginAppGrantType? type)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginAppGrant() when $default != null:
        return $default(_that.accountId, _that.token, _that.code, _that.type);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LoginAppGrant implements LoginAppGrant {
  const _LoginAppGrant(
      {@JsonKey(name: 'str_account_id') this.accountId,
      @JsonKey(name: 'token') this.token,
      @JsonKey(name: 'code') this.code,
      @JsonKey(name: 'type') this.type});
  factory _LoginAppGrant.fromJson(Map<String, dynamic> json) =>
      _$LoginAppGrantFromJson(json);

  @override
  @JsonKey(name: 'str_account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'token')
  final String? token;
  @override
  @JsonKey(name: 'code')
  final String? code;
  @override
  @JsonKey(name: 'type')
  final LoginAppGrantType? type;

  /// Create a copy of LoginAppGrant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoginAppGrantCopyWith<_LoginAppGrant> get copyWith =>
      __$LoginAppGrantCopyWithImpl<_LoginAppGrant>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LoginAppGrantToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoginAppGrant &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, token, code, type);

  @override
  String toString() {
    return 'LoginAppGrant(accountId: $accountId, token: $token, code: $code, type: $type)';
  }
}

/// @nodoc
abstract mixin class _$LoginAppGrantCopyWith<$Res>
    implements $LoginAppGrantCopyWith<$Res> {
  factory _$LoginAppGrantCopyWith(
          _LoginAppGrant value, $Res Function(_LoginAppGrant) _then) =
      __$LoginAppGrantCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'str_account_id') String? accountId,
      @JsonKey(name: 'token') String? token,
      @JsonKey(name: 'code') String? code,
      @JsonKey(name: 'type') LoginAppGrantType? type});
}

/// @nodoc
class __$LoginAppGrantCopyWithImpl<$Res>
    implements _$LoginAppGrantCopyWith<$Res> {
  __$LoginAppGrantCopyWithImpl(this._self, this._then);

  final _LoginAppGrant _self;
  final $Res Function(_LoginAppGrant) _then;

  /// Create a copy of LoginAppGrant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? token = freezed,
    Object? code = freezed,
    Object? type = freezed,
  }) {
    return _then(_LoginAppGrant(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as LoginAppGrantType?,
    ));
  }
}

// dart format on
