// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_platform_status_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicPlatformStatus {
  @JsonKey(name: 'total_trading_volume')
  double? get totalTradingVolume;
  @JsonKey(name: 'total_users')
  double? get totalUsers;
  @JsonKey(name: 'saved_fees')
  double? get savedFees;
  @JsonKey(name: 'user_saved_fees')
  double? get userSavedFees;

  /// Create a copy of PublicPlatformStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicPlatformStatusCopyWith<PublicPlatformStatus> get copyWith =>
      _$PublicPlatformStatusCopyWithImpl<PublicPlatformStatus>(
          this as PublicPlatformStatus, _$identity);

  /// Serializes this PublicPlatformStatus to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicPlatformStatus &&
            (identical(other.totalTradingVolume, totalTradingVolume) ||
                other.totalTradingVolume == totalTradingVolume) &&
            (identical(other.totalUsers, totalUsers) ||
                other.totalUsers == totalUsers) &&
            (identical(other.savedFees, savedFees) ||
                other.savedFees == savedFees) &&
            (identical(other.userSavedFees, userSavedFees) ||
                other.userSavedFees == userSavedFees));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, totalTradingVolume, totalUsers, savedFees, userSavedFees);

  @override
  String toString() {
    return 'PublicPlatformStatus(totalTradingVolume: $totalTradingVolume, totalUsers: $totalUsers, savedFees: $savedFees, userSavedFees: $userSavedFees)';
  }
}

/// @nodoc
abstract mixin class $PublicPlatformStatusCopyWith<$Res> {
  factory $PublicPlatformStatusCopyWith(PublicPlatformStatus value,
          $Res Function(PublicPlatformStatus) _then) =
      _$PublicPlatformStatusCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
      @JsonKey(name: 'total_users') double? totalUsers,
      @JsonKey(name: 'saved_fees') double? savedFees,
      @JsonKey(name: 'user_saved_fees') double? userSavedFees});
}

