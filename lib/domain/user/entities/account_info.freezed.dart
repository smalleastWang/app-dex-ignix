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
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'address')
  String? get address;
  @JsonKey(name: 'agr_state')
  bool? get agrState;
  @JsonKey(name: 'email')
  String? get email;
  @JsonKey(name: 'referral_code')
  String? get referralCode;
  @JsonKey(name: 'sign_up_type')
  String? get signUpType;
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'can_survey')
  bool? get canSurvey;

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
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.agrState, agrState) ||
                other.agrState == agrState) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, address, agrState,
      email, referralCode, signUpType, userName, canSurvey);

  @override
  String toString() {
    return 'AccountInfo(accountId: $accountId, address: $address, agrState: $agrState, email: $email, referralCode: $referralCode, signUpType: $signUpType, userName: $userName, canSurvey: $canSurvey)';
  }
}

/// @nodoc
abstract mixin class $AccountInfoCopyWith<$Res> {
  factory $AccountInfoCopyWith(
          AccountInfo value, $Res Function(AccountInfo) _then) =
      _$AccountInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'agr_state') bool? agrState,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'can_survey') bool? canSurvey});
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
    Object? accountId = freezed,
    Object? address = freezed,
    Object? agrState = freezed,
    Object? email = freezed,
    Object? referralCode = freezed,
    Object? signUpType = freezed,
    Object? userName = freezed,
    Object? canSurvey = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'can_survey') bool? canSurvey)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
        return $default(
            _that.accountId,
            _that.address,
            _that.agrState,
            _that.email,
            _that.referralCode,
            _that.signUpType,
            _that.userName,
            _that.canSurvey);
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
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'can_survey') bool? canSurvey)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo():
        return $default(
            _that.accountId,
            _that.address,
            _that.agrState,
            _that.email,
            _that.referralCode,
            _that.signUpType,
            _that.userName,
            _that.canSurvey);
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
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'agr_state') bool? agrState,
            @JsonKey(name: 'email') String? email,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'sign_up_type') String? signUpType,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'can_survey') bool? canSurvey)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountInfo() when $default != null:
        return $default(
            _that.accountId,
            _that.address,
            _that.agrState,
            _that.email,
            _that.referralCode,
            _that.signUpType,
            _that.userName,
            _that.canSurvey);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AccountInfo implements AccountInfo {
  const _AccountInfo(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'address') this.address,
      @JsonKey(name: 'agr_state') this.agrState,
      @JsonKey(name: 'email') this.email,
      @JsonKey(name: 'referral_code') this.referralCode,
      @JsonKey(name: 'sign_up_type') this.signUpType,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'can_survey') this.canSurvey});
  factory _AccountInfo.fromJson(Map<String, dynamic> json) =>
      _$AccountInfoFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'agr_state')
  final bool? agrState;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'referral_code')
  final String? referralCode;
  @override
  @JsonKey(name: 'sign_up_type')
  final String? signUpType;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'can_survey')
  final bool? canSurvey;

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
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.agrState, agrState) ||
                other.agrState == agrState) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.signUpType, signUpType) ||
                other.signUpType == signUpType) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.canSurvey, canSurvey) ||
                other.canSurvey == canSurvey));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, address, agrState,
      email, referralCode, signUpType, userName, canSurvey);

  @override
  String toString() {
    return 'AccountInfo(accountId: $accountId, address: $address, agrState: $agrState, email: $email, referralCode: $referralCode, signUpType: $signUpType, userName: $userName, canSurvey: $canSurvey)';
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
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'agr_state') bool? agrState,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'sign_up_type') String? signUpType,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'can_survey') bool? canSurvey});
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
    Object? accountId = freezed,
    Object? address = freezed,
    Object? agrState = freezed,
    Object? email = freezed,
    Object? referralCode = freezed,
    Object? signUpType = freezed,
    Object? userName = freezed,
    Object? canSurvey = freezed,
  }) {
    return _then(_AccountInfo(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      signUpType: freezed == signUpType
          ? _self.signUpType
          : signUpType // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      canSurvey: freezed == canSurvey
          ? _self.canSurvey
          : canSurvey // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
