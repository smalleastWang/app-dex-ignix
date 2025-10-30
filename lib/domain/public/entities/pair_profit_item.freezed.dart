// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pair_profit_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PairProfitItem {
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'symbol')
  String? get symbol;
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;
  @JsonKey(name: 'total_size')
  String? get totalSize;
  @JsonKey(name: 'share_profit')
  String? get shareProfit;
  @JsonKey(name: 'fee_rate')
  String? get feeRate;
  @JsonKey(name: 'fee_saved')
  String? get feeSaved;

  /// Create a copy of PairProfitItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PairProfitItemCopyWith<PairProfitItem> get copyWith =>
      _$PairProfitItemCopyWithImpl<PairProfitItem>(
          this as PairProfitItem, _$identity);

  /// Serializes this PairProfitItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairProfitItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.shareProfit, shareProfit) ||
                other.shareProfit == shareProfit) &&
            (identical(other.feeRate, feeRate) || other.feeRate == feeRate) &&
            (identical(other.feeSaved, feeSaved) ||
                other.feeSaved == feeSaved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, symbol, pairLogo,
      totalSize, shareProfit, feeRate, feeSaved);

  @override
  String toString() {
    return 'PairProfitItem(pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, totalSize: $totalSize, shareProfit: $shareProfit, feeRate: $feeRate, feeSaved: $feeSaved)';
  }
}

/// @nodoc
abstract mixin class $PairProfitItemCopyWith<$Res> {
  factory $PairProfitItemCopyWith(
          PairProfitItem value, $Res Function(PairProfitItem) _then) =
      _$PairProfitItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'share_profit') String? shareProfit,
      @JsonKey(name: 'fee_rate') String? feeRate,
      @JsonKey(name: 'fee_saved') String? feeSaved});
}

/// @nodoc
class _$PairProfitItemCopyWithImpl<$Res>
    implements $PairProfitItemCopyWith<$Res> {
  _$PairProfitItemCopyWithImpl(this._self, this._then);

  final PairProfitItem _self;
  final $Res Function(PairProfitItem) _then;

  /// Create a copy of PairProfitItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? totalSize = freezed,
    Object? shareProfit = freezed,
    Object? feeRate = freezed,
    Object? feeSaved = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      shareProfit: freezed == shareProfit
          ? _self.shareProfit
          : shareProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      feeRate: freezed == feeRate
          ? _self.feeRate
          : feeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      feeSaved: freezed == feeSaved
          ? _self.feeSaved
          : feeSaved // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PairProfitItem].
extension PairProfitItemPatterns on PairProfitItem {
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
    TResult Function(_PairProfitItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem() when $default != null:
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
    TResult Function(_PairProfitItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem():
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
    TResult? Function(_PairProfitItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem() when $default != null:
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'share_profit') String? shareProfit,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'fee_saved') String? feeSaved)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem() when $default != null:
        return $default(_that.pairId, _that.symbol, _that.pairLogo,
            _that.totalSize, _that.shareProfit, _that.feeRate, _that.feeSaved);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'share_profit') String? shareProfit,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'fee_saved') String? feeSaved)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem():
        return $default(_that.pairId, _that.symbol, _that.pairLogo,
            _that.totalSize, _that.shareProfit, _that.feeRate, _that.feeSaved);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'share_profit') String? shareProfit,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'fee_saved') String? feeSaved)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairProfitItem() when $default != null:
        return $default(_that.pairId, _that.symbol, _that.pairLogo,
            _that.totalSize, _that.shareProfit, _that.feeRate, _that.feeSaved);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PairProfitItem implements PairProfitItem {
  const _PairProfitItem(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'total_size') this.totalSize,
      @JsonKey(name: 'share_profit') this.shareProfit,
      @JsonKey(name: 'fee_rate') this.feeRate,
      @JsonKey(name: 'fee_saved') this.feeSaved});
  factory _PairProfitItem.fromJson(Map<String, dynamic> json) =>
      _$PairProfitItemFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'symbol')
  final String? symbol;
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;
  @override
  @JsonKey(name: 'total_size')
  final String? totalSize;
  @override
  @JsonKey(name: 'share_profit')
  final String? shareProfit;
  @override
  @JsonKey(name: 'fee_rate')
  final String? feeRate;
  @override
  @JsonKey(name: 'fee_saved')
  final String? feeSaved;

  /// Create a copy of PairProfitItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PairProfitItemCopyWith<_PairProfitItem> get copyWith =>
      __$PairProfitItemCopyWithImpl<_PairProfitItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PairProfitItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PairProfitItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.shareProfit, shareProfit) ||
                other.shareProfit == shareProfit) &&
            (identical(other.feeRate, feeRate) || other.feeRate == feeRate) &&
            (identical(other.feeSaved, feeSaved) ||
                other.feeSaved == feeSaved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, symbol, pairLogo,
      totalSize, shareProfit, feeRate, feeSaved);

  @override
  String toString() {
    return 'PairProfitItem(pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, totalSize: $totalSize, shareProfit: $shareProfit, feeRate: $feeRate, feeSaved: $feeSaved)';
  }
}

/// @nodoc
abstract mixin class _$PairProfitItemCopyWith<$Res>
    implements $PairProfitItemCopyWith<$Res> {
  factory _$PairProfitItemCopyWith(
          _PairProfitItem value, $Res Function(_PairProfitItem) _then) =
      __$PairProfitItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'share_profit') String? shareProfit,
      @JsonKey(name: 'fee_rate') String? feeRate,
      @JsonKey(name: 'fee_saved') String? feeSaved});
}

/// @nodoc
class __$PairProfitItemCopyWithImpl<$Res>
    implements _$PairProfitItemCopyWith<$Res> {
  __$PairProfitItemCopyWithImpl(this._self, this._then);

  final _PairProfitItem _self;
  final $Res Function(_PairProfitItem) _then;

  /// Create a copy of PairProfitItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? totalSize = freezed,
    Object? shareProfit = freezed,
    Object? feeRate = freezed,
    Object? feeSaved = freezed,
  }) {
    return _then(_PairProfitItem(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      shareProfit: freezed == shareProfit
          ? _self.shareProfit
          : shareProfit // ignore: cast_nullable_to_non_nullable
              as String?,
      feeRate: freezed == feeRate
          ? _self.feeRate
          : feeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      feeSaved: freezed == feeSaved
          ? _self.feeSaved
          : feeSaved // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
