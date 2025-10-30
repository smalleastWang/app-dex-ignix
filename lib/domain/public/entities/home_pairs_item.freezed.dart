// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_pairs_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomePairsItem {
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'pair_name')
  String? get pairName;
  @JsonKey(name: 'base_token')
  String? get baseToken;
  @JsonKey(name: 'last_price')
  String? get lastPrice;
  @JsonKey(name: 'change_24_h')
  String? get change24H;
  @JsonKey(name: 'chart_points')
  List<String>? get chartPoints;

  /// Create a copy of HomePairsItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomePairsItemCopyWith<HomePairsItem> get copyWith =>
      _$HomePairsItemCopyWithImpl<HomePairsItem>(
          this as HomePairsItem, _$identity);

  /// Serializes this HomePairsItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomePairsItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.lastPrice, lastPrice) ||
                other.lastPrice == lastPrice) &&
            (identical(other.change24H, change24H) ||
                other.change24H == change24H) &&
            const DeepCollectionEquality()
                .equals(other.chartPoints, chartPoints));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, pairName, baseToken,
      lastPrice, change24H, const DeepCollectionEquality().hash(chartPoints));

  @override
  String toString() {
    return 'HomePairsItem(pairId: $pairId, pairName: $pairName, baseToken: $baseToken, lastPrice: $lastPrice, change24H: $change24H, chartPoints: $chartPoints)';
  }
}

/// @nodoc
abstract mixin class $HomePairsItemCopyWith<$Res> {
  factory $HomePairsItemCopyWith(
          HomePairsItem value, $Res Function(HomePairsItem) _then) =
      _$HomePairsItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'base_token') String? baseToken,
      @JsonKey(name: 'last_price') String? lastPrice,
      @JsonKey(name: 'change_24_h') String? change24H,
      @JsonKey(name: 'chart_points') List<String>? chartPoints});
}

/// @nodoc
class _$HomePairsItemCopyWithImpl<$Res>
    implements $HomePairsItemCopyWith<$Res> {
  _$HomePairsItemCopyWithImpl(this._self, this._then);

  final HomePairsItem _self;
  final $Res Function(HomePairsItem) _then;

  /// Create a copy of HomePairsItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? baseToken = freezed,
    Object? lastPrice = freezed,
    Object? change24H = freezed,
    Object? chartPoints = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPrice: freezed == lastPrice
          ? _self.lastPrice
          : lastPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      change24H: freezed == change24H
          ? _self.change24H
          : change24H // ignore: cast_nullable_to_non_nullable
              as String?,
      chartPoints: freezed == chartPoints
          ? _self.chartPoints
          : chartPoints // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [HomePairsItem].
extension HomePairsItemPatterns on HomePairsItem {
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
    TResult Function(_HomePairsItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem() when $default != null:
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
    TResult Function(_HomePairsItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem():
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
    TResult? Function(_HomePairsItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem() when $default != null:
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
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'last_price') String? lastPrice,
            @JsonKey(name: 'change_24_h') String? change24H,
            @JsonKey(name: 'chart_points') List<String>? chartPoints)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem() when $default != null:
        return $default(_that.pairId, _that.pairName, _that.baseToken,
            _that.lastPrice, _that.change24H, _that.chartPoints);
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
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'last_price') String? lastPrice,
            @JsonKey(name: 'change_24_h') String? change24H,
            @JsonKey(name: 'chart_points') List<String>? chartPoints)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem():
        return $default(_that.pairId, _that.pairName, _that.baseToken,
            _that.lastPrice, _that.change24H, _that.chartPoints);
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
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'base_token') String? baseToken,
            @JsonKey(name: 'last_price') String? lastPrice,
            @JsonKey(name: 'change_24_h') String? change24H,
            @JsonKey(name: 'chart_points') List<String>? chartPoints)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePairsItem() when $default != null:
        return $default(_that.pairId, _that.pairName, _that.baseToken,
            _that.lastPrice, _that.change24H, _that.chartPoints);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HomePairsItem implements HomePairsItem {
  const _HomePairsItem(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'pair_name') this.pairName,
      @JsonKey(name: 'base_token') this.baseToken,
      @JsonKey(name: 'last_price') this.lastPrice,
      @JsonKey(name: 'change_24_h') this.change24H,
      @JsonKey(name: 'chart_points') final List<String>? chartPoints})
      : _chartPoints = chartPoints;
  factory _HomePairsItem.fromJson(Map<String, dynamic> json) =>
      _$HomePairsItemFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'pair_name')
  final String? pairName;
  @override
  @JsonKey(name: 'base_token')
  final String? baseToken;
  @override
  @JsonKey(name: 'last_price')
  final String? lastPrice;
  @override
  @JsonKey(name: 'change_24_h')
  final String? change24H;
  final List<String>? _chartPoints;
  @override
  @JsonKey(name: 'chart_points')
  List<String>? get chartPoints {
    final value = _chartPoints;
    if (value == null) return null;
    if (_chartPoints is EqualUnmodifiableListView) return _chartPoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of HomePairsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HomePairsItemCopyWith<_HomePairsItem> get copyWith =>
      __$HomePairsItemCopyWithImpl<_HomePairsItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HomePairsItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HomePairsItem &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.baseToken, baseToken) ||
                other.baseToken == baseToken) &&
            (identical(other.lastPrice, lastPrice) ||
                other.lastPrice == lastPrice) &&
            (identical(other.change24H, change24H) ||
                other.change24H == change24H) &&
            const DeepCollectionEquality()
                .equals(other._chartPoints, _chartPoints));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, pairName, baseToken,
      lastPrice, change24H, const DeepCollectionEquality().hash(_chartPoints));

  @override
  String toString() {
    return 'HomePairsItem(pairId: $pairId, pairName: $pairName, baseToken: $baseToken, lastPrice: $lastPrice, change24H: $change24H, chartPoints: $chartPoints)';
  }
}

/// @nodoc
abstract mixin class _$HomePairsItemCopyWith<$Res>
    implements $HomePairsItemCopyWith<$Res> {
  factory _$HomePairsItemCopyWith(
          _HomePairsItem value, $Res Function(_HomePairsItem) _then) =
      __$HomePairsItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'base_token') String? baseToken,
      @JsonKey(name: 'last_price') String? lastPrice,
      @JsonKey(name: 'change_24_h') String? change24H,
      @JsonKey(name: 'chart_points') List<String>? chartPoints});
}

/// @nodoc
class __$HomePairsItemCopyWithImpl<$Res>
    implements _$HomePairsItemCopyWith<$Res> {
  __$HomePairsItemCopyWithImpl(this._self, this._then);

  final _HomePairsItem _self;
  final $Res Function(_HomePairsItem) _then;

  /// Create a copy of HomePairsItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? baseToken = freezed,
    Object? lastPrice = freezed,
    Object? change24H = freezed,
    Object? chartPoints = freezed,
  }) {
    return _then(_HomePairsItem(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      baseToken: freezed == baseToken
          ? _self.baseToken
          : baseToken // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPrice: freezed == lastPrice
          ? _self.lastPrice
          : lastPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      change24H: freezed == change24H
          ? _self.change24H
          : change24H // ignore: cast_nullable_to_non_nullable
              as String?,
      chartPoints: freezed == chartPoints
          ? _self._chartPoints
          : chartPoints // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

// dart format on
