// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trading_configs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TradingConfigs {
  @JsonKey(name: 'max_add_margin')
  String? get maxAddMargin;
  @JsonKey(name: 'min_remove_margin')
  String? get minRemoveMargin;
  @JsonKey(name: 'liquidate_configs')
  LiquidateConfigs? get liquidateConfigs;
  @JsonKey(name: 'is_shareprofit_active')
  bool? get isShareProfitActive;
  @JsonKey(name: 'shareprofit_configs')
  ShareProfitConfigs? get shareProfitConfigs;

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradingConfigsCopyWith<TradingConfigs> get copyWith =>
      _$TradingConfigsCopyWithImpl<TradingConfigs>(
          this as TradingConfigs, _$identity);

  /// Serializes this TradingConfigs to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradingConfigs &&
            (identical(other.maxAddMargin, maxAddMargin) ||
                other.maxAddMargin == maxAddMargin) &&
            (identical(other.minRemoveMargin, minRemoveMargin) ||
                other.minRemoveMargin == minRemoveMargin) &&
            (identical(other.liquidateConfigs, liquidateConfigs) ||
                other.liquidateConfigs == liquidateConfigs) &&
            (identical(other.isShareProfitActive, isShareProfitActive) ||
                other.isShareProfitActive == isShareProfitActive) &&
            (identical(other.shareProfitConfigs, shareProfitConfigs) ||
                other.shareProfitConfigs == shareProfitConfigs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, maxAddMargin, minRemoveMargin,
      liquidateConfigs, isShareProfitActive, shareProfitConfigs);

  @override
  String toString() {
    return 'TradingConfigs(maxAddMargin: $maxAddMargin, minRemoveMargin: $minRemoveMargin, liquidateConfigs: $liquidateConfigs, isShareProfitActive: $isShareProfitActive, shareProfitConfigs: $shareProfitConfigs)';
  }
}

/// @nodoc
abstract mixin class $TradingConfigsCopyWith<$Res> {
  factory $TradingConfigsCopyWith(
          TradingConfigs value, $Res Function(TradingConfigs) _then) =
      _$TradingConfigsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'max_add_margin') String? maxAddMargin,
      @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
      @JsonKey(name: 'liquidate_configs') LiquidateConfigs? liquidateConfigs,
      @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
      @JsonKey(name: 'shareprofit_configs')
      ShareProfitConfigs? shareProfitConfigs});

  $LiquidateConfigsCopyWith<$Res>? get liquidateConfigs;
  $ShareProfitConfigsCopyWith<$Res>? get shareProfitConfigs;
}

/// @nodoc
class _$TradingConfigsCopyWithImpl<$Res>
    implements $TradingConfigsCopyWith<$Res> {
  _$TradingConfigsCopyWithImpl(this._self, this._then);

  final TradingConfigs _self;
  final $Res Function(TradingConfigs) _then;

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? maxAddMargin = freezed,
    Object? minRemoveMargin = freezed,
    Object? liquidateConfigs = freezed,
    Object? isShareProfitActive = freezed,
    Object? shareProfitConfigs = freezed,
  }) {
    return _then(_self.copyWith(
      maxAddMargin: freezed == maxAddMargin
          ? _self.maxAddMargin
          : maxAddMargin // ignore: cast_nullable_to_non_nullable
              as String?,
      minRemoveMargin: freezed == minRemoveMargin
          ? _self.minRemoveMargin
          : minRemoveMargin // ignore: cast_nullable_to_non_nullable
              as String?,
      liquidateConfigs: freezed == liquidateConfigs
          ? _self.liquidateConfigs
          : liquidateConfigs // ignore: cast_nullable_to_non_nullable
              as LiquidateConfigs?,
      isShareProfitActive: freezed == isShareProfitActive
          ? _self.isShareProfitActive
          : isShareProfitActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      shareProfitConfigs: freezed == shareProfitConfigs
          ? _self.shareProfitConfigs
          : shareProfitConfigs // ignore: cast_nullable_to_non_nullable
              as ShareProfitConfigs?,
    ));
  }

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LiquidateConfigsCopyWith<$Res>? get liquidateConfigs {
    if (_self.liquidateConfigs == null) {
      return null;
    }

    return $LiquidateConfigsCopyWith<$Res>(_self.liquidateConfigs!, (value) {
      return _then(_self.copyWith(liquidateConfigs: value));
    });
  }

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShareProfitConfigsCopyWith<$Res>? get shareProfitConfigs {
    if (_self.shareProfitConfigs == null) {
      return null;
    }

    return $ShareProfitConfigsCopyWith<$Res>(_self.shareProfitConfigs!,
        (value) {
      return _then(_self.copyWith(shareProfitConfigs: value));
    });
  }
}

