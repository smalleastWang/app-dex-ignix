// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_status_resp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QrStatusResp {
// 0-待扫码, 1-已扫码待确认, 2-已确认, 3-已拒绝，4-过期。status为0，web持续轮询；status为1，app持续轮询
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'token')
  QrTokenResp? get token;
  @JsonKey(name: 'device')
  String? get device;
  @JsonKey(name: 'ip')
  String? get ip;

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QrStatusRespCopyWith<QrStatusResp> get copyWith =>
      _$QrStatusRespCopyWithImpl<QrStatusResp>(
          this as QrStatusResp, _$identity);

  /// Serializes this QrStatusResp to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QrStatusResp &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.ip, ip) || other.ip == ip));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, token, device, ip);

  @override
  String toString() {
    return 'QrStatusResp(status: $status, token: $token, device: $device, ip: $ip)';
  }
}

/// @nodoc
abstract mixin class $QrStatusRespCopyWith<$Res> {
  factory $QrStatusRespCopyWith(
          QrStatusResp value, $Res Function(QrStatusResp) _then) =
      _$QrStatusRespCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'status') int? status,
      @JsonKey(name: 'token') QrTokenResp? token,
      @JsonKey(name: 'device') String? device,
      @JsonKey(name: 'ip') String? ip});

  $QrTokenRespCopyWith<$Res>? get token;
}

/// @nodoc
class _$QrStatusRespCopyWithImpl<$Res> implements $QrStatusRespCopyWith<$Res> {
  _$QrStatusRespCopyWithImpl(this._self, this._then);

  final QrStatusResp _self;
  final $Res Function(QrStatusResp) _then;

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? token = freezed,
    Object? device = freezed,
    Object? ip = freezed,
  }) {
    return _then(_self.copyWith(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as QrTokenResp?,
      device: freezed == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String?,
      ip: freezed == ip
          ? _self.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QrTokenRespCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $QrTokenRespCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }
}

/// Adds pattern-matching-related methods to [QrStatusResp].
extension QrStatusRespPatterns on QrStatusResp {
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
    TResult Function(_QrStatusResp value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp() when $default != null:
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
    TResult Function(_QrStatusResp value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp():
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
    TResult? Function(_QrStatusResp value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp() when $default != null:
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
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'token') QrTokenResp? token,
            @JsonKey(name: 'device') String? device,
            @JsonKey(name: 'ip') String? ip)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp() when $default != null:
        return $default(_that.status, _that.token, _that.device, _that.ip);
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
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'token') QrTokenResp? token,
            @JsonKey(name: 'device') String? device,
            @JsonKey(name: 'ip') String? ip)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp():
        return $default(_that.status, _that.token, _that.device, _that.ip);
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
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'token') QrTokenResp? token,
            @JsonKey(name: 'device') String? device,
            @JsonKey(name: 'ip') String? ip)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrStatusResp() when $default != null:
        return $default(_that.status, _that.token, _that.device, _that.ip);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QrStatusResp implements QrStatusResp {
  const _QrStatusResp(
      {@JsonKey(name: 'status') this.status,
      @JsonKey(name: 'token') this.token,
      @JsonKey(name: 'device') this.device,
      @JsonKey(name: 'ip') this.ip});
  factory _QrStatusResp.fromJson(Map<String, dynamic> json) =>
      _$QrStatusRespFromJson(json);

// 0-待扫码, 1-已扫码待确认, 2-已确认, 3-已拒绝，4-过期。status为0，web持续轮询；status为1，app持续轮询
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'token')
  final QrTokenResp? token;
  @override
  @JsonKey(name: 'device')
  final String? device;
  @override
  @JsonKey(name: 'ip')
  final String? ip;

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QrStatusRespCopyWith<_QrStatusResp> get copyWith =>
      __$QrStatusRespCopyWithImpl<_QrStatusResp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QrStatusRespToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QrStatusResp &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.ip, ip) || other.ip == ip));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, token, device, ip);

  @override
  String toString() {
    return 'QrStatusResp(status: $status, token: $token, device: $device, ip: $ip)';
  }
}

/// @nodoc
abstract mixin class _$QrStatusRespCopyWith<$Res>
    implements $QrStatusRespCopyWith<$Res> {
  factory _$QrStatusRespCopyWith(
          _QrStatusResp value, $Res Function(_QrStatusResp) _then) =
      __$QrStatusRespCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'status') int? status,
      @JsonKey(name: 'token') QrTokenResp? token,
      @JsonKey(name: 'device') String? device,
      @JsonKey(name: 'ip') String? ip});

  @override
  $QrTokenRespCopyWith<$Res>? get token;
}

