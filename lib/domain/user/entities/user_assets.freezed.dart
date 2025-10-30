// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_assets.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserAssets {
  @JsonKey(name: 'list')
  List<UserAssetsItem>? get list;

  /// Create a copy of UserAssets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<UserAssets> get copyWith =>
      _$UserAssetsCopyWithImpl<UserAssets>(this as UserAssets, _$identity);

  /// Serializes this UserAssets to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserAssets &&
            const DeepCollectionEquality().equals(other.list, list));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(list));

  @override
  String toString() {
    return 'UserAssets(list: $list)';
  }
}

/// @nodoc
abstract mixin class $UserAssetsCopyWith<$Res> {
  factory $UserAssetsCopyWith(
          UserAssets value, $Res Function(UserAssets) _then) =
      _$UserAssetsCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'list') List<UserAssetsItem>? list});
}

/// @nodoc
class _$UserAssetsCopyWithImpl<$Res> implements $UserAssetsCopyWith<$Res> {
  _$UserAssetsCopyWithImpl(this._self, this._then);

  final UserAssets _self;
  final $Res Function(UserAssets) _then;

  /// Create a copy of UserAssets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_self.copyWith(
      list: freezed == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserAssets].
extension UserAssetsPatterns on UserAssets {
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
    TResult Function(_UserAssets value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserAssets() when $default != null:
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
    TResult Function(_UserAssets value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssets():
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
    TResult? Function(_UserAssets value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssets() when $default != null:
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
    TResult Function(@JsonKey(name: 'list') List<UserAssetsItem>? list)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserAssets() when $default != null:
        return $default(_that.list);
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
    TResult Function(@JsonKey(name: 'list') List<UserAssetsItem>? list)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssets():
        return $default(_that.list);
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
    TResult? Function(@JsonKey(name: 'list') List<UserAssetsItem>? list)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssets() when $default != null:
        return $default(_that.list);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserAssets implements UserAssets {
  const _UserAssets({@JsonKey(name: 'list') final List<UserAssetsItem>? list})
      : _list = list;
  factory _UserAssets.fromJson(Map<String, dynamic> json) =>
      _$UserAssetsFromJson(json);

  final List<UserAssetsItem>? _list;
  @override
  @JsonKey(name: 'list')
  List<UserAssetsItem>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of UserAssets
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserAssetsCopyWith<_UserAssets> get copyWith =>
      __$UserAssetsCopyWithImpl<_UserAssets>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserAssetsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserAssets &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @override
  String toString() {
    return 'UserAssets(list: $list)';
  }
}

/// @nodoc
abstract mixin class _$UserAssetsCopyWith<$Res>
    implements $UserAssetsCopyWith<$Res> {
  factory _$UserAssetsCopyWith(
          _UserAssets value, $Res Function(_UserAssets) _then) =
      __$UserAssetsCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'list') List<UserAssetsItem>? list});
}

/// @nodoc
class __$UserAssetsCopyWithImpl<$Res> implements _$UserAssetsCopyWith<$Res> {
  __$UserAssetsCopyWithImpl(this._self, this._then);

  final _UserAssets _self;
  final $Res Function(_UserAssets) _then;

  /// Create a copy of UserAssets
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_UserAssets(
      list: freezed == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>?,
    ));
  }
}

