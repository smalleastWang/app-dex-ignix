// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pair_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PairListItem {
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'base_token')
  String? get baseToken;
  @JsonKey(name: 'quote_token')
  String? get quoteToken;
  @JsonKey(name: 'base_token_logo')
  String? get baseTokenLogo;
  @JsonKey(name: 'base_token_name')
  String? get baseTokenName;
  @JsonKey(name: 'volume_24h')
  String? get volume24h;
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'c')
  String? get c;
  @JsonKey(name: 'max_leverage')
  int? get maxLeverage;
  @JsonKey(name: 'avg_order_book_fee')
  String? get avgOrderBookFee;
  @JsonKey(name: 'funding_fee_interval')
  int? get fundingFeeInterval;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'ff')
  String? get ff;

  /// Create a copy of PairListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PairListItemCopyWith<PairListItem> get copyWith =>
      _$PairListItemCopyWithImpl<PairListItem>(
          this as PairListItem, _$identity);

  /// Serializes this PairListItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairListItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.quoteToken, quoteToken) ||
                other.quoteToken == quoteToken) &&
            (identical(other.baseTokenLogo, baseTokenLogo) ||
                other.baseTokenLogo == baseTokenLogo) &&
            (identical(other.baseTokenName, baseTokenName) ||
                other.baseTokenName == baseTokenName) &&
            (identical(other.volume24h, volume24h) ||
                other.volume24h == volume24h) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.avgOrderBookFee, avgOrderBookFee) ||
                other.avgOrderBookFee == avgOrderBookFee) &&
            (identical(other.fundingFeeInterval, fundingFeeInterval) ||
                other.fundingFeeInterval == fundingFeeInterval) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.ff, ff) || other.ff == ff));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      baseToken,
      quoteToken,
      baseTokenLogo,
      baseTokenName,
      volume24h,
      price,
      c,
      maxLeverage,
      avgOrderBookFee,
      fundingFeeInterval,
      createdAt,
      ff);

  @override
  String toString() {
    return 'PairListItem(pairId: $pairId, baseToken: $baseToken, quoteToken: $quoteToken, baseTokenLogo: $baseTokenLogo, baseTokenName: $baseTokenName, volume24h: $volume24h, price: $price, c: $c, maxLeverage: $maxLeverage, avgOrderBookFee: $avgOrderBookFee, fundingFeeInterval: $fundingFeeInterval, createdAt: $createdAt, ff: $ff)';
  }
}

/// @nodoc
abstract mixin class $PairListItemCopyWith<$Res> {
  factory $PairListItemCopyWith(
          PairListItem value, $Res Function(PairListItem) _then) =
      _$PairListItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'base_token') String? baseToken,
      @JsonKey(name: 'quote_token') String? quoteToken,
      @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
      @JsonKey(name: 'base_token_name') String? baseTokenName,
      @JsonKey(name: 'volume_24h') String? volume24h,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'c') String? c,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
      @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'ff') String? ff});
}

/// @nodoc
class _$PairListItemCopyWithImpl<$Res> implements $PairListItemCopyWith<$Res> {
  _$PairListItemCopyWithImpl(this._self, this._then);

  final PairListItem _self;
  final $Res Function(PairListItem) _then;

