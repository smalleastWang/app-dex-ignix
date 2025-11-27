// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountInfo {
// @JsonKey(name: 'account_id') String? accountId,
  @JsonKey(name: 'address')
  String? get address;
  @JsonKey(name: 'agr_state')
  bool? get agrState;
  @JsonKey(name: 'email')
  String? get email; // @JsonKey(name: 'referral_code') String? referralCode,
  @JsonKey(name: 'sign_up_type')
  String? get signUpType;
  @JsonKey(name: 'invite_code')
  String? get inviteCode; // @JsonKey(name: 'user_name') String? userName,
  @JsonKey(name: 'register_type')
  String? get registerType;
  @JsonKey(name: 'can_survey')
  bool? get canSurvey;
  @JsonKey(name: 'nickname')
  String? get nickname;
  @JsonKey(name: 'third_party')
  ThirdParty? get thirdParty;

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountInfoCopyWith<AccountInfo> get copyWith =>
      _$AccountInfoCopyWithImpl<AccountInfo>(this as AccountInfo, _$identity);

  /// Serializes this AccountInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountInfo &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.agrState, agrState) ||
                other.agrState == agrState) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.inviteCode, inviteCode) ||
                other.inviteCode == inviteCode) &&
            (identical(other.registerType, registerType) ||
                other.registerType == registerType) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.thirdParty, thirdParty) ||
                other.thirdParty == thirdParty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, address, agrState, email,
      signUpType, inviteCode, registerType, canSurvey, nickname, thirdParty);

  @override
  String toString() {
    return 'AccountInfo(address: $address, agrState: $agrState, email: $email, signUpType: $signUpType, inviteCode: $inviteCode, registerType: $registerType, canSurvey: $canSurvey, nickname: $nickname, thirdParty: $thirdParty)';
  }
}

/// @nodoc
abstract mixin class $AccountInfoCopyWith<$Res> {
  factory $AccountInfoCopyWith(
          AccountInfo value, $Res Function(AccountInfo) _then) =
      _$AccountInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String? address,
      @JsonKey(name: 'agr_state') bool? agrState,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'invite_code') String? inviteCode,
      @JsonKey(name: 'register_type') String? registerType,
      @JsonKey(name: 'can_survey') bool? canSurvey,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'third_party') ThirdParty? thirdParty});

  $ThirdPartyCopyWith<$Res>? get thirdParty;
}

/// @nodoc
class _$AccountInfoCopyWithImpl<$Res> implements $AccountInfoCopyWith<$Res> {
  _$AccountInfoCopyWithImpl(this._self, this._then);

  final AccountInfo _self;
  final $Res Function(AccountInfo) _then;

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address = freezed,
    Object? agrState = freezed,
    Object? email = freezed,
    Object? signUpType = freezed,
    Object? inviteCode = freezed,
    Object? registerType = freezed,
    Object? canSurvey = freezed,
    Object? nickname = freezed,
    Object? thirdParty = freezed,
  }) {
    return _then(_self.copyWith(
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      agrState: freezed == agrState
          ? _self.agrState
          : agrState // ignore: cast_nullable_to_non_nullable
              as bool?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteCode: freezed == inviteCode
          ? _self.inviteCode
          : inviteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      registerType: freezed == registerType
          ? _self.registerType
          : registerType // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      thirdParty: freezed == thirdParty
          ? _self.thirdParty
          : thirdParty // ignore: cast_nullable_to_non_nullable
              as ThirdParty?,
    ));
  }

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ThirdPartyCopyWith<$Res>? get thirdParty {
    if (_self.thirdParty == null) {
      return null;
    }

    return $ThirdPartyCopyWith<$Res>(_self.thirdParty!, (value) {
      return _then(_self.copyWith(thirdParty: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AccountInfo].
extension AccountInfoPatterns on AccountInfo {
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
    TResult Function(_AccountInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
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
    TResult Function(_AccountInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo():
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
    TResult? Function(_AccountInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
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
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'register_type') String? registerType,
            @JsonKey(name: 'can_survey') bool? canSurvey,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'third_party') ThirdParty? thirdParty)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
        return $default(
            _that.address,
            _that.agrState,
            _that.email,
            _that.signUpType,
            _that.inviteCode,
            _that.registerType,
            _that.canSurvey,
            _that.nickname,
            _that.thirdParty);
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
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'register_type') String? registerType,
            @JsonKey(name: 'can_survey') bool? canSurvey,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'third_party') ThirdParty? thirdParty)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo():
        return $default(
            _that.address,
            _that.agrState,
            _that.email,
            _that.signUpType,
            _that.inviteCode,
            _that.registerType,
            _that.canSurvey,
            _that.nickname,
            _that.thirdParty);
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
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'register_type') String? registerType,
            @JsonKey(name: 'can_survey') bool? canSurvey,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'third_party') ThirdParty? thirdParty)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
        return $default(
            _that.address,
            _that.agrState,
            _that.email,
            _that.signUpType,
            _that.inviteCode,
            _that.registerType,
            _that.canSurvey,
            _that.nickname,
            _that.thirdParty);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AccountInfo implements AccountInfo {
  const _AccountInfo(
      {@JsonKey(name: 'address') this.address,
      @JsonKey(name: 'agr_state') this.agrState,
      @JsonKey(name: 'email') this.email,
      @JsonKey(name: 'sign_up_type') this.signUpType,
      @JsonKey(name: 'invite_code') this.inviteCode,
      @JsonKey(name: 'register_type') this.registerType,
      @JsonKey(name: 'can_survey') this.canSurvey,
      @JsonKey(name: 'nickname') this.nickname,
      @JsonKey(name: 'third_party') this.thirdParty});
  factory _AccountInfo.fromJson(Map<String, dynamic> json) =>
      _$AccountInfoFromJson(json);

// @JsonKey(name: 'account_id') String? accountId,
  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'agr_state')
  final bool? agrState;
  @override
  @JsonKey(name: 'email')
  final String? email;
