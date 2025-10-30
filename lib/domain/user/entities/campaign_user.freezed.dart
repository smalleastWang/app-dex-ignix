// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampaignUser {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'stage')
  int? get stage;
  @JsonKey(name: 'deposit')
  String? get deposit;
  @JsonKey(name: 'trade_size')
  String? get tradeSize;

  /// Create a copy of CampaignUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignUserCopyWith<CampaignUser> get copyWith =>
      _$CampaignUserCopyWithImpl<CampaignUser>(
          this as CampaignUser, _$identity);

  /// Serializes this CampaignUser to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignUser &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.deposit, deposit) || other.deposit == deposit) &&
            (identical(other.tradeSize, tradeSize) ||
                other.tradeSize == tradeSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accountId, stage, deposit, tradeSize);

  @override
  String toString() {
    return 'CampaignUser(accountId: $accountId, stage: $stage, deposit: $deposit, tradeSize: $tradeSize)';
  }
}

/// @nodoc
abstract mixin class $CampaignUserCopyWith<$Res> {
  factory $CampaignUserCopyWith(
          CampaignUser value, $Res Function(CampaignUser) _then) =
      _$CampaignUserCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'stage') int? stage,
      @JsonKey(name: 'deposit') String? deposit,
      @JsonKey(name: 'trade_size') String? tradeSize});
}

/// @nodoc
class _$CampaignUserCopyWithImpl<$Res> implements $CampaignUserCopyWith<$Res> {
  _$CampaignUserCopyWithImpl(this._self, this._then);

  final CampaignUser _self;
  final $Res Function(CampaignUser) _then;

  /// Create a copy of CampaignUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? stage = freezed,
    Object? deposit = freezed,
    Object? tradeSize = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      stage: freezed == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as int?,
      deposit: freezed == deposit
          ? _self.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeSize: freezed == tradeSize
          ? _self.tradeSize
          : tradeSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CampaignUser].
extension CampaignUserPatterns on CampaignUser {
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
    TResult Function(_CampaignUser value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CampaignUser() when $default != null:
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
    TResult Function(_CampaignUser value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignUser():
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
    TResult? Function(_CampaignUser value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignUser() when $default != null:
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade_size') String? tradeSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CampaignUser() when $default != null:
        return $default(
            _that.accountId, _that.stage, _that.deposit, _that.tradeSize);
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade_size') String? tradeSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignUser():
        return $default(
            _that.accountId, _that.stage, _that.deposit, _that.tradeSize);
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade_size') String? tradeSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignUser() when $default != null:
        return $default(
            _that.accountId, _that.stage, _that.deposit, _that.tradeSize);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CampaignUser implements CampaignUser {
  const _CampaignUser(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'stage') this.stage,
      @JsonKey(name: 'deposit') this.deposit,
      @JsonKey(name: 'trade_size') this.tradeSize});
  factory _CampaignUser.fromJson(Map<String, dynamic> json) =>
      _$CampaignUserFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'stage')
  final int? stage;
  @override
  @JsonKey(name: 'deposit')
  final String? deposit;
  @override
  @JsonKey(name: 'trade_size')
  final String? tradeSize;

  /// Create a copy of CampaignUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignUserCopyWith<_CampaignUser> get copyWith =>
      __$CampaignUserCopyWithImpl<_CampaignUser>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CampaignUserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignUser &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.deposit, deposit) || other.deposit == deposit) &&
            (identical(other.tradeSize, tradeSize) ||
                other.tradeSize == tradeSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accountId, stage, deposit, tradeSize);

  @override
  String toString() {
    return 'CampaignUser(accountId: $accountId, stage: $stage, deposit: $deposit, tradeSize: $tradeSize)';
  }
}

/// @nodoc
abstract mixin class _$CampaignUserCopyWith<$Res>
    implements $CampaignUserCopyWith<$Res> {
  factory _$CampaignUserCopyWith(
          _CampaignUser value, $Res Function(_CampaignUser) _then) =
      __$CampaignUserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'stage') int? stage,
      @JsonKey(name: 'deposit') String? deposit,
      @JsonKey(name: 'trade_size') String? tradeSize});
}

/// @nodoc
class __$CampaignUserCopyWithImpl<$Res>
    implements _$CampaignUserCopyWith<$Res> {
  __$CampaignUserCopyWithImpl(this._self, this._then);

  final _CampaignUser _self;
  final $Res Function(_CampaignUser) _then;

  /// Create a copy of CampaignUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? stage = freezed,
    Object? deposit = freezed,
    Object? tradeSize = freezed,
  }) {
    return _then(_CampaignUser(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      stage: freezed == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as int?,
      deposit: freezed == deposit
          ? _self.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeSize: freezed == tradeSize
          ? _self.tradeSize
          : tradeSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