/// @nodoc
mixin _$UserAssetsItem {
  @JsonKey(name: 'coin_address')
  String? get coinAddress;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'available_balance')
  String? get availableBalance;
  @JsonKey(name: 'freeze_balance')
  String? get freezeBalance;
  @JsonKey(name: 'max_withdraw_amount')
  String? get maxWithdrawAmount;
  @JsonKey(name: 'simulation_balance')
  String? get simulationBalance;
  @JsonKey(name: 'un_pnl')
  String? get unPnl;
  @JsonKey(name: 'wd_frz')
  String? get wdFrz;
  @JsonKey(name: 'cro_un_pnl')
  String? get croUnPnl;
  @JsonKey(name: 'isol_un_pnl')
  String? get isolUnPnl;
  @JsonKey(name: 'isol_frz')
  String? get isolFrz;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'coin_sub_info')
  CoinSubInfo? get coinSubInfo;

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserAssetsItemCopyWith<UserAssetsItem> get copyWith =>
      _$UserAssetsItemCopyWithImpl<UserAssetsItem>(
          this as UserAssetsItem, _$identity);

  /// Serializes this UserAssetsItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserAssetsItem &&
            (identical(other.coinAddress, coinAddress) ||
                other.coinAddress == coinAddress) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.freezeBalance, freezeBalance) ||
                other.freezeBalance == freezeBalance) &&
            (identical(other.maxWithdrawAmount, maxWithdrawAmount) ||
                other.maxWithdrawAmount == maxWithdrawAmount) &&
            (identical(other.simulationBalance, simulationBalance) ||
                other.simulationBalance == simulationBalance) &&
            (identical(other.unPnl, unPnl) || other.unPnl == unPnl) &&
            (identical(other.wdFrz, wdFrz) || other.wdFrz == wdFrz) &&
            (identical(other.croUnPnl, croUnPnl) ||
                other.croUnPnl == croUnPnl) &&
            (identical(other.isolUnPnl, isolUnPnl) ||
                other.isolUnPnl == isolUnPnl) &&
            (identical(other.isolFrz, isolFrz) || other.isolFrz == isolFrz) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinSubInfo, coinSubInfo) ||
                other.coinSubInfo == coinSubInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinAddress,
      coinCode,
      availableBalance,
      freezeBalance,
      maxWithdrawAmount,
      simulationBalance,
      unPnl,
      wdFrz,
      croUnPnl,
      isolUnPnl,
      isolFrz,
      coinName,
      coinSubInfo);

  @override
  String toString() {
    return 'UserAssetsItem(coinAddress: $coinAddress, coinCode: $coinCode, availableBalance: $availableBalance, freezeBalance: $freezeBalance, maxWithdrawAmount: $maxWithdrawAmount, simulationBalance: $simulationBalance, unPnl: $unPnl, wdFrz: $wdFrz, croUnPnl: $croUnPnl, isolUnPnl: $isolUnPnl, isolFrz: $isolFrz, coinName: $coinName, coinSubInfo: $coinSubInfo)';
  }
}

/// @nodoc
abstract mixin class $UserAssetsItemCopyWith<$Res> {
  factory $UserAssetsItemCopyWith(
          UserAssetsItem value, $Res Function(UserAssetsItem) _then) =
      _$UserAssetsItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_address') String? coinAddress,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'freeze_balance') String? freezeBalance,
      @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
      @JsonKey(name: 'simulation_balance') String? simulationBalance,
      @JsonKey(name: 'un_pnl') String? unPnl,
      @JsonKey(name: 'wd_frz') String? wdFrz,
      @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
      @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
      @JsonKey(name: 'isol_frz') String? isolFrz,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo});

  $CoinSubInfoCopyWith<$Res>? get coinSubInfo;
}

