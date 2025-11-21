// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apply_for_login_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApplyForLoginRequest {
  @JsonKey(name: 'device_info')
  String get deviceInfo;
  @JsonKey(name: 'code')
  String get code;

  /// Create a copy of ApplyForLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplyForLoginRequestCopyWith<ApplyForLoginRequest> get copyWith =>
      _$ApplyForLoginRequestCopyWithImpl<ApplyForLoginRequest>(
          this as ApplyForLoginRequest, _$identity);

  /// Serializes this ApplyForLoginRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApplyForLoginRequest &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceInfo, code);

  @override
  String toString() {
    return 'ApplyForLoginRequest(deviceInfo: $deviceInfo, code: $code)';
  }
}

/// @nodoc
abstract mixin class $ApplyForLoginRequestCopyWith<$Res> {
  factory $ApplyForLoginRequestCopyWith(ApplyForLoginRequest value,
          $Res Function(ApplyForLoginRequest) _then) =
      _$ApplyForLoginRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'device_info') String deviceInfo,
      @JsonKey(name: 'code') String code});
}

/// @nodoc
class _$ApplyForLoginRequestCopyWithImpl<$Res>
    implements $ApplyForLoginRequestCopyWith<$Res> {
  _$ApplyForLoginRequestCopyWithImpl(this._self, this._then);

  final ApplyForLoginRequest _self;
  final $Res Function(ApplyForLoginRequest) _then;

  /// Create a copy of ApplyForLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceInfo = null,
    Object? code = null,
  }) {
    return _then(_self.copyWith(
      deviceInfo: null == deviceInfo
          ? _self.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [ApplyForLoginRequest].
extension ApplyForLoginRequestPatterns on ApplyForLoginRequest {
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
    TResult Function(_ApplyForLoginRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest() when $default != null:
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
    TResult Function(_ApplyForLoginRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest():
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
    TResult? Function(_ApplyForLoginRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest() when $default != null:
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
    TResult Function(@JsonKey(name: 'device_info') String deviceInfo,
            @JsonKey(name: 'code') String code)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest() when $default != null:
        return $default(_that.deviceInfo, _that.code);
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
    TResult Function(@JsonKey(name: 'device_info') String deviceInfo,
            @JsonKey(name: 'code') String code)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest():
        return $default(_that.deviceInfo, _that.code);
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
    TResult? Function(@JsonKey(name: 'device_info') String deviceInfo,
            @JsonKey(name: 'code') String code)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ApplyForLoginRequest() when $default != null:
        return $default(_that.deviceInfo, _that.code);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ApplyForLoginRequest implements ApplyForLoginRequest {
  const _ApplyForLoginRequest(
      {@JsonKey(name: 'device_info') required this.deviceInfo,
      @JsonKey(name: 'code') required this.code});
  factory _ApplyForLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyForLoginRequestFromJson(json);

  @override
  @JsonKey(name: 'device_info')
  final String deviceInfo;
  @override
  @JsonKey(name: 'code')
  final String code;

  /// Create a copy of ApplyForLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ApplyForLoginRequestCopyWith<_ApplyForLoginRequest> get copyWith =>
      __$ApplyForLoginRequestCopyWithImpl<_ApplyForLoginRequest>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ApplyForLoginRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ApplyForLoginRequest &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceInfo, code);

  @override
  String toString() {
    return 'ApplyForLoginRequest(deviceInfo: $deviceInfo, code: $code)';
  }
}

/// @nodoc
abstract mixin class _$ApplyForLoginRequestCopyWith<$Res>
    implements $ApplyForLoginRequestCopyWith<$Res> {
  factory _$ApplyForLoginRequestCopyWith(_ApplyForLoginRequest value,
          $Res Function(_ApplyForLoginRequest) _then) =
      __$ApplyForLoginRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'device_info') String deviceInfo,
      @JsonKey(name: 'code') String code});
}

/// @nodoc
class __$ApplyForLoginRequestCopyWithImpl<$Res>
    implements _$ApplyForLoginRequestCopyWith<$Res> {
  __$ApplyForLoginRequestCopyWithImpl(this._self, this._then);

  final _ApplyForLoginRequest _self;
  final $Res Function(_ApplyForLoginRequest) _then;

  /// Create a copy of ApplyForLoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? deviceInfo = null,
    Object? code = null,
  }) {
    return _then(_ApplyForLoginRequest(
      deviceInfo: null == deviceInfo
          ? _self.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
