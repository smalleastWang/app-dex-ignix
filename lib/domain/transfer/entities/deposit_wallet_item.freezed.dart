// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deposit_wallet_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DepositWalletItem {
  @JsonKey(name: 'chain_id')
  int? get chainId;
  @JsonKey(name: 'account_id')
  int? get accountId;
  @JsonKey(name: 'address')
  String? get address;
  @JsonKey(name: 'comment')
  String? get comment;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;

  /// Create a copy of DepositWalletItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DepositWalletItemCopyWith<DepositWalletItem> get copyWith =>
      _$DepositWalletItemCopyWithImpl<DepositWalletItem>(
          this as DepositWalletItem, _$identity);

  /// Serializes this DepositWalletItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DepositWalletItem &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, chainId, accountId, address, comment, coinCode, coinName);

  @override
  String toString() {
    return 'DepositWalletItem(chainId: $chainId, accountId: $accountId, address: $address, comment: $comment, coinCode: $coinCode, coinName: $coinName)';
  }
}

/// @nodoc
abstract mixin class $DepositWalletItemCopyWith<$Res> {
  factory $DepositWalletItemCopyWith(
          DepositWalletItem value, $Res Function(DepositWalletItem) _then) =
      _$DepositWalletItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'comment') String? comment,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName});
}

/// @nodoc
class _$DepositWalletItemCopyWithImpl<$Res>
    implements $DepositWalletItemCopyWith<$Res> {
  _$DepositWalletItemCopyWithImpl(this._self, this._then);

  final DepositWalletItem _self;
  final $Res Function(DepositWalletItem) _then;

  /// Create a copy of DepositWalletItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chainId = freezed,
    Object? accountId = freezed,
    Object? address = freezed,
    Object? comment = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
  }) {
    return _then(_self.copyWith(
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DepositWalletItem].
extension DepositWalletItemPatterns on DepositWalletItem {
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
    TResult Function(_DepositWalletItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem() when $default != null:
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
    TResult Function(_DepositWalletItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem():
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
    TResult? Function(_DepositWalletItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem() when $default != null:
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
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'comment') String? comment,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem() when $default != null:
        return $default(_that.chainId, _that.accountId, _that.address,
            _that.comment, _that.coinCode, _that.coinName);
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
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'comment') String? comment,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem():
        return $default(_that.chainId, _that.accountId, _that.address,
            _that.comment, _that.coinCode, _that.coinName);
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
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'account_id') int? accountId,
            @JsonKey(name: 'address') String? address,
            @JsonKey(name: 'comment') String? comment,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DepositWalletItem() when $default != null:
        return $default(_that.chainId, _that.accountId, _that.address,
            _that.comment, _that.coinCode, _that.coinName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DepositWalletItem implements DepositWalletItem {
  const _DepositWalletItem(
      {@JsonKey(name: 'chain_id') this.chainId,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'address') this.address,
      @JsonKey(name: 'comment') this.comment,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName});
  factory _DepositWalletItem.fromJson(Map<String, dynamic> json) =>
      _$DepositWalletItemFromJson(json);

  @override
  @JsonKey(name: 'chain_id')
  final int? chainId;
  @override
  @JsonKey(name: 'account_id')
  final int? accountId;
  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'comment')
  final String? comment;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;

  /// Create a copy of DepositWalletItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DepositWalletItemCopyWith<_DepositWalletItem> get copyWith =>
      __$DepositWalletItemCopyWithImpl<_DepositWalletItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DepositWalletItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DepositWalletItem &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, chainId, accountId, address, comment, coinCode, coinName);

  @override
  String toString() {
    return 'DepositWalletItem(chainId: $chainId, accountId: $accountId, address: $address, comment: $comment, coinCode: $coinCode, coinName: $coinName)';
  }
}

/// @nodoc
abstract mixin class _$DepositWalletItemCopyWith<$Res>
    implements $DepositWalletItemCopyWith<$Res> {
  factory _$DepositWalletItemCopyWith(
          _DepositWalletItem value, $Res Function(_DepositWalletItem) _then) =
      __$DepositWalletItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'comment') String? comment,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName});
}

/// @nodoc
class __$DepositWalletItemCopyWithImpl<$Res>
    implements _$DepositWalletItemCopyWith<$Res> {
  __$DepositWalletItemCopyWithImpl(this._self, this._then);

  final _DepositWalletItem _self;
  final $Res Function(_DepositWalletItem) _then;

  /// Create a copy of DepositWalletItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chainId = freezed,
    Object? accountId = freezed,
    Object? address = freezed,
    Object? comment = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
  }) {
    return _then(_DepositWalletItem(
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
