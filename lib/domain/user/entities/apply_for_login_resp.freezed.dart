// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apply_for_login_resp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApplyForLoginResp {
  @JsonKey(name: 'code')
  String? get code;
  @JsonKey(name: 'str_account_id')
  String? get accountId;

  /// Create a copy of ApplyForLoginResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplyForLoginRespCopyWith<ApplyForLoginResp> get copyWith =>
      _$ApplyForLoginRespCopyWithImpl<ApplyForLoginResp>(
          this as ApplyForLoginResp, _$identity);

  /// Serializes this ApplyForLoginResp to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApplyForLoginResp &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, accountId);

  @override
  String toString() {
    return 'ApplyForLoginResp(code: $code, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $ApplyForLoginRespCopyWith<$Res> {
  factory $ApplyForLoginRespCopyWith(
          ApplyForLoginResp value, $Res Function(ApplyForLoginResp) _then) =
      _$ApplyForLoginRespCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'code') String? code,
      @JsonKey(name: 'str_account_id') String? accountId});
}

/// @nodoc
class _$ApplyForLoginRespCopyWithImpl<$Res>
    implements $ApplyForLoginRespCopyWith<$Res> {
  _$ApplyForLoginRespCopyWithImpl(this._self, this._then);

  final ApplyForLoginResp _self;
  final $Res Function(ApplyForLoginResp) _then;

  /// Create a copy of ApplyForLoginResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_self.copyWith(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ApplyForLoginResp].
extension ApplyForLoginRespPatterns on ApplyForLoginResp {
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
    TResult Function(_ApplyForLoginResp value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp() when $default != null:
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
    TResult Function(_ApplyForLoginResp value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp():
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
    TResult? Function(_ApplyForLoginResp value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp() when $default != null:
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
    TResult Function(@JsonKey(name: 'code') String? code,
            @JsonKey(name: 'str_account_id') String? accountId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp() when $default != null:
        return $default(_that.code, _that.accountId);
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
    TResult Function(@JsonKey(name: 'code') String? code,
            @JsonKey(name: 'str_account_id') String? accountId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp():
        return $default(_that.code, _that.accountId);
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
    TResult? Function(@JsonKey(name: 'code') String? code,
            @JsonKey(name: 'str_account_id') String? accountId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginResp() when $default != null:
        return $default(_that.code, _that.accountId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ApplyForLoginResp implements ApplyForLoginResp {
  const _ApplyForLoginResp(
      {@JsonKey(name: 'code') this.code,
      @JsonKey(name: 'str_account_id') this.accountId});
  factory _ApplyForLoginResp.fromJson(Map<String, dynamic> json) =>
      _$ApplyForLoginRespFromJson(json);

  @override
  @JsonKey(name: 'code')
  final String? code;
  @override
  @JsonKey(name: 'str_account_id')
  final String? accountId;

  /// Create a copy of ApplyForLoginResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApplyForLoginRespCopyWith<_ApplyForLoginResp> get copyWith =>
      __$ApplyForLoginRespCopyWithImpl<_ApplyForLoginResp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ApplyForLoginRespToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ApplyForLoginResp &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, accountId);

  @override
  String toString() {
    return 'ApplyForLoginResp(code: $code, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$ApplyForLoginRespCopyWith<$Res>
    implements $ApplyForLoginRespCopyWith<$Res> {
  factory _$ApplyForLoginRespCopyWith(
          _ApplyForLoginResp value, $Res Function(_ApplyForLoginResp) _then) =
      __$ApplyForLoginRespCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'code') String? code,
      @JsonKey(name: 'str_account_id') String? accountId});
}

/// @nodoc
class __$ApplyForLoginRespCopyWithImpl<$Res>
    implements _$ApplyForLoginRespCopyWith<$Res> {
  __$ApplyForLoginRespCopyWithImpl(this._self, this._then);

  final _ApplyForLoginResp _self;
  final $Res Function(_ApplyForLoginResp) _then;

  /// Create a copy of ApplyForLoginResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_ApplyForLoginResp(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