/// Adds pattern-matching-related methods to [TradingConfigs].
extension TradingConfigsPatterns on TradingConfigs {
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
    TResult Function(_TradingConfigs value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs() when $default != null:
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
    TResult Function(_TradingConfigs value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs():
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
    TResult? Function(_TradingConfigs value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs() when $default != null:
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
            @JsonKey(name: 'max_add_margin') String? maxAddMargin,
            @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
            @JsonKey(name: 'liquidate_configs')
            LiquidateConfigs? liquidateConfigs,
            @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
            @JsonKey(name: 'shareprofit_configs')
            ShareProfitConfigs? shareProfitConfigs)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs() when $default != null:
        return $default(
            _that.maxAddMargin,
            _that.minRemoveMargin,
            _that.liquidateConfigs,
            _that.isShareProfitActive,
            _that.shareProfitConfigs);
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
            @JsonKey(name: 'max_add_margin') String? maxAddMargin,
            @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
            @JsonKey(name: 'liquidate_configs')
            LiquidateConfigs? liquidateConfigs,
            @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
            @JsonKey(name: 'shareprofit_configs')
            ShareProfitConfigs? shareProfitConfigs)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs():
        return $default(
            _that.maxAddMargin,
            _that.minRemoveMargin,
            _that.liquidateConfigs,
            _that.isShareProfitActive,
            _that.shareProfitConfigs);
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
            @JsonKey(name: 'max_add_margin') String? maxAddMargin,
            @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
            @JsonKey(name: 'liquidate_configs')
            LiquidateConfigs? liquidateConfigs,
            @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
            @JsonKey(name: 'shareprofit_configs')
            ShareProfitConfigs? shareProfitConfigs)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradingConfigs() when $default != null:
        return $default(
            _that.maxAddMargin,
            _that.minRemoveMargin,
            _that.liquidateConfigs,
            _that.isShareProfitActive,
            _that.shareProfitConfigs);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TradingConfigs implements TradingConfigs {
  const _TradingConfigs(
      {@JsonKey(name: 'max_add_margin') this.maxAddMargin,
      @JsonKey(name: 'min_remove_margin') this.minRemoveMargin,
      @JsonKey(name: 'liquidate_configs') this.liquidateConfigs,
      @JsonKey(name: 'is_shareprofit_active') this.isShareProfitActive,
      @JsonKey(name: 'shareprofit_configs') this.shareProfitConfigs});
  factory _TradingConfigs.fromJson(Map<String, dynamic> json) =>
      _$TradingConfigsFromJson(json);

  @override
  @JsonKey(name: 'max_add_margin')
  final String? maxAddMargin;
  @override
  @JsonKey(name: 'min_remove_margin')
  final String? minRemoveMargin;
  @override
  @JsonKey(name: 'liquidate_configs')
  final LiquidateConfigs? liquidateConfigs;
  @override
  @JsonKey(name: 'is_shareprofit_active')
  final bool? isShareProfitActive;
  @override
  @JsonKey(name: 'shareprofit_configs')
  final ShareProfitConfigs? shareProfitConfigs;

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradingConfigsCopyWith<_TradingConfigs> get copyWith =>
      __$TradingConfigsCopyWithImpl<_TradingConfigs>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TradingConfigsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradingConfigs &&
            (identical(other.maxAddMargin, maxAddMargin) ||
                other.maxAddMargin == maxAddMargin) &&
            (identical(other.minRemoveMargin, minRemoveMargin) ||
                other.minRemoveMargin == minRemoveMargin) &&
            (identical(other.liquidateConfigs, liquidateConfigs) ||
                other.liquidateConfigs == liquidateConfigs) &&
            (identical(other.isShareProfitActive, isShareProfitActive) ||
                other.isShareProfitActive == isShareProfitActive) &&
            (identical(other.shareProfitConfigs, shareProfitConfigs) ||
                other.shareProfitConfigs == shareProfitConfigs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, maxAddMargin, minRemoveMargin,
      liquidateConfigs, isShareProfitActive, shareProfitConfigs);

  @override
  String toString() {
    return 'TradingConfigs(maxAddMargin: $maxAddMargin, minRemoveMargin: $minRemoveMargin, liquidateConfigs: $liquidateConfigs, isShareProfitActive: $isShareProfitActive, shareProfitConfigs: $shareProfitConfigs)';
  }
}

/// @nodoc
abstract mixin class _$TradingConfigsCopyWith<$Res>
    implements $TradingConfigsCopyWith<$Res> {
  factory _$TradingConfigsCopyWith(
          _TradingConfigs value, $Res Function(_TradingConfigs) _then) =
      __$TradingConfigsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'max_add_margin') String? maxAddMargin,
      @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
      @JsonKey(name: 'liquidate_configs') LiquidateConfigs? liquidateConfigs,
      @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
      @JsonKey(name: 'shareprofit_configs')
      ShareProfitConfigs? shareProfitConfigs});

  @override
  $LiquidateConfigsCopyWith<$Res>? get liquidateConfigs;
  @override
  $ShareProfitConfigsCopyWith<$Res>? get shareProfitConfigs;
}