/// @nodoc
class __$QrStatusRespCopyWithImpl<$Res>
    implements _$QrStatusRespCopyWith<$Res> {
  __$QrStatusRespCopyWithImpl(this._self, this._then);

  final _QrStatusResp _self;
  final $Res Function(_QrStatusResp) _then;

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = freezed,
    Object? token = freezed,
    Object? device = freezed,
    Object? ip = freezed,
  }) {
    return _then(_QrStatusResp(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as QrTokenResp?,
      device: freezed == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String?,
      ip: freezed == ip
          ? _self.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of QrStatusResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QrTokenRespCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $QrTokenRespCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }
}

/// @nodoc
mixin _$QrTokenResp {
  @JsonKey(name: 'access_token')
  String? get accessToken;
  @JsonKey(name: 'refresh_token')
  String? get refreshToken;
  @JsonKey(name: 'expires_in')
  int? get expiresIn;
  @JsonKey(name: 'token_type')
  String? get tokenType;

  /// Create a copy of QrTokenResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QrTokenRespCopyWith<QrTokenResp> get copyWith =>
      _$QrTokenRespCopyWithImpl<QrTokenResp>(this as QrTokenResp, _$identity);

  /// Serializes this QrTokenResp to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QrTokenResp &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, expiresIn, tokenType);

  @override
  String toString() {
    return 'QrTokenResp(accessToken: $accessToken, refreshToken: $refreshToken, expiresIn: $expiresIn, tokenType: $tokenType)';
  }
}

/// @nodoc
abstract mixin class $QrTokenRespCopyWith<$Res> {
  factory $QrTokenRespCopyWith(
          QrTokenResp value, $Res Function(QrTokenResp) _then) =
      _$QrTokenRespCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String? accessToken,
      @JsonKey(name: 'refresh_token') String? refreshToken,
      @JsonKey(name: 'expires_in') int? expiresIn,
      @JsonKey(name: 'token_type') String? tokenType});
}

/// @nodoc
class _$QrTokenRespCopyWithImpl<$Res> implements $QrTokenRespCopyWith<$Res> {
  _$QrTokenRespCopyWithImpl(this._self, this._then);

  final QrTokenResp _self;
  final $Res Function(QrTokenResp) _then;

  /// Create a copy of QrTokenResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? expiresIn = freezed,
    Object? tokenType = freezed,
  }) {
    return _then(_self.copyWith(
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresIn: freezed == expiresIn
          ? _self.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int?,
      tokenType: freezed == tokenType
          ? _self.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [QrTokenResp].
extension QrTokenRespPatterns on QrTokenResp {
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
    TResult Function(_QrTokenResp value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp() when $default != null:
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
    TResult Function(_QrTokenResp value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp():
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
    TResult? Function(_QrTokenResp value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp() when $default != null:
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
            @JsonKey(name: 'access_token') String? accessToken,
            @JsonKey(name: 'refresh_token') String? refreshToken,
            @JsonKey(name: 'expires_in') int? expiresIn,
            @JsonKey(name: 'token_type') String? tokenType)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.expiresIn,
            _that.tokenType);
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
            @JsonKey(name: 'access_token') String? accessToken,
            @JsonKey(name: 'refresh_token') String? refreshToken,
            @JsonKey(name: 'expires_in') int? expiresIn,
            @JsonKey(name: 'token_type') String? tokenType)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp():
        return $default(_that.accessToken, _that.refreshToken, _that.expiresIn,
            _that.tokenType);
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
            @JsonKey(name: 'access_token') String? accessToken,
            @JsonKey(name: 'refresh_token') String? refreshToken,
            @JsonKey(name: 'expires_in') int? expiresIn,
            @JsonKey(name: 'token_type') String? tokenType)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _QrTokenResp() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.expiresIn,
            _that.tokenType);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _QrTokenResp implements QrTokenResp {
  const _QrTokenResp(
      {@JsonKey(name: 'access_token') this.accessToken,
      @JsonKey(name: 'refresh_token') this.refreshToken,
      @JsonKey(name: 'expires_in') this.expiresIn,
      @JsonKey(name: 'token_type') this.tokenType});
  factory _QrTokenResp.fromJson(Map<String, dynamic> json) =>
      _$QrTokenRespFromJson(json);

  @override
  @JsonKey(name: 'access_token')
  final String? accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;
  @override
  @JsonKey(name: 'expires_in')
  final int? expiresIn;
  @override
  @JsonKey(name: 'token_type')
  final String? tokenType;

  /// Create a copy of QrTokenResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$QrTokenRespCopyWith<_QrTokenResp> get copyWith =>
      __$QrTokenRespCopyWithImpl<_QrTokenResp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$QrTokenRespToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _QrTokenResp &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, expiresIn, tokenType);

  @override
  String toString() {
    return 'QrTokenResp(accessToken: $accessToken, refreshToken: $refreshToken, expiresIn: $expiresIn, tokenType: $tokenType)';
  }
}

/// @nodoc
abstract mixin class _$QrTokenRespCopyWith<$Res>
    implements $QrTokenRespCopyWith<$Res> {
  factory _$QrTokenRespCopyWith(
          _QrTokenResp value, $Res Function(_QrTokenResp) _then) =
      __$QrTokenRespCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String? accessToken,
      @JsonKey(name: 'refresh_token') String? refreshToken,
      @JsonKey(name: 'expires_in') int? expiresIn,
      @JsonKey(name: 'token_type') String? tokenType});
}

/// @nodoc
class __$QrTokenRespCopyWithImpl<$Res> implements _$QrTokenRespCopyWith<$Res> {
  __$QrTokenRespCopyWithImpl(this._self, this._then);

  final _QrTokenResp _self;
  final $Res Function(_QrTokenResp) _then;

  /// Create a copy of QrTokenResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? expiresIn = freezed,
    Object? tokenType = freezed,
  }) {
    return _then(_QrTokenResp(
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresIn: freezed == expiresIn
          ? _self.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int?,
      tokenType: freezed == tokenType
          ? _self.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