/// @nodoc
class _$UserAssetsItemCopyWithImpl<$Res>
    implements $UserAssetsItemCopyWith<$Res> {
  _$UserAssetsItemCopyWithImpl(this._self, this._then);

  final UserAssetsItem _self;
  final $Res Function(UserAssetsItem) _then;

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinAddress = freezed,
    Object? coinCode = freezed,
    Object? availableBalance = freezed,
    Object? freezeBalance = freezed,
    Object? maxWithdrawAmount = freezed,
    Object? simulationBalance = freezed,
    Object? unPnl = freezed,
    Object? wdFrz = freezed,
    Object? croUnPnl = freezed,
    Object? isolUnPnl = freezed,
    Object? isolFrz = freezed,
    Object? coinName = freezed,
    Object? coinSubInfo = freezed,
  }) {
    return _then(_self.copyWith(
      coinAddress: freezed == coinAddress
          ? _self.coinAddress
          : coinAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      freezeBalance: freezed == freezeBalance
          ? _self.freezeBalance
          : freezeBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      maxWithdrawAmount: freezed == maxWithdrawAmount
          ? _self.maxWithdrawAmount
          : maxWithdrawAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      simulationBalance: freezed == simulationBalance
          ? _self.simulationBalance
          : simulationBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      unPnl: freezed == unPnl
          ? _self.unPnl
          : unPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      wdFrz: freezed == wdFrz
          ? _self.wdFrz
          : wdFrz // ignore: cast_nullable_to_non_nullable
              as String?,
      croUnPnl: freezed == croUnPnl
          ? _self.croUnPnl
          : croUnPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      isolUnPnl: freezed == isolUnPnl
          ? _self.isolUnPnl
          : isolUnPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      isolFrz: freezed == isolFrz
          ? _self.isolFrz
          : isolFrz // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinSubInfo: freezed == coinSubInfo
          ? _self.coinSubInfo
          : coinSubInfo // ignore: cast_nullable_to_non_nullable
              as CoinSubInfo?,
    ));
  }

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinSubInfoCopyWith<$Res>? get coinSubInfo {
    if (_self.coinSubInfo == null) {
      return null;
    }

    return $CoinSubInfoCopyWith<$Res>(_self.coinSubInfo!, (value) {
      return _then(_self.copyWith(coinSubInfo: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UserAssetsItem].
extension UserAssetsItemPatterns on UserAssetsItem {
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
    TResult Function(_UserAssetsItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem() when $default != null:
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
    TResult Function(_UserAssetsItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem():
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
    TResult? Function(_UserAssetsItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem() when $default != null:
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
            @JsonKey(name: 'coin_address') String? coinAddress,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'freeze_balance') String? freezeBalance,
            @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
            @JsonKey(name: 'simulation_balance') String? simulationBalance,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'wd_frz') String? wdFrz,
            @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
            @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
            @JsonKey(name: 'isol_frz') String? isolFrz,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem() when $default != null:
        return $default(
            _that.coinAddress,
            _that.coinCode,
            _that.availableBalance,
            _that.freezeBalance,
            _that.maxWithdrawAmount,
            _that.simulationBalance,
            _that.unPnl,
            _that.wdFrz,
            _that.croUnPnl,
            _that.isolUnPnl,
            _that.isolFrz,
            _that.coinName,
            _that.coinSubInfo);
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
            @JsonKey(name: 'coin_address') String? coinAddress,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'freeze_balance') String? freezeBalance,
            @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
            @JsonKey(name: 'simulation_balance') String? simulationBalance,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'wd_frz') String? wdFrz,
            @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
            @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
            @JsonKey(name: 'isol_frz') String? isolFrz,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem():
        return $default(
            _that.coinAddress,
            _that.coinCode,
            _that.availableBalance,
            _that.freezeBalance,
            _that.maxWithdrawAmount,
            _that.simulationBalance,
            _that.unPnl,
            _that.wdFrz,
            _that.croUnPnl,
            _that.isolUnPnl,
            _that.isolFrz,
            _that.coinName,
            _that.coinSubInfo);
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
            @JsonKey(name: 'coin_address') String? coinAddress,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'freeze_balance') String? freezeBalance,
            @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
            @JsonKey(name: 'simulation_balance') String? simulationBalance,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'wd_frz') String? wdFrz,
            @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
            @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
            @JsonKey(name: 'isol_frz') String? isolFrz,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserAssetsItem() when $default != null:
        return $default(
            _that.coinAddress,
            _that.coinCode,
            _that.availableBalance,
            _that.freezeBalance,
            _that.maxWithdrawAmount,
            _that.simulationBalance,
            _that.unPnl,
            _that.wdFrz,
            _that.croUnPnl,
            _that.isolUnPnl,
            _that.isolFrz,
            _that.coinName,
            _that.coinSubInfo);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserAssetsItem extends UserAssetsItem {
  const _UserAssetsItem(
      {@JsonKey(name: 'coin_address') this.coinAddress,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'available_balance') this.availableBalance,
      @JsonKey(name: 'freeze_balance') this.freezeBalance,
      @JsonKey(name: 'max_withdraw_amount') this.maxWithdrawAmount,
      @JsonKey(name: 'simulation_balance') this.simulationBalance,
      @JsonKey(name: 'un_pnl') this.unPnl,
      @JsonKey(name: 'wd_frz') this.wdFrz,
      @JsonKey(name: 'cro_un_pnl') this.croUnPnl,
      @JsonKey(name: 'isol_un_pnl') this.isolUnPnl,
      @JsonKey(name: 'isol_frz') this.isolFrz,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_sub_info') this.coinSubInfo})
      : super._();
  factory _UserAssetsItem.fromJson(Map<String, dynamic> json) =>
      _$UserAssetsItemFromJson(json);

  @override
  @JsonKey(name: 'coin_address')
  final String? coinAddress;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'available_balance')
  final String? availableBalance;
  @override
  @JsonKey(name: 'freeze_balance')
  final String? freezeBalance;
  @override
  @JsonKey(name: 'max_withdraw_amount')
  final String? maxWithdrawAmount;
  @override
  @JsonKey(name: 'simulation_balance')
  final String? simulationBalance;
  @override
  @JsonKey(name: 'un_pnl')
  final String? unPnl;
  @override
  @JsonKey(name: 'wd_frz')
  final String? wdFrz;
  @override
  @JsonKey(name: 'cro_un_pnl')
  final String? croUnPnl;
  @override
  @JsonKey(name: 'isol_un_pnl')
  final String? isolUnPnl;
  @override
  @JsonKey(name: 'isol_frz')
  final String? isolFrz;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'coin_sub_info')
  final CoinSubInfo? coinSubInfo;

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserAssetsItemCopyWith<_UserAssetsItem> get copyWith =>
      __$UserAssetsItemCopyWithImpl<_UserAssetsItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserAssetsItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserAssetsItem &&
            (identical(other.coinAddress, coinAddress) ||
                other.coinAddress == coinAddress) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.freezeBalance, freezeBalance) ||
                other.freezeBalance == freezeBalance) &&
            (identical(other.maxWithdrawAmount, maxWithdrawAmount) ||
                other.maxWithdrawAmount == maxWithdrawAmount) &&
            (identical(other.simulationBalance, simulationBalance) ||
                other.simulationBalance == simulationBalance) &&
            (identical(other.unPnl, unPnl) || other.unPnl == unPnl) &&
            (identical(other.wdFrz, wdFrz) || other.wdFrz == wdFrz) &&
            (identical(other.croUnPnl, croUnPnl) ||
                other.croUnPnl == croUnPnl) &&
            (identical(other.isolUnPnl, isolUnPnl) ||
                other.isolUnPnl == isolUnPnl) &&
            (identical(other.isolFrz, isolFrz) || other.isolFrz == isolFrz) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinSubInfo, coinSubInfo) ||
                other.coinSubInfo == coinSubInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinAddress,
      coinCode,
      availableBalance,
      freezeBalance,
      maxWithdrawAmount,
      simulationBalance,
      unPnl,
      wdFrz,
      croUnPnl,
      isolUnPnl,
      isolFrz,
      coinName,
      coinSubInfo);

  @override
  String toString() {
    return 'UserAssetsItem(coinAddress: $coinAddress, coinCode: $coinCode, availableBalance: $availableBalance, freezeBalance: $freezeBalance, maxWithdrawAmount: $maxWithdrawAmount, simulationBalance: $simulationBalance, unPnl: $unPnl, wdFrz: $wdFrz, croUnPnl: $croUnPnl, isolUnPnl: $isolUnPnl, isolFrz: $isolFrz, coinName: $coinName, coinSubInfo: $coinSubInfo)';
  }
}