/// @nodoc
class __$TradingConfigsCopyWithImpl<$Res>
    implements _$TradingConfigsCopyWith<$Res> {
  __$TradingConfigsCopyWithImpl(this._self, this._then);

  final _TradingConfigs _self;
  final $Res Function(_TradingConfigs) _then;

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? maxAddMargin = freezed,
    Object? minRemoveMargin = freezed,
    Object? liquidateConfigs = freezed,
    Object? isShareProfitActive = freezed,
    Object? shareProfitConfigs = freezed,
  }) {
    return _then(_TradingConfigs(
      maxAddMargin: freezed == maxAddMargin
          ? _self.maxAddMargin
          : maxAddMargin // ignore: cast_nullable_to_non_nullable
              as String?,
      minRemoveMargin: freezed == minRemoveMargin
          ? _self.minRemoveMargin
          : minRemoveMargin // ignore: cast_nullable_to_non_nullable
              as String?,
      liquidateConfigs: freezed == liquidateConfigs
          ? _self.liquidateConfigs
          : liquidateConfigs // ignore: cast_nullable_to_non_nullable
              as LiquidateConfigs?,
      isShareProfitActive: freezed == isShareProfitActive
          ? _self.isShareProfitActive
          : isShareProfitActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      shareProfitConfigs: freezed == shareProfitConfigs
          ? _self.shareProfitConfigs
          : shareProfitConfigs // ignore: cast_nullable_to_non_nullable
              as ShareProfitConfigs?,
    ));
  }

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LiquidateConfigsCopyWith<$Res>? get liquidateConfigs {
    if (_self.liquidateConfigs == null) {
      return null;
    }

    return $LiquidateConfigsCopyWith<$Res>(_self.liquidateConfigs!, (value) {
      return _then(_self.copyWith(liquidateConfigs: value));
    });
  }

  /// Create a copy of TradingConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShareProfitConfigsCopyWith<$Res>? get shareProfitConfigs {
    if (_self.shareProfitConfigs == null) {
      return null;
    }

    return $ShareProfitConfigsCopyWith<$Res>(_self.shareProfitConfigs!,
        (value) {
      return _then(_self.copyWith(shareProfitConfigs: value));
    });
  }
}

/// @nodoc
mixin _$ShareProfitConfigs {
  @JsonKey(name: 'start_time')
  String? get startTime;
  @JsonKey(name: 'end_time')
  String? get endTime;
  @JsonKey(name: 'pair_configs')
  List<PairConfigs>? get pairConfigs;
  @JsonKey(name: 'default_threshold')
  String? get defaultThreshold;

  /// Create a copy of ShareProfitConfigs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShareProfitConfigsCopyWith<ShareProfitConfigs> get copyWith =>
      _$ShareProfitConfigsCopyWithImpl<ShareProfitConfigs>(
          this as ShareProfitConfigs, _$identity);

  /// Serializes this ShareProfitConfigs to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShareProfitConfigs &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality()
                .equals(other.pairConfigs, pairConfigs) &&
            (identical(other.defaultThreshold, defaultThreshold) ||
                other.defaultThreshold == defaultThreshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startTime, endTime,
      const DeepCollectionEquality().hash(pairConfigs), defaultThreshold);

  @override
  String toString() {
    return 'ShareProfitConfigs(startTime: $startTime, endTime: $endTime, pairConfigs: $pairConfigs, defaultThreshold: $defaultThreshold)';
  }
}