// @JsonKey(name: 'referral_code') String? referralCode,
  @override
  @JsonKey(name: 'sign_up_type')
  final String? signUpType;
  @override
  @JsonKey(name: 'invite_code')
  final String? inviteCode;
// @JsonKey(name: 'user_name') String? userName,
  @override
  @JsonKey(name: 'register_type')
  final String? registerType;
  @override
  @JsonKey(name: 'can_survey')
  final bool? canSurvey;
  @override
  @JsonKey(name: 'nickname')
  final String? nickname;
  @override
  @JsonKey(name: 'third_party')
  final ThirdParty? thirdParty;

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AccountInfoCopyWith<_AccountInfo> get copyWith =>
      __$AccountInfoCopyWithImpl<_AccountInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AccountInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AccountInfo &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.agrState, agrState) ||
                other.agrState == agrState) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.inviteCode, inviteCode) ||
                other.inviteCode == inviteCode) &&
            (identical(other.registerType, registerType) ||
                other.registerType == registerType) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.thirdParty, thirdParty) ||
                other.thirdParty == thirdParty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, address, agrState, email,
      signUpType, inviteCode, registerType, canSurvey, nickname, thirdParty);

  @override
  String toString() {
    return 'AccountInfo(address: $address, agrState: $agrState, email: $email, signUpType: $signUpType, inviteCode: $inviteCode, registerType: $registerType, canSurvey: $canSurvey, nickname: $nickname, thirdParty: $thirdParty)';
  }
}

/// @nodoc
abstract mixin class _$AccountInfoCopyWith<$Res>
    implements $AccountInfoCopyWith<$Res> {
  factory _$AccountInfoCopyWith(
          _AccountInfo value, $Res Function(_AccountInfo) _then) =
      __$AccountInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String? address,
      @JsonKey(name: 'agr_state') bool? agrState,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'invite_code') String? inviteCode,
      @JsonKey(name: 'register_type') String? registerType,
      @JsonKey(name: 'can_survey') bool? canSurvey,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'third_party') ThirdParty? thirdParty});

  @override
  $ThirdPartyCopyWith<$Res>? get thirdParty;
}

/// @nodoc
class __$AccountInfoCopyWithImpl<$Res> implements _$AccountInfoCopyWith<$Res> {
  __$AccountInfoCopyWithImpl(this._self, this._then);

  final _AccountInfo _self;
  final $Res Function(_AccountInfo) _then;

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address = freezed,
    Object? agrState = freezed,
    Object? email = freezed,
    Object? signUpType = freezed,
    Object? inviteCode = freezed,
    Object? registerType = freezed,
    Object? canSurvey = freezed,
    Object? nickname = freezed,
    Object? thirdParty = freezed,
  }) {
    return _then(_AccountInfo(
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      agrState: freezed == agrState
          ? _self.agrState
          : agrState // ignore: cast_nullable_to_non_nullable
              as bool?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteCode: freezed == inviteCode
          ? _self.inviteCode
          : inviteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      registerType: freezed == registerType
          ? _self.registerType
          : registerType // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      thirdParty: freezed == thirdParty
          ? _self.thirdParty
          : thirdParty // ignore: cast_nullable_to_non_nullable
              as ThirdParty?,
    ));
  }

  /// Create a copy of AccountInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ThirdPartyCopyWith<$Res>? get thirdParty {
    if (_self.thirdParty == null) {
      return null;
    }

    return $ThirdPartyCopyWith<$Res>(_self.thirdParty!, (value) {
      return _then(_self.copyWith(thirdParty: value));
    });
  }
}