/// @nodoc
abstract mixin class _$UserAssetsItemCopyWith<$Res>
    implements $UserAssetsItemCopyWith<$Res> {
  factory _$UserAssetsItemCopyWith(
          _UserAssetsItem value, $Res Function(_UserAssetsItem) _then) =
      __$UserAssetsItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_address') String? coinAddress,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'freeze_balance') String? freezeBalance,
      @JsonKey(name: 'max_withdraw_amount') String? maxWithdrawAmount,
      @JsonKey(name: 'simulation_balance') String? simulationBalance,
      @JsonKey(name: 'un_pnl') String? unPnl,
      @JsonKey(name: 'wd_frz') String? wdFrz,
      @JsonKey(name: 'cro_un_pnl') String? croUnPnl,
      @JsonKey(name: 'isol_un_pnl') String? isolUnPnl,
      @JsonKey(name: 'isol_frz') String? isolFrz,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_sub_info') CoinSubInfo? coinSubInfo});

  @override
  $CoinSubInfoCopyWith<$Res>? get coinSubInfo;
}

/// @nodoc
class __$UserAssetsItemCopyWithImpl<$Res>
    implements _$UserAssetsItemCopyWith<$Res> {
  __$UserAssetsItemCopyWithImpl(this._self, this._then);

  final _UserAssetsItem _self;
  final $Res Function(_UserAssetsItem) _then;

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinAddress = freezed,
    Object? coinCode = freezed,
    Object? availableBalance = freezed,
    Object? freezeBalance = freezed,
    Object? maxWithdrawAmount = freezed,
    Object? simulationBalance = freezed,
    Object? unPnl = freezed,
    Object? wdFrz = freezed,
    Object? croUnPnl = freezed,
    Object? isolUnPnl = freezed,
    Object? isolFrz = freezed,
    Object? coinName = freezed,
    Object? coinSubInfo = freezed,
  }) {
    return _then(_UserAssetsItem(
      coinAddress: freezed == coinAddress
          ? _self.coinAddress
          : coinAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      freezeBalance: freezed == freezeBalance
          ? _self.freezeBalance
          : freezeBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      maxWithdrawAmount: freezed == maxWithdrawAmount
          ? _self.maxWithdrawAmount
          : maxWithdrawAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      simulationBalance: freezed == simulationBalance
          ? _self.simulationBalance
          : simulationBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      unPnl: freezed == unPnl
          ? _self.unPnl
          : unPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      wdFrz: freezed == wdFrz
          ? _self.wdFrz
          : wdFrz // ignore: cast_nullable_to_non_nullable
              as String?,
      croUnPnl: freezed == croUnPnl
          ? _self.croUnPnl
          : croUnPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      isolUnPnl: freezed == isolUnPnl
          ? _self.isolUnPnl
          : isolUnPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      isolFrz: freezed == isolFrz
          ? _self.isolFrz
          : isolFrz // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinSubInfo: freezed == coinSubInfo
          ? _self.coinSubInfo
          : coinSubInfo // ignore: cast_nullable_to_non_nullable
              as CoinSubInfo?,
    ));
  }

  /// Create a copy of UserAssetsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinSubInfoCopyWith<$Res>? get coinSubInfo {
    if (_self.coinSubInfo == null) {
      return null;
    }

    return $CoinSubInfoCopyWith<$Res>(_self.coinSubInfo!, (value) {
      return _then(_self.copyWith(coinSubInfo: value));
    });
  }
}

