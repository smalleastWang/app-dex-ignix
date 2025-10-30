// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nonce_login_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NonceLoginRequest {
  @JsonKey(name: 'address')
  String get address;
  @JsonKey(name: 'signature')
  String get signature;

  /// Create a copy of NonceLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NonceLoginRequestCopyWith<NonceLoginRequest> get copyWith =>
      _$NonceLoginRequestCopyWithImpl<NonceLoginRequest>(
          this as NonceLoginRequest, _$identity);

  /// Serializes this NonceLoginRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NonceLoginRequest &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.signature, signature) ||
                other.signature == signature));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, address, signature);

  @override
  String toString() {
    return 'NonceLoginRequest(address: $address, signature: $signature)';
  }
}

/// @nodoc
abstract mixin class $NonceLoginRequestCopyWith<$Res> {
  factory $NonceLoginRequestCopyWith(
          NonceLoginRequest value, $Res Function(NonceLoginRequest) _then) =
      _$NonceLoginRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String address,
      @JsonKey(name: 'signature') String signature});
}

/// @nodoc
class _$NonceLoginRequestCopyWithImpl<$Res>
    implements $NonceLoginRequestCopyWith<$Res> {
  _$NonceLoginRequestCopyWithImpl(this._self, this._then);

  final NonceLoginRequest _self;
  final $Res Function(NonceLoginRequest) _then;

  /// Create a copy of NonceLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address = null,
    Object? signature = null,
  }) {
    return _then(_self.copyWith(
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      signature: null == signature
          ? _self.signature
          : signature // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [NonceLoginRequest].
extension NonceLoginRequestPatterns on NonceLoginRequest {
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
    TResult Function(_NonceLoginRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest() when $default != null:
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
    TResult Function(_NonceLoginRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest():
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
    TResult? Function(_NonceLoginRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest() when $default != null:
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
    TResult Function(@JsonKey(name: 'address') String address,
            @JsonKey(name: 'signature') String signature)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest() when $default != null:
        return $default(_that.address, _that.signature);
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
    TResult Function(@JsonKey(name: 'address') String address,
            @JsonKey(name: 'signature') String signature)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest():
        return $default(_that.address, _that.signature);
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
    TResult? Function(@JsonKey(name: 'address') String address,
            @JsonKey(name: 'signature') String signature)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NonceLoginRequest() when $default != null:
        return $default(_that.address, _that.signature);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NonceLoginRequest implements NonceLoginRequest {
  const _NonceLoginRequest(
      {@JsonKey(name: 'address') required this.address,
      @JsonKey(name: 'signature') required this.signature});
  factory _NonceLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$NonceLoginRequestFromJson(json);

  @override
  @JsonKey(name: 'address')
  final String address;
  @override
  @JsonKey(name: 'signature')
  final String signature;

  /// Create a copy of NonceLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NonceLoginRequestCopyWith<_NonceLoginRequest> get copyWith =>
      __$NonceLoginRequestCopyWithImpl<_NonceLoginRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NonceLoginRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NonceLoginRequest &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.signature, signature) ||
                other.signature == signature));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, address, signature);

  @override
  String toString() {
    return 'NonceLoginRequest(address: $address, signature: $signature)';
  }
}

/// @nodoc
abstract mixin class _$NonceLoginRequestCopyWith<$Res>
    implements $NonceLoginRequestCopyWith<$Res> {
  factory _$NonceLoginRequestCopyWith(
          _NonceLoginRequest value, $Res Function(_NonceLoginRequest) _then) =
      __$NonceLoginRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String address,
      @JsonKey(name: 'signature') String signature});
}

/// @nodoc
class __$NonceLoginRequestCopyWithImpl<$Res>
    implements _$NonceLoginRequestCopyWith<$Res> {
  __$NonceLoginRequestCopyWithImpl(this._self, this._then);

  final _NonceLoginRequest _self;
  final $Res Function(_NonceLoginRequest) _then;

  /// Create a copy of NonceLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address = null,
    Object? signature = null,
  }) {
    return _then(_NonceLoginRequest(
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      signature: null == signature
          ? _self.signature
          : signature // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
