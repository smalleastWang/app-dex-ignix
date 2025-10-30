// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_coin_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicCoinItem {
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'chain_id')
  int? get chainId;
  @JsonKey(name: 'token_name')
  String? get tokenName;
  @JsonKey(name: 'token_slug')
  String? get tokenSlug;
  @JsonKey(name: 'token_address')
  String? get tokenAddress;
  @JsonKey(name: 'chain_name')
  String? get chainName;
  @JsonKey(name: 'logo')
  String? get logo;
  @JsonKey(name: 'min_deposit')
  String? get minDeposit;

  /// Create a copy of PublicCoinItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicCoinItemCopyWith<PublicCoinItem> get copyWith =>
      _$PublicCoinItemCopyWithImpl<PublicCoinItem>(
          this as PublicCoinItem, _$identity);

  /// Serializes this PublicCoinItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicCoinItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.tokenName, tokenName) ||
                other.tokenName == tokenName) &&
            (identical(other.tokenSlug, tokenSlug) ||
                other.tokenSlug == tokenSlug) &&
            (identical(other.tokenAddress, tokenAddress) ||
                other.tokenAddress == tokenAddress) &&
            (identical(other.chainName, chainName) ||
                other.chainName == chainName) &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.minDeposit, minDeposit) ||
                other.minDeposit == minDeposit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, coinCode, chainId, tokenName,
      tokenSlug, tokenAddress, chainName, logo, minDeposit);

  @override
  String toString() {
    return 'PublicCoinItem(coinCode: $coinCode, chainId: $chainId, tokenName: $tokenName, tokenSlug: $tokenSlug, tokenAddress: $tokenAddress, chainName: $chainName, logo: $logo, minDeposit: $minDeposit)';
  }
}

/// @nodoc
abstract mixin class $PublicCoinItemCopyWith<$Res> {
  factory $PublicCoinItemCopyWith(
          PublicCoinItem value, $Res Function(PublicCoinItem) _then) =
      _$PublicCoinItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'token_name') String? tokenName,
      @JsonKey(name: 'token_slug') String? tokenSlug,
      @JsonKey(name: 'token_address') String? tokenAddress,
      @JsonKey(name: 'chain_name') String? chainName,
      @JsonKey(name: 'logo') String? logo,
      @JsonKey(name: 'min_deposit') String? minDeposit});
}