/// @nodoc
abstract mixin class $ShareProfitConfigsCopyWith<$Res> {
  factory $ShareProfitConfigsCopyWith(
          ShareProfitConfigs value, $Res Function(ShareProfitConfigs) _then) =
      _$ShareProfitConfigsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'start_time') String? startTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
      @JsonKey(name: 'default_threshold') String? defaultThreshold});
}

/// @nodoc
class _$ShareProfitConfigsCopyWithImpl<$Res>
    implements $ShareProfitConfigsCopyWith<$Res> {
  _$ShareProfitConfigsCopyWithImpl(this._self, this._then);

  final ShareProfitConfigs _self;
  final $Res Function(ShareProfitConfigs) _then;

  /// Create a copy of ShareProfitConfigs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? pairConfigs = freezed,
    Object? defaultThreshold = freezed,
  }) {
    return _then(_self.copyWith(
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      pairConfigs: freezed == pairConfigs
          ? _self.pairConfigs
          : pairConfigs // ignore: cast_nullable_to_non_nullable
              as List<PairConfigs>?,
      defaultThreshold: freezed == defaultThreshold
          ? _self.defaultThreshold
          : defaultThreshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ShareProfitConfigs].
extension ShareProfitConfigsPatterns on ShareProfitConfigs {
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
    TResult Function(_ShareProfitConfigs value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs() when $default != null:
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
    TResult Function(_ShareProfitConfigs value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs():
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
    TResult? Function(_ShareProfitConfigs value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs() when $default != null:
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
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
            @JsonKey(name: 'default_threshold') String? defaultThreshold)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs() when $default != null:
        return $default(_that.startTime, _that.endTime, _that.pairConfigs,
            _that.defaultThreshold);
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
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
            @JsonKey(name: 'default_threshold') String? defaultThreshold)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs():
        return $default(_that.startTime, _that.endTime, _that.pairConfigs,
            _that.defaultThreshold);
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
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
            @JsonKey(name: 'default_threshold') String? defaultThreshold)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ShareProfitConfigs() when $default != null:
        return $default(_that.startTime, _that.endTime, _that.pairConfigs,
            _that.defaultThreshold);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ShareProfitConfigs implements ShareProfitConfigs {
  const _ShareProfitConfigs(
      {@JsonKey(name: 'start_time') this.startTime,
      @JsonKey(name: 'end_time') this.endTime,
      @JsonKey(name: 'pair_configs') final List<PairConfigs>? pairConfigs,
      @JsonKey(name: 'default_threshold') this.defaultThreshold})
      : _pairConfigs = pairConfigs;
  factory _ShareProfitConfigs.fromJson(Map<String, dynamic> json) =>
      _$ShareProfitConfigsFromJson(json);

  @override
  @JsonKey(name: 'start_time')
  final String? startTime;
  @override
  @JsonKey(name: 'end_time')
  final String? endTime;
  final List<PairConfigs>? _pairConfigs;
  @override
  @JsonKey(name: 'pair_configs')
  List<PairConfigs>? get pairConfigs {
    final value = _pairConfigs;
    if (value == null) return null;
    if (_pairConfigs is EqualUnmodifiableListView) return _pairConfigs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'default_threshold')
  final String? defaultThreshold;

  /// Create a copy of ShareProfitConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ShareProfitConfigsCopyWith<_ShareProfitConfigs> get copyWith =>
      __$ShareProfitConfigsCopyWithImpl<_ShareProfitConfigs>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ShareProfitConfigsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ShareProfitConfigs &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality()
                .equals(other._pairConfigs, _pairConfigs) &&
            (identical(other.defaultThreshold, defaultThreshold) ||
                other.defaultThreshold == defaultThreshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startTime, endTime,
      const DeepCollectionEquality().hash(_pairConfigs), defaultThreshold);

  @override
  String toString() {
    return 'ShareProfitConfigs(startTime: $startTime, endTime: $endTime, pairConfigs: $pairConfigs, defaultThreshold: $defaultThreshold)';
  }
}

/// @nodoc
abstract mixin class _$ShareProfitConfigsCopyWith<$Res>
    implements $ShareProfitConfigsCopyWith<$Res> {
  factory _$ShareProfitConfigsCopyWith(
          _ShareProfitConfigs value, $Res Function(_ShareProfitConfigs) _then) =
      __$ShareProfitConfigsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'start_time') String? startTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
      @JsonKey(name: 'default_threshold') String? defaultThreshold});
}