  /// Create a copy of PairListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? baseToken = freezed,
    Object? quoteToken = freezed,
    Object? baseTokenLogo = freezed,
    Object? baseTokenName = freezed,
    Object? volume24h = freezed,
    Object? price = freezed,
    Object? c = freezed,
    Object? maxLeverage = freezed,
    Object? avgOrderBookFee = freezed,
    Object? fundingFeeInterval = freezed,
    Object? createdAt = freezed,
    Object? ff = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      quoteToken: freezed == quoteToken
          ? _self.quoteToken
          : quoteToken // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenLogo: freezed == baseTokenLogo
          ? _self.baseTokenLogo
          : baseTokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenName: freezed == baseTokenName
          ? _self.baseTokenName
          : baseTokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      volume24h: freezed == volume24h
          ? _self.volume24h
          : volume24h // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      avgOrderBookFee: freezed == avgOrderBookFee
          ? _self.avgOrderBookFee
          : avgOrderBookFee // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFeeInterval: freezed == fundingFeeInterval
          ? _self.fundingFeeInterval
          : fundingFeeInterval // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PairListItem].
extension PairListItemPatterns on PairListItem {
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
    TResult Function(_PairListItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairListItem() when $default != null:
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
    TResult Function(_PairListItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairListItem():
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
    TResult? Function(_PairListItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairListItem() when $default != null:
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'quote_token') String? quoteToken,
            @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
            @JsonKey(name: 'base_token_name') String? baseTokenName,
            @JsonKey(name: 'volume_24h') String? volume24h,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
            @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'ff') String? ff)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairListItem() when $default != null:
        return $default(
            _that.pairId,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.baseTokenName,
            _that.volume24h,
            _that.price,
            _that.c,
            _that.maxLeverage,
            _that.avgOrderBookFee,
            _that.fundingFeeInterval,
            _that.createdAt,
            _that.ff);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'quote_token') String? quoteToken,
            @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
            @JsonKey(name: 'base_token_name') String? baseTokenName,
            @JsonKey(name: 'volume_24h') String? volume24h,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
            @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'ff') String? ff)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairListItem():
        return $default(
            _that.pairId,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.baseTokenName,
            _that.volume24h,
            _that.price,
            _that.c,
            _that.maxLeverage,
            _that.avgOrderBookFee,
            _that.fundingFeeInterval,
            _that.createdAt,
            _that.ff);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'quote_token') String? quoteToken,
            @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
            @JsonKey(name: 'base_token_name') String? baseTokenName,
            @JsonKey(name: 'volume_24h') String? volume24h,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'c') String? c,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
            @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'ff') String? ff)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairListItem() when $default != null:
        return $default(
            _that.pairId,
            _that.baseToken,
            _that.quoteToken,
            _that.baseTokenLogo,
            _that.baseTokenName,
            _that.volume24h,
            _that.price,
            _that.c,
            _that.maxLeverage,
            _that.avgOrderBookFee,
            _that.fundingFeeInterval,
            _that.createdAt,
            _that.ff);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PairListItem implements PairListItem {
  const _PairListItem(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'base_token') this.baseToken,
      @JsonKey(name: 'quote_token') this.quoteToken,
      @JsonKey(name: 'base_token_logo') this.baseTokenLogo,
      @JsonKey(name: 'base_token_name') this.baseTokenName,
      @JsonKey(name: 'volume_24h') this.volume24h,
      @JsonKey(name: 'price') this.price,
      @JsonKey(name: 'c') this.c,
      @JsonKey(name: 'max_leverage') this.maxLeverage,
      @JsonKey(name: 'avg_order_book_fee') this.avgOrderBookFee,
      @JsonKey(name: 'funding_fee_interval') this.fundingFeeInterval,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'ff') this.ff = "0"});
  factory _PairListItem.fromJson(Map<String, dynamic> json) =>
      _$PairListItemFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'base_token')
  final String? baseToken;
  @override
  @JsonKey(name: 'quote_token')
  final String? quoteToken;
  @override
  @JsonKey(name: 'base_token_logo')
  final String? baseTokenLogo;
  @override
  @JsonKey(name: 'base_token_name')
  final String? baseTokenName;
  @override
  @JsonKey(name: 'volume_24h')
  final String? volume24h;
  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'c')
  final String? c;
  @override
  @JsonKey(name: 'max_leverage')
  final int? maxLeverage;
  @override
  @JsonKey(name: 'avg_order_book_fee')
  final String? avgOrderBookFee;
  @override
  @JsonKey(name: 'funding_fee_interval')
  final int? fundingFeeInterval;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'ff')
  final String? ff;

  /// Create a copy of PairListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PairListItemCopyWith<_PairListItem> get copyWith =>
      __$PairListItemCopyWithImpl<_PairListItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PairListItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PairListItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.quoteToken, quoteToken) ||
                other.quoteToken == quoteToken) &&
            (identical(other.baseTokenLogo, baseTokenLogo) ||
                other.baseTokenLogo == baseTokenLogo) &&
            (identical(other.baseTokenName, baseTokenName) ||
                other.baseTokenName == baseTokenName) &&
            (identical(other.volume24h, volume24h) ||
                other.volume24h == volume24h) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.avgOrderBookFee, avgOrderBookFee) ||
                other.avgOrderBookFee == avgOrderBookFee) &&
            (identical(other.fundingFeeInterval, fundingFeeInterval) ||
                other.fundingFeeInterval == fundingFeeInterval) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.ff, ff) || other.ff == ff));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      baseToken,
      quoteToken,
      baseTokenLogo,
      baseTokenName,
      volume24h,
      price,
      c,
      maxLeverage,
      avgOrderBookFee,
      fundingFeeInterval,
      createdAt,
      ff);

  @override
  String toString() {
    return 'PairListItem(pairId: $pairId, baseToken: $baseToken, quoteToken: $quoteToken, baseTokenLogo: $baseTokenLogo, baseTokenName: $baseTokenName, volume24h: $volume24h, price: $price, c: $c, maxLeverage: $maxLeverage, avgOrderBookFee: $avgOrderBookFee, fundingFeeInterval: $fundingFeeInterval, createdAt: $createdAt, ff: $ff)';
  }
}