/// @nodoc
class _$PublicPlatformStatusCopyWithImpl<$Res>
    implements $PublicPlatformStatusCopyWith<$Res> {
  _$PublicPlatformStatusCopyWithImpl(this._self, this._then);

  final PublicPlatformStatus _self;
  final $Res Function(PublicPlatformStatus) _then;

  /// Create a copy of PublicPlatformStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTradingVolume = freezed,
    Object? totalUsers = freezed,
    Object? savedFees = freezed,
    Object? userSavedFees = freezed,
  }) {
    return _then(_self.copyWith(
      totalTradingVolume: freezed == totalTradingVolume
          ? _self.totalTradingVolume
          : totalTradingVolume // ignore: cast_nullable_to_non_nullable
              as double?,
      totalUsers: freezed == totalUsers
          ? _self.totalUsers
          : totalUsers // ignore: cast_nullable_to_non_nullable
              as double?,
      savedFees: freezed == savedFees
          ? _self.savedFees
          : savedFees // ignore: cast_nullable_to_non_nullable
              as double?,
      userSavedFees: freezed == userSavedFees
          ? _self.userSavedFees
          : userSavedFees // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicPlatformStatus].
extension PublicPlatformStatusPatterns on PublicPlatformStatus {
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
    TResult Function(_PublicPlatformStatus value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus() when $default != null:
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
    TResult Function(_PublicPlatformStatus value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus():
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
    TResult? Function(_PublicPlatformStatus value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus() when $default != null:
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
            @JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
            @JsonKey(name: 'total_users') double? totalUsers,
            @JsonKey(name: 'saved_fees') double? savedFees,
            @JsonKey(name: 'user_saved_fees') double? userSavedFees)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus() when $default != null:
        return $default(_that.totalTradingVolume, _that.totalUsers,
            _that.savedFees, _that.userSavedFees);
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
            @JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
            @JsonKey(name: 'total_users') double? totalUsers,
            @JsonKey(name: 'saved_fees') double? savedFees,
            @JsonKey(name: 'user_saved_fees') double? userSavedFees)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus():
        return $default(_that.totalTradingVolume, _that.totalUsers,
            _that.savedFees, _that.userSavedFees);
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
            @JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
            @JsonKey(name: 'total_users') double? totalUsers,
            @JsonKey(name: 'saved_fees') double? savedFees,
            @JsonKey(name: 'user_saved_fees') double? userSavedFees)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicPlatformStatus() when $default != null:
        return $default(_that.totalTradingVolume, _that.totalUsers,
            _that.savedFees, _that.userSavedFees);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicPlatformStatus implements PublicPlatformStatus {
  const _PublicPlatformStatus(
      {@JsonKey(name: 'total_trading_volume') this.totalTradingVolume,
      @JsonKey(name: 'total_users') this.totalUsers,
      @JsonKey(name: 'saved_fees') this.savedFees,
      @JsonKey(name: 'user_saved_fees') this.userSavedFees});
  factory _PublicPlatformStatus.fromJson(Map<String, dynamic> json) =>
      _$PublicPlatformStatusFromJson(json);

  @override
  @JsonKey(name: 'total_trading_volume')
  final double? totalTradingVolume;
  @override
  @JsonKey(name: 'total_users')
  final double? totalUsers;
  @override
  @JsonKey(name: 'saved_fees')
  final double? savedFees;
  @override
  @JsonKey(name: 'user_saved_fees')
  final double? userSavedFees;

  /// Create a copy of PublicPlatformStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicPlatformStatusCopyWith<_PublicPlatformStatus> get copyWith =>
      __$PublicPlatformStatusCopyWithImpl<_PublicPlatformStatus>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicPlatformStatusToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicPlatformStatus &&
            (identical(other.totalTradingVolume, totalTradingVolume) ||
                other.totalTradingVolume == totalTradingVolume) &&
            (identical(other.totalUsers, totalUsers) ||
                other.totalUsers == totalUsers) &&
            (identical(other.savedFees, savedFees) ||
                other.savedFees == savedFees) &&
            (identical(other.userSavedFees, userSavedFees) ||
                other.userSavedFees == userSavedFees));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, totalTradingVolume, totalUsers, savedFees, userSavedFees);

  @override
  String toString() {
    return 'PublicPlatformStatus(totalTradingVolume: $totalTradingVolume, totalUsers: $totalUsers, savedFees: $savedFees, userSavedFees: $userSavedFees)';
  }
}

/// @nodoc
abstract mixin class _$PublicPlatformStatusCopyWith<$Res>
    implements $PublicPlatformStatusCopyWith<$Res> {
  factory _$PublicPlatformStatusCopyWith(_PublicPlatformStatus value,
          $Res Function(_PublicPlatformStatus) _then) =
      __$PublicPlatformStatusCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_trading_volume') double? totalTradingVolume,
      @JsonKey(name: 'total_users') double? totalUsers,
      @JsonKey(name: 'saved_fees') double? savedFees,
      @JsonKey(name: 'user_saved_fees') double? userSavedFees});
}

/// @nodoc
class __$PublicPlatformStatusCopyWithImpl<$Res>
    implements _$PublicPlatformStatusCopyWith<$Res> {
  __$PublicPlatformStatusCopyWithImpl(this._self, this._then);

  final _PublicPlatformStatus _self;
  final $Res Function(_PublicPlatformStatus) _then;

  /// Create a copy of PublicPlatformStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalTradingVolume = freezed,
    Object? totalUsers = freezed,
    Object? savedFees = freezed,
    Object? userSavedFees = freezed,
  }) {
    return _then(_PublicPlatformStatus(
      totalTradingVolume: freezed == totalTradingVolume
          ? _self.totalTradingVolume
          : totalTradingVolume // ignore: cast_nullable_to_non_nullable
              as double?,
      totalUsers: freezed == totalUsers
          ? _self.totalUsers
          : totalUsers // ignore: cast_nullable_to_non_nullable
              as double?,
      savedFees: freezed == savedFees
          ? _self.savedFees
          : savedFees // ignore: cast_nullable_to_non_nullable
              as double?,
      userSavedFees: freezed == userSavedFees
          ? _self.userSavedFees
          : userSavedFees // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

// dart format on