/// @nodoc
class __$ShareProfitConfigsCopyWithImpl<$Res>
    implements _$ShareProfitConfigsCopyWith<$Res> {
  __$ShareProfitConfigsCopyWithImpl(this._self, this._then);

  final _ShareProfitConfigs _self;
  final $Res Function(_ShareProfitConfigs) _then;

  /// Create a copy of ShareProfitConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? pairConfigs = freezed,
    Object? defaultThreshold = freezed,
  }) {
    return _then(_ShareProfitConfigs(
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      pairConfigs: freezed == pairConfigs
          ? _self._pairConfigs
          : pairConfigs // ignore: cast_nullable_to_non_nullable
              as List<PairConfigs>?,
      defaultThreshold: freezed == defaultThreshold
          ? _self.defaultThreshold
          : defaultThreshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$PairConfigs {
  @JsonKey(name: 'pair_id')
  int? get pairId;
  @JsonKey(name: 'threshold')
  String? get threshold;

  /// Create a copy of PairConfigs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PairConfigsCopyWith<PairConfigs> get copyWith =>
      _$PairConfigsCopyWithImpl<PairConfigs>(this as PairConfigs, _$identity);

  /// Serializes this PairConfigs to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairConfigs &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, threshold);

  @override
  String toString() {
    return 'PairConfigs(pairId: $pairId, threshold: $threshold)';
  }
}

/// @nodoc
abstract mixin class $PairConfigsCopyWith<$Res> {
  factory $PairConfigsCopyWith(
          PairConfigs value, $Res Function(PairConfigs) _then) =
      _$PairConfigsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') int? pairId,
      @JsonKey(name: 'threshold') String? threshold});
}

/// @nodoc
class _$PairConfigsCopyWithImpl<$Res> implements $PairConfigsCopyWith<$Res> {
  _$PairConfigsCopyWithImpl(this._self, this._then);

  final PairConfigs _self;
  final $Res Function(PairConfigs) _then;

  /// Create a copy of PairConfigs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? threshold = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as int?,
      threshold: freezed == threshold
          ? _self.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PairConfigs].
extension PairConfigsPatterns on PairConfigs {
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
    TResult Function(_PairConfigs value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairConfigs() when $default != null:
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
    TResult Function(_PairConfigs value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfigs():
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
    TResult? Function(_PairConfigs value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfigs() when $default != null:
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
    TResult Function(@JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'threshold') String? threshold)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairConfigs() when $default != null:
        return $default(_that.pairId, _that.threshold);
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
    TResult Function(@JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'threshold') String? threshold)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfigs():
        return $default(_that.pairId, _that.threshold);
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
    TResult? Function(@JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'threshold') String? threshold)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfigs() when $default != null:
        return $default(_that.pairId, _that.threshold);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PairConfigs implements PairConfigs {
  const _PairConfigs(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'threshold') this.threshold});
  factory _PairConfigs.fromJson(Map<String, dynamic> json) =>
      _$PairConfigsFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final int? pairId;
  @override
  @JsonKey(name: 'threshold')
  final String? threshold;

  /// Create a copy of PairConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PairConfigsCopyWith<_PairConfigs> get copyWith =>
      __$PairConfigsCopyWithImpl<_PairConfigs>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PairConfigsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PairConfigs &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, threshold);

  @override
  String toString() {
    return 'PairConfigs(pairId: $pairId, threshold: $threshold)';
  }
}