/// @nodoc
abstract mixin class _$PairListItemCopyWith<$Res>
    implements $PairListItemCopyWith<$Res> {
  factory _$PairListItemCopyWith(
          _PairListItem value, $Res Function(_PairListItem) _then) =
      __$PairListItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'base_token') String? baseToken,
      @JsonKey(name: 'quote_token') String? quoteToken,
      @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
      @JsonKey(name: 'base_token_name') String? baseTokenName,
      @JsonKey(name: 'volume_24h') String? volume24h,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'c') String? c,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
      @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'ff') String? ff});
}

/// @nodoc
class __$PairListItemCopyWithImpl<$Res>
    implements _$PairListItemCopyWith<$Res> {
  __$PairListItemCopyWithImpl(this._self, this._then);

  final _PairListItem _self;
  final $Res Function(_PairListItem) _then;

  /// Create a copy of PairListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? baseToken = freezed,
    Object? quoteToken = freezed,
    Object? baseTokenLogo = freezed,
    Object? baseTokenName = freezed,
    Object? volume24h = freezed,
    Object? price = freezed,
    Object? c = freezed,
    Object? maxLeverage = freezed,
    Object? avgOrderBookFee = freezed,
    Object? fundingFeeInterval = freezed,
    Object? createdAt = freezed,
    Object? ff = freezed,
  }) {
    return _then(_PairListItem(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      quoteToken: freezed == quoteToken
          ? _self.quoteToken
          : quoteToken // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenLogo: freezed == baseTokenLogo
          ? _self.baseTokenLogo
          : baseTokenLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      baseTokenName: freezed == baseTokenName
          ? _self.baseTokenName
          : baseTokenName // ignore: cast_nullable_to_non_nullable
              as String?,
      volume24h: freezed == volume24h
          ? _self.volume24h
          : volume24h // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      c: freezed == c
          ? _self.c
          : c // ignore: cast_nullable_to_non_nullable
              as String?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      avgOrderBookFee: freezed == avgOrderBookFee
          ? _self.avgOrderBookFee
          : avgOrderBookFee // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFeeInterval: freezed == fundingFeeInterval
          ? _self.fundingFeeInterval
          : fundingFeeInterval // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      ff: freezed == ff
          ? _self.ff
          : ff // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