/// @nodoc
class _$PublicCoinItemCopyWithImpl<$Res>
    implements $PublicCoinItemCopyWith<$Res> {
  _$PublicCoinItemCopyWithImpl(this._self, this._then);

  final PublicCoinItem _self;
  final $Res Function(PublicCoinItem) _then;

  /// Create a copy of PublicCoinItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = freezed,
    Object? chainId = freezed,
    Object? tokenName = freezed,
    Object? tokenSlug = freezed,
    Object? tokenAddress = freezed,
    Object? chainName = freezed,
    Object? logo = freezed,
    Object? minDeposit = freezed,
  }) {
    return _then(_self.copyWith(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      tokenName: freezed == tokenName
          ? _self.tokenName
          : tokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenSlug: freezed == tokenSlug
          ? _self.tokenSlug
          : tokenSlug // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenAddress: freezed == tokenAddress
          ? _self.tokenAddress
          : tokenAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      chainName: freezed == chainName
          ? _self.chainName
          : chainName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
      minDeposit: freezed == minDeposit
          ? _self.minDeposit
          : minDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicCoinItem].
extension PublicCoinItemPatterns on PublicCoinItem {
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
    TResult Function(_PublicCoinItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem() when $default != null:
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
    TResult Function(_PublicCoinItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem():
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
    TResult? Function(_PublicCoinItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem() when $default != null:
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'token_name') String? tokenName,
            @JsonKey(name: 'token_slug') String? tokenSlug,
            @JsonKey(name: 'token_address') String? tokenAddress,
            @JsonKey(name: 'chain_name') String? chainName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'min_deposit') String? minDeposit)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.chainId,
            _that.tokenName,
            _that.tokenSlug,
            _that.tokenAddress,
            _that.chainName,
            _that.logo,
            _that.minDeposit);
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'token_name') String? tokenName,
            @JsonKey(name: 'token_slug') String? tokenSlug,
            @JsonKey(name: 'token_address') String? tokenAddress,
            @JsonKey(name: 'chain_name') String? chainName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'min_deposit') String? minDeposit)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem():
        return $default(
            _that.coinCode,
            _that.chainId,
            _that.tokenName,
            _that.tokenSlug,
            _that.tokenAddress,
            _that.chainName,
            _that.logo,
            _that.minDeposit);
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'chain_id') int? chainId,
            @JsonKey(name: 'token_name') String? tokenName,
            @JsonKey(name: 'token_slug') String? tokenSlug,
            @JsonKey(name: 'token_address') String? tokenAddress,
            @JsonKey(name: 'chain_name') String? chainName,
            @JsonKey(name: 'logo') String? logo,
            @JsonKey(name: 'min_deposit') String? minDeposit)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicCoinItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.chainId,
            _that.tokenName,
            _that.tokenSlug,
            _that.tokenAddress,
            _that.chainName,
            _that.logo,
            _that.minDeposit);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicCoinItem implements PublicCoinItem {
  const _PublicCoinItem(
      {@JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'chain_id') this.chainId,
      @JsonKey(name: 'token_name') this.tokenName,
      @JsonKey(name: 'token_slug') this.tokenSlug,
      @JsonKey(name: 'token_address') this.tokenAddress,
      @JsonKey(name: 'chain_name') this.chainName,
      @JsonKey(name: 'logo') this.logo,
      @JsonKey(name: 'min_deposit') this.minDeposit});
  factory _PublicCoinItem.fromJson(Map<String, dynamic> json) =>
      _$PublicCoinItemFromJson(json);

  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'chain_id')
  final int? chainId;
  @override
  @JsonKey(name: 'token_name')
  final String? tokenName;
  @override
  @JsonKey(name: 'token_slug')
  final String? tokenSlug;
  @override
  @JsonKey(name: 'token_address')
  final String? tokenAddress;
  @override
  @JsonKey(name: 'chain_name')
  final String? chainName;
  @override
  @JsonKey(name: 'logo')
  final String? logo;
  @override
  @JsonKey(name: 'min_deposit')
  final String? minDeposit;

  /// Create a copy of PublicCoinItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicCoinItemCopyWith<_PublicCoinItem> get copyWith =>
      __$PublicCoinItemCopyWithImpl<_PublicCoinItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicCoinItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicCoinItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.tokenName, tokenName) ||
                other.tokenName == tokenName) &&
            (identical(other.tokenSlug, tokenSlug) ||
                other.tokenSlug == tokenSlug) &&
            (identical(other.tokenAddress, tokenAddress) ||
                other.tokenAddress == tokenAddress) &&
            (identical(other.chainName, chainName) ||
                other.chainName == chainName) &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.minDeposit, minDeposit) ||
                other.minDeposit == minDeposit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, coinCode, chainId, tokenName,
      tokenSlug, tokenAddress, chainName, logo, minDeposit);

  @override
  String toString() {
    return 'PublicCoinItem(coinCode: $coinCode, chainId: $chainId, tokenName: $tokenName, tokenSlug: $tokenSlug, tokenAddress: $tokenAddress, chainName: $chainName, logo: $logo, minDeposit: $minDeposit)';
  }
}

/// @nodoc
abstract mixin class _$PublicCoinItemCopyWith<$Res>
    implements $PublicCoinItemCopyWith<$Res> {
  factory _$PublicCoinItemCopyWith(
          _PublicCoinItem value, $Res Function(_PublicCoinItem) _then) =
      __$PublicCoinItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'token_name') String? tokenName,
      @JsonKey(name: 'token_slug') String? tokenSlug,
      @JsonKey(name: 'token_address') String? tokenAddress,
      @JsonKey(name: 'chain_name') String? chainName,
      @JsonKey(name: 'logo') String? logo,
      @JsonKey(name: 'min_deposit') String? minDeposit});
}

/// @nodoc
class __$PublicCoinItemCopyWithImpl<$Res>
    implements _$PublicCoinItemCopyWith<$Res> {
  __$PublicCoinItemCopyWithImpl(this._self, this._then);

  final _PublicCoinItem _self;
  final $Res Function(_PublicCoinItem) _then;

  /// Create a copy of PublicCoinItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = freezed,
    Object? chainId = freezed,
    Object? tokenName = freezed,
    Object? tokenSlug = freezed,
    Object? tokenAddress = freezed,
    Object? chainName = freezed,
    Object? logo = freezed,
    Object? minDeposit = freezed,
  }) {
    return _then(_PublicCoinItem(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      tokenName: freezed == tokenName
          ? _self.tokenName
          : tokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenSlug: freezed == tokenSlug
          ? _self.tokenSlug
          : tokenSlug // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenAddress: freezed == tokenAddress
          ? _self.tokenAddress
          : tokenAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      chainName: freezed == chainName
          ? _self.chainName
          : chainName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
      minDeposit: freezed == minDeposit
          ? _self.minDeposit
          : minDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