/// @nodoc
abstract mixin class _$PairConfigsCopyWith<$Res>
    implements $PairConfigsCopyWith<$Res> {
  factory _$PairConfigsCopyWith(
          _PairConfigs value, $Res Function(_PairConfigs) _then) =
      __$PairConfigsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') int? pairId,
      @JsonKey(name: 'threshold') String? threshold});
}

/// @nodoc
class __$PairConfigsCopyWithImpl<$Res> implements _$PairConfigsCopyWith<$Res> {
  __$PairConfigsCopyWithImpl(this._self, this._then);

  final _PairConfigs _self;
  final $Res Function(_PairConfigs) _then;

  /// Create a copy of PairConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? threshold = freezed,
  }) {
    return _then(_PairConfigs(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as int?,
      threshold: freezed == threshold
          ? _self.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$LiquidateConfigs {
  @JsonKey(name: 'isolated_configs')
  dynamic get isolatedConfigs;
  @JsonKey(name: 'cross_configs')
  List<CrossConfigs>? get crossConfigs;

  /// Create a copy of LiquidateConfigs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LiquidateConfigsCopyWith<LiquidateConfigs> get copyWith =>
      _$LiquidateConfigsCopyWithImpl<LiquidateConfigs>(
          this as LiquidateConfigs, _$identity);

  /// Serializes this LiquidateConfigs to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LiquidateConfigs &&
            const DeepCollectionEquality()
                .equals(other.isolatedConfigs, isolatedConfigs) &&
            const DeepCollectionEquality()
                .equals(other.crossConfigs, crossConfigs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(isolatedConfigs),
      const DeepCollectionEquality().hash(crossConfigs));

  @override
  String toString() {
    return 'LiquidateConfigs(isolatedConfigs: $isolatedConfigs, crossConfigs: $crossConfigs)';
  }
}

/// @nodoc
abstract mixin class $LiquidateConfigsCopyWith<$Res> {
  factory $LiquidateConfigsCopyWith(
          LiquidateConfigs value, $Res Function(LiquidateConfigs) _then) =
      _$LiquidateConfigsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
      @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs});
}

/// @nodoc
class _$LiquidateConfigsCopyWithImpl<$Res>
    implements $LiquidateConfigsCopyWith<$Res> {
  _$LiquidateConfigsCopyWithImpl(this._self, this._then);

  final LiquidateConfigs _self;
  final $Res Function(LiquidateConfigs) _then;

  /// Create a copy of LiquidateConfigs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isolatedConfigs = freezed,
    Object? crossConfigs = freezed,
  }) {
    return _then(_self.copyWith(
      isolatedConfigs: freezed == isolatedConfigs
          ? _self.isolatedConfigs
          : isolatedConfigs // ignore: cast_nullable_to_non_nullable
              as dynamic,
      crossConfigs: freezed == crossConfigs
          ? _self.crossConfigs
          : crossConfigs // ignore: cast_nullable_to_non_nullable
              as List<CrossConfigs>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [LiquidateConfigs].
extension LiquidateConfigsPatterns on LiquidateConfigs {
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
    TResult Function(_LiquidateConfigs value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs() when $default != null:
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
    TResult Function(_LiquidateConfigs value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs():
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
    TResult? Function(_LiquidateConfigs value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs() when $default != null:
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
    TResult Function(@JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
            @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs() when $default != null:
        return $default(_that.isolatedConfigs, _that.crossConfigs);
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
    TResult Function(@JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
            @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs():
        return $default(_that.isolatedConfigs, _that.crossConfigs);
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
            @JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
            @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LiquidateConfigs() when $default != null:
        return $default(_that.isolatedConfigs, _that.crossConfigs);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LiquidateConfigs implements LiquidateConfigs {
  const _LiquidateConfigs(
      {@JsonKey(name: 'isolated_configs') this.isolatedConfigs,
      @JsonKey(name: 'cross_configs') final List<CrossConfigs>? crossConfigs})
      : _crossConfigs = crossConfigs;
  factory _LiquidateConfigs.fromJson(Map<String, dynamic> json) =>
      _$LiquidateConfigsFromJson(json);

  @override
  @JsonKey(name: 'isolated_configs')
  final dynamic isolatedConfigs;
  final List<CrossConfigs>? _crossConfigs;
  @override
  @JsonKey(name: 'cross_configs')
  List<CrossConfigs>? get crossConfigs {
    final value = _crossConfigs;
    if (value == null) return null;
    if (_crossConfigs is EqualUnmodifiableListView) return _crossConfigs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of LiquidateConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LiquidateConfigsCopyWith<_LiquidateConfigs> get copyWith =>
      __$LiquidateConfigsCopyWithImpl<_LiquidateConfigs>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LiquidateConfigsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LiquidateConfigs &&
            const DeepCollectionEquality()
                .equals(other.isolatedConfigs, isolatedConfigs) &&
            const DeepCollectionEquality()
                .equals(other._crossConfigs, _crossConfigs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(isolatedConfigs),
      const DeepCollectionEquality().hash(_crossConfigs));

  @override
  String toString() {
    return 'LiquidateConfigs(isolatedConfigs: $isolatedConfigs, crossConfigs: $crossConfigs)';
  }
}

/// @nodoc
abstract mixin class _$LiquidateConfigsCopyWith<$Res>
    implements $LiquidateConfigsCopyWith<$Res> {
  factory _$LiquidateConfigsCopyWith(
          _LiquidateConfigs value, $Res Function(_LiquidateConfigs) _then) =
      __$LiquidateConfigsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
      @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs});
}

/// @nodoc
class __$LiquidateConfigsCopyWithImpl<$Res>
    implements _$LiquidateConfigsCopyWith<$Res> {
  __$LiquidateConfigsCopyWithImpl(this._self, this._then);

  final _LiquidateConfigs _self;
  final $Res Function(_LiquidateConfigs) _then;

  /// Create a copy of LiquidateConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isolatedConfigs = freezed,
    Object? crossConfigs = freezed,
  }) {
    return _then(_LiquidateConfigs(
      isolatedConfigs: freezed == isolatedConfigs
          ? _self.isolatedConfigs
          : isolatedConfigs // ignore: cast_nullable_to_non_nullable
              as dynamic,
      crossConfigs: freezed == crossConfigs
          ? _self._crossConfigs
          : crossConfigs // ignore: cast_nullable_to_non_nullable
              as List<CrossConfigs>?,
    ));
  }
}

/// @nodoc
mixin _$CrossConfigs {
  @JsonKey(name: 'imr')
  String? get imr;
  @JsonKey(name: 'mmr')
  String? get mmr;
  @JsonKey(name: 'min_size')
  String? get minSize;
  @JsonKey(name: 'max_size')
  String? get maxSize;

  /// Create a copy of CrossConfigs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CrossConfigsCopyWith<CrossConfigs> get copyWith =>
      _$CrossConfigsCopyWithImpl<CrossConfigs>(
          this as CrossConfigs, _$identity);

  /// Serializes this CrossConfigs to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CrossConfigs &&
            (identical(other.imr, imr) || other.imr == imr) &&
            (identical(other.mmr, mmr) || other.mmr == mmr) &&
            (identical(other.minSize, minSize) || other.minSize == minSize) &&
            (identical(other.maxSize, maxSize) || other.maxSize == maxSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, imr, mmr, minSize, maxSize);

  @override
  String toString() {
    return 'CrossConfigs(imr: $imr, mmr: $mmr, minSize: $minSize, maxSize: $maxSize)';
  }
}

/// @nodoc
abstract mixin class $CrossConfigsCopyWith<$Res> {
  factory $CrossConfigsCopyWith(
          CrossConfigs value, $Res Function(CrossConfigs) _then) =
      _$CrossConfigsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'imr') String? imr,
      @JsonKey(name: 'mmr') String? mmr,
      @JsonKey(name: 'min_size') String? minSize,
      @JsonKey(name: 'max_size') String? maxSize});
}

/// @nodoc
class _$CrossConfigsCopyWithImpl<$Res> implements $CrossConfigsCopyWith<$Res> {
  _$CrossConfigsCopyWithImpl(this._self, this._then);

  final CrossConfigs _self;
  final $Res Function(CrossConfigs) _then;

  /// Create a copy of CrossConfigs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imr = freezed,
    Object? mmr = freezed,
    Object? minSize = freezed,
    Object? maxSize = freezed,
  }) {
    return _then(_self.copyWith(
      imr: freezed == imr
          ? _self.imr
          : imr // ignore: cast_nullable_to_non_nullable
              as String?,
      mmr: freezed == mmr
          ? _self.mmr
          : mmr // ignore: cast_nullable_to_non_nullable
              as String?,
      minSize: freezed == minSize
          ? _self.minSize
          : minSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSize: freezed == maxSize
          ? _self.maxSize
          : maxSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CrossConfigs].
extension CrossConfigsPatterns on CrossConfigs {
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
    TResult Function(_CrossConfigs value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs() when $default != null:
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
    TResult Function(_CrossConfigs value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs():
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
    TResult? Function(_CrossConfigs value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs() when $default != null:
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
            @JsonKey(name: 'imr') String? imr,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'min_size') String? minSize,
            @JsonKey(name: 'max_size') String? maxSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs() when $default != null:
        return $default(_that.imr, _that.mmr, _that.minSize, _that.maxSize);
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
            @JsonKey(name: 'imr') String? imr,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'min_size') String? minSize,
            @JsonKey(name: 'max_size') String? maxSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs():
        return $default(_that.imr, _that.mmr, _that.minSize, _that.maxSize);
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
            @JsonKey(name: 'imr') String? imr,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'min_size') String? minSize,
            @JsonKey(name: 'max_size') String? maxSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossConfigs() when $default != null:
        return $default(_that.imr, _that.mmr, _that.minSize, _that.maxSize);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CrossConfigs implements CrossConfigs {
  const _CrossConfigs(
      {@JsonKey(name: 'imr') this.imr,
      @JsonKey(name: 'mmr') this.mmr,
      @JsonKey(name: 'min_size') this.minSize,
      @JsonKey(name: 'max_size') this.maxSize});
  factory _CrossConfigs.fromJson(Map<String, dynamic> json) =>
      _$CrossConfigsFromJson(json);

  @override
  @JsonKey(name: 'imr')
  final String? imr;
  @override
  @JsonKey(name: 'mmr')
  final String? mmr;
  @override
  @JsonKey(name: 'min_size')
  final String? minSize;
  @override
  @JsonKey(name: 'max_size')
  final String? maxSize;

  /// Create a copy of CrossConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CrossConfigsCopyWith<_CrossConfigs> get copyWith =>
      __$CrossConfigsCopyWithImpl<_CrossConfigs>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CrossConfigsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CrossConfigs &&
            (identical(other.imr, imr) || other.imr == imr) &&
            (identical(other.mmr, mmr) || other.mmr == mmr) &&
            (identical(other.minSize, minSize) || other.minSize == minSize) &&
            (identical(other.maxSize, maxSize) || other.maxSize == maxSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, imr, mmr, minSize, maxSize);

  @override
  String toString() {
    return 'CrossConfigs(imr: $imr, mmr: $mmr, minSize: $minSize, maxSize: $maxSize)';
  }
}

/// @nodoc
abstract mixin class _$CrossConfigsCopyWith<$Res>
    implements $CrossConfigsCopyWith<$Res> {
  factory _$CrossConfigsCopyWith(
          _CrossConfigs value, $Res Function(_CrossConfigs) _then) =
      __$CrossConfigsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'imr') String? imr,
      @JsonKey(name: 'mmr') String? mmr,
      @JsonKey(name: 'min_size') String? minSize,
      @JsonKey(name: 'max_size') String? maxSize});
}

/// @nodoc
class __$CrossConfigsCopyWithImpl<$Res>
    implements _$CrossConfigsCopyWith<$Res> {
  __$CrossConfigsCopyWithImpl(this._self, this._then);

  final _CrossConfigs _self;
  final $Res Function(_CrossConfigs) _then;

  /// Create a copy of CrossConfigs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? imr = freezed,
    Object? mmr = freezed,
    Object? minSize = freezed,
    Object? maxSize = freezed,
  }) {
    return _then(_CrossConfigs(
      imr: freezed == imr
          ? _self.imr
          : imr // ignore: cast_nullable_to_non_nullable
              as String?,
      mmr: freezed == mmr
          ? _self.mmr
          : mmr // ignore: cast_nullable_to_non_nullable
              as String?,
      minSize: freezed == minSize
          ? _self.minSize
          : minSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSize: freezed == maxSize
          ? _self.maxSize
          : maxSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