/// @nodoc
mixin _$CoinSubInfo {
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'logo')
  String? get logo;

  /// Create a copy of CoinSubInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CoinSubInfoCopyWith<CoinSubInfo> get copyWith =>
      _$CoinSubInfoCopyWithImpl<CoinSubInfo>(this as CoinSubInfo, _$identity);

  /// Serializes this CoinSubInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CoinSubInfo &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, price, logo);

  @override
  String toString() {
    return 'CoinSubInfo(price: $price, logo: $logo)';
  }
}

/// @nodoc
abstract mixin class $CoinSubInfoCopyWith<$Res> {
  factory $CoinSubInfoCopyWith(
          CoinSubInfo value, $Res Function(CoinSubInfo) _then) =
      _$CoinSubInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'price') String? price,
      @JsonKey(name: 'logo') String? logo});
}

/// @nodoc
class _$CoinSubInfoCopyWithImpl<$Res> implements $CoinSubInfoCopyWith<$Res> {
  _$CoinSubInfoCopyWithImpl(this._self, this._then);

  final CoinSubInfo _self;
  final $Res Function(CoinSubInfo) _then;

  /// Create a copy of CoinSubInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = freezed,
    Object? logo = freezed,
  }) {
    return _then(_self.copyWith(
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CoinSubInfo].
extension CoinSubInfoPatterns on CoinSubInfo {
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
    TResult Function(_CoinSubInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo() when $default != null:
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
    TResult Function(_CoinSubInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo():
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
    TResult? Function(_CoinSubInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo() when $default != null:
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
    TResult Function(@JsonKey(name: 'price') String? price,
            @JsonKey(name: 'logo') String? logo)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo() when $default != null:
        return $default(_that.price, _that.logo);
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
    TResult Function(@JsonKey(name: 'price') String? price,
            @JsonKey(name: 'logo') String? logo)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo():
        return $default(_that.price, _that.logo);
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
    TResult? Function(@JsonKey(name: 'price') String? price,
            @JsonKey(name: 'logo') String? logo)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CoinSubInfo() when $default != null:
        return $default(_that.price, _that.logo);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CoinSubInfo implements CoinSubInfo {
  const _CoinSubInfo(
      {@JsonKey(name: 'price') this.price, @JsonKey(name: 'logo') this.logo});
  factory _CoinSubInfo.fromJson(Map<String, dynamic> json) =>
      _$CoinSubInfoFromJson(json);

  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'logo')
  final String? logo;

  /// Create a copy of CoinSubInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CoinSubInfoCopyWith<_CoinSubInfo> get copyWith =>
      __$CoinSubInfoCopyWithImpl<_CoinSubInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CoinSubInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CoinSubInfo &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, price, logo);

  @override
  String toString() {
    return 'CoinSubInfo(price: $price, logo: $logo)';
  }
}

/// @nodoc
abstract mixin class _$CoinSubInfoCopyWith<$Res>
    implements $CoinSubInfoCopyWith<$Res> {
  factory _$CoinSubInfoCopyWith(
          _CoinSubInfo value, $Res Function(_CoinSubInfo) _then) =
      __$CoinSubInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'price') String? price,
      @JsonKey(name: 'logo') String? logo});
}

/// @nodoc
class __$CoinSubInfoCopyWithImpl<$Res> implements _$CoinSubInfoCopyWith<$Res> {
  __$CoinSubInfoCopyWithImpl(this._self, this._then);

  final _CoinSubInfo _self;
  final $Res Function(_CoinSubInfo) _then;

  /// Create a copy of CoinSubInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? price = freezed,
    Object? logo = freezed,
  }) {
    return _then(_CoinSubInfo(
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