/// @nodoc
mixin _$ThirdParty {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'referral_code')
  String? get referralCode;
  @JsonKey(name: 'sign_up_type')
  String? get signUpType;
  @JsonKey(name: 'can_survey')
  bool? get canSurvey;

  /// Create a copy of ThirdParty
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ThirdPartyCopyWith<ThirdParty> get copyWith =>
      _$ThirdPartyCopyWithImpl<ThirdParty>(this as ThirdParty, _$identity);

  /// Serializes this ThirdParty to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThirdParty &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, accountId, userName, referralCode, signUpType, canSurvey);

  @override
  String toString() {
    return 'ThirdParty(accountId: $accountId, userName: $userName, referralCode: $referralCode, signUpType: $signUpType, canSurvey: $canSurvey)';
  }
}

/// @nodoc
abstract mixin class $ThirdPartyCopyWith<$Res> {
  factory $ThirdPartyCopyWith(
          ThirdParty value, $Res Function(ThirdParty) _then) =
      _$ThirdPartyCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'can_survey') bool? canSurvey});
}

/// @nodoc
class _$ThirdPartyCopyWithImpl<$Res> implements $ThirdPartyCopyWith<$Res> {
  _$ThirdPartyCopyWithImpl(this._self, this._then);

  final ThirdParty _self;
  final $Res Function(ThirdParty) _then;

  /// Create a copy of ThirdParty
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? referralCode = freezed,
    Object? signUpType = freezed,
    Object? canSurvey = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ThirdParty].
extension ThirdPartyPatterns on ThirdParty {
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
    TResult Function(_ThirdParty value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ThirdParty() when $default != null:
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
    TResult Function(_ThirdParty value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ThirdParty():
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
    TResult? Function(_ThirdParty value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ThirdParty() when $default != null:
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'can_survey') bool? canSurvey)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ThirdParty() when $default != null:
        return $default(_that.accountId, _that.userName, _that.referralCode,
            _that.signUpType, _that.canSurvey);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'can_survey') bool? canSurvey)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ThirdParty():
        return $default(_that.accountId, _that.userName, _that.referralCode,
            _that.signUpType, _that.canSurvey);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'can_survey') bool? canSurvey)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ThirdParty() when $default != null:
        return $default(_that.accountId, _that.userName, _that.referralCode,
            _that.signUpType, _that.canSurvey);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ThirdParty implements ThirdParty {
  const _ThirdParty(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'referral_code') this.referralCode,
      @JsonKey(name: 'sign_up_type') this.signUpType,
      @JsonKey(name: 'can_survey') this.canSurvey});
  factory _ThirdParty.fromJson(Map<String, dynamic> json) =>
      _$ThirdPartyFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'referral_code')
  final String? referralCode;
  @override
  @JsonKey(name: 'sign_up_type')
  final String? signUpType;
  @override
  @JsonKey(name: 'can_survey')
  final bool? canSurvey;

  /// Create a copy of ThirdParty
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ThirdPartyCopyWith<_ThirdParty> get copyWith =>
      __$ThirdPartyCopyWithImpl<_ThirdParty>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ThirdPartyToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ThirdParty &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, accountId, userName, referralCode, signUpType, canSurvey);

  @override
  String toString() {
    return 'ThirdParty(accountId: $accountId, userName: $userName, referralCode: $referralCode, signUpType: $signUpType, canSurvey: $canSurvey)';
  }
}

/// @nodoc
abstract mixin class _$ThirdPartyCopyWith<$Res>
    implements $ThirdPartyCopyWith<$Res> {
  factory _$ThirdPartyCopyWith(
          _ThirdParty value, $Res Function(_ThirdParty) _then) =
      __$ThirdPartyCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'can_survey') bool? canSurvey});
}

/// @nodoc
class __$ThirdPartyCopyWithImpl<$Res> implements _$ThirdPartyCopyWith<$Res> {
  __$ThirdPartyCopyWithImpl(this._self, this._then);

  final _ThirdParty _self;
  final $Res Function(_ThirdParty) _then;

  /// Create a copy of ThirdParty
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? referralCode = freezed,
    Object? signUpType = freezed,
    Object? canSurvey = freezed,
  }) {
    return _then(_ThirdParty(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
