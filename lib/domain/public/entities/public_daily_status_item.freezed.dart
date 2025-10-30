// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_daily_status_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicDailyStatus {
  @JsonKey(name: 'total_size')
  String? get totalSize;
  @JsonKey(name: 'total_trader')
  int? get totalTrader;
  @JsonKey(name: 'total_pnl')
  String? get totalPnl;
  @JsonKey(name: 'daily_stats')
  List<DailyStats>? get dailyStats;

  /// Create a copy of PublicDailyStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicDailyStatusCopyWith<PublicDailyStatus> get copyWith =>
      _$PublicDailyStatusCopyWithImpl<PublicDailyStatus>(
          this as PublicDailyStatus, _$identity);

  /// Serializes this PublicDailyStatus to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicDailyStatus &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.totalTrader, totalTrader) ||
                other.totalTrader == totalTrader) &&
            (identical(other.totalPnl, totalPnl) ||
                other.totalPnl == totalPnl) &&
            const DeepCollectionEquality()
                .equals(other.dailyStats, dailyStats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSize, totalTrader, totalPnl,
      const DeepCollectionEquality().hash(dailyStats));

  @override
  String toString() {
    return 'PublicDailyStatus(totalSize: $totalSize, totalTrader: $totalTrader, totalPnl: $totalPnl, dailyStats: $dailyStats)';
  }
}

/// @nodoc
abstract mixin class $PublicDailyStatusCopyWith<$Res> {
  factory $PublicDailyStatusCopyWith(
          PublicDailyStatus value, $Res Function(PublicDailyStatus) _then) =
      _$PublicDailyStatusCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'total_trader') int? totalTrader,
      @JsonKey(name: 'total_pnl') String? totalPnl,
      @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats});
}

/// @nodoc
class _$PublicDailyStatusCopyWithImpl<$Res>
    implements $PublicDailyStatusCopyWith<$Res> {
  _$PublicDailyStatusCopyWithImpl(this._self, this._then);

  final PublicDailyStatus _self;
  final $Res Function(PublicDailyStatus) _then;

  /// Create a copy of PublicDailyStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSize = freezed,
    Object? totalTrader = freezed,
    Object? totalPnl = freezed,
    Object? dailyStats = freezed,
  }) {
    return _then(_self.copyWith(
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      totalTrader: freezed == totalTrader
          ? _self.totalTrader
          : totalTrader // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPnl: freezed == totalPnl
          ? _self.totalPnl
          : totalPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyStats: freezed == dailyStats
          ? _self.dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStats>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicDailyStatus].
extension PublicDailyStatusPatterns on PublicDailyStatus {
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
    TResult Function(_PublicDailyStatus value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus() when $default != null:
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
    TResult Function(_PublicDailyStatus value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus():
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
    TResult? Function(_PublicDailyStatus value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus() when $default != null:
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_trader') int? totalTrader,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus() when $default != null:
        return $default(_that.totalSize, _that.totalTrader, _that.totalPnl,
            _that.dailyStats);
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_trader') int? totalTrader,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus():
        return $default(_that.totalSize, _that.totalTrader, _that.totalPnl,
            _that.dailyStats);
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
            @JsonKey(name: 'total_size') String? totalSize,
            @JsonKey(name: 'total_trader') int? totalTrader,
            @JsonKey(name: 'total_pnl') String? totalPnl,
            @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicDailyStatus() when $default != null:
        return $default(_that.totalSize, _that.totalTrader, _that.totalPnl,
            _that.dailyStats);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicDailyStatus implements PublicDailyStatus {
  const _PublicDailyStatus(
      {@JsonKey(name: 'total_size') this.totalSize,
      @JsonKey(name: 'total_trader') this.totalTrader,
      @JsonKey(name: 'total_pnl') this.totalPnl,
      @JsonKey(name: 'daily_stats') final List<DailyStats>? dailyStats})
      : _dailyStats = dailyStats;
  factory _PublicDailyStatus.fromJson(Map<String, dynamic> json) =>
      _$PublicDailyStatusFromJson(json);

  @override
  @JsonKey(name: 'total_size')
  final String? totalSize;
  @override
  @JsonKey(name: 'total_trader')
  final int? totalTrader;
  @override
  @JsonKey(name: 'total_pnl')
  final String? totalPnl;
  final List<DailyStats>? _dailyStats;
  @override
  @JsonKey(name: 'daily_stats')
  List<DailyStats>? get dailyStats {
    final value = _dailyStats;
    if (value == null) return null;
    if (_dailyStats is EqualUnmodifiableListView) return _dailyStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of PublicDailyStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicDailyStatusCopyWith<_PublicDailyStatus> get copyWith =>
      __$PublicDailyStatusCopyWithImpl<_PublicDailyStatus>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicDailyStatusToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicDailyStatus &&
            (identical(other.totalSize, totalSize) ||
                other.totalSize == totalSize) &&
            (identical(other.totalTrader, totalTrader) ||
                other.totalTrader == totalTrader) &&
            (identical(other.totalPnl, totalPnl) ||
                other.totalPnl == totalPnl) &&
            const DeepCollectionEquality()
                .equals(other._dailyStats, _dailyStats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSize, totalTrader, totalPnl,
      const DeepCollectionEquality().hash(_dailyStats));

  @override
  String toString() {
    return 'PublicDailyStatus(totalSize: $totalSize, totalTrader: $totalTrader, totalPnl: $totalPnl, dailyStats: $dailyStats)';
  }
}

/// @nodoc
abstract mixin class _$PublicDailyStatusCopyWith<$Res>
    implements $PublicDailyStatusCopyWith<$Res> {
  factory _$PublicDailyStatusCopyWith(
          _PublicDailyStatus value, $Res Function(_PublicDailyStatus) _then) =
      __$PublicDailyStatusCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_size') String? totalSize,
      @JsonKey(name: 'total_trader') int? totalTrader,
      @JsonKey(name: 'total_pnl') String? totalPnl,
      @JsonKey(name: 'daily_stats') List<DailyStats>? dailyStats});
}

/// @nodoc
class __$PublicDailyStatusCopyWithImpl<$Res>
    implements _$PublicDailyStatusCopyWith<$Res> {
  __$PublicDailyStatusCopyWithImpl(this._self, this._then);

  final _PublicDailyStatus _self;
  final $Res Function(_PublicDailyStatus) _then;

  /// Create a copy of PublicDailyStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalSize = freezed,
    Object? totalTrader = freezed,
    Object? totalPnl = freezed,
    Object? dailyStats = freezed,
  }) {
    return _then(_PublicDailyStatus(
      totalSize: freezed == totalSize
          ? _self.totalSize
          : totalSize // ignore: cast_nullable_to_non_nullable
              as String?,
      totalTrader: freezed == totalTrader
          ? _self.totalTrader
          : totalTrader // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPnl: freezed == totalPnl
          ? _self.totalPnl
          : totalPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyStats: freezed == dailyStats
          ? _self._dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStats>?,
    ));
  }
}

/// @nodoc
mixin _$DailyStats {
  @JsonKey(name: 'date')
  String? get date;
  @JsonKey(name: 'daily_size')
  String? get dailySize;
  @JsonKey(name: 'daily_trader')
  int? get dailyTrader;
  @JsonKey(name: 'daily_pnl')
  String? get dailyPnl;
  @JsonKey(name: 'daily_collateral')
  String? get dailyCollateral;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DailyStatsCopyWith<DailyStats> get copyWith =>
      _$DailyStatsCopyWithImpl<DailyStats>(this as DailyStats, _$identity);

  /// Serializes this DailyStats to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DailyStats &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.dailySize, dailySize) ||
                other.dailySize == dailySize) &&
            (identical(other.dailyTrader, dailyTrader) ||
                other.dailyTrader == dailyTrader) &&
            (identical(other.dailyPnl, dailyPnl) ||
                other.dailyPnl == dailyPnl) &&
            (identical(other.dailyCollateral, dailyCollateral) ||
                other.dailyCollateral == dailyCollateral));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, date, dailySize, dailyTrader, dailyPnl, dailyCollateral);

  @override
  String toString() {
    return 'DailyStats(date: $date, dailySize: $dailySize, dailyTrader: $dailyTrader, dailyPnl: $dailyPnl, dailyCollateral: $dailyCollateral)';
  }
}

/// @nodoc
abstract mixin class $DailyStatsCopyWith<$Res> {
  factory $DailyStatsCopyWith(
          DailyStats value, $Res Function(DailyStats) _then) =
      _$DailyStatsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'date') String? date,
      @JsonKey(name: 'daily_size') String? dailySize,
      @JsonKey(name: 'daily_trader') int? dailyTrader,
      @JsonKey(name: 'daily_pnl') String? dailyPnl,
      @JsonKey(name: 'daily_collateral') String? dailyCollateral});
}

/// @nodoc
class _$DailyStatsCopyWithImpl<$Res> implements $DailyStatsCopyWith<$Res> {
  _$DailyStatsCopyWithImpl(this._self, this._then);

  final DailyStats _self;
  final $Res Function(DailyStats) _then;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? dailySize = freezed,
    Object? dailyTrader = freezed,
    Object? dailyPnl = freezed,
    Object? dailyCollateral = freezed,
  }) {
    return _then(_self.copyWith(
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      dailySize: freezed == dailySize
          ? _self.dailySize
          : dailySize // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyTrader: freezed == dailyTrader
          ? _self.dailyTrader
          : dailyTrader // ignore: cast_nullable_to_non_nullable
              as int?,
      dailyPnl: freezed == dailyPnl
          ? _self.dailyPnl
          : dailyPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCollateral: freezed == dailyCollateral
          ? _self.dailyCollateral
          : dailyCollateral // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DailyStats].
extension DailyStatsPatterns on DailyStats {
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
    TResult Function(_DailyStats value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyStats() when $default != null:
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
    TResult Function(_DailyStats value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStats():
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
    TResult? Function(_DailyStats value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStats() when $default != null:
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
            @JsonKey(name: 'date') String? date,
            @JsonKey(name: 'daily_size') String? dailySize,
            @JsonKey(name: 'daily_trader') int? dailyTrader,
            @JsonKey(name: 'daily_pnl') String? dailyPnl,
            @JsonKey(name: 'daily_collateral') String? dailyCollateral)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyStats() when $default != null:
        return $default(_that.date, _that.dailySize, _that.dailyTrader,
            _that.dailyPnl, _that.dailyCollateral);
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
            @JsonKey(name: 'date') String? date,
            @JsonKey(name: 'daily_size') String? dailySize,
            @JsonKey(name: 'daily_trader') int? dailyTrader,
            @JsonKey(name: 'daily_pnl') String? dailyPnl,
            @JsonKey(name: 'daily_collateral') String? dailyCollateral)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStats():
        return $default(_that.date, _that.dailySize, _that.dailyTrader,
            _that.dailyPnl, _that.dailyCollateral);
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
            @JsonKey(name: 'date') String? date,
            @JsonKey(name: 'daily_size') String? dailySize,
            @JsonKey(name: 'daily_trader') int? dailyTrader,
            @JsonKey(name: 'daily_pnl') String? dailyPnl,
            @JsonKey(name: 'daily_collateral') String? dailyCollateral)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStats() when $default != null:
        return $default(_that.date, _that.dailySize, _that.dailyTrader,
            _that.dailyPnl, _that.dailyCollateral);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DailyStats implements DailyStats {
  const _DailyStats(
      {@JsonKey(name: 'date') this.date,
      @JsonKey(name: 'daily_size') this.dailySize,
      @JsonKey(name: 'daily_trader') this.dailyTrader,
      @JsonKey(name: 'daily_pnl') this.dailyPnl,
      @JsonKey(name: 'daily_collateral') this.dailyCollateral});
  factory _DailyStats.fromJson(Map<String, dynamic> json) =>
      _$DailyStatsFromJson(json);

  @override
  @JsonKey(name: 'date')
  final String? date;
  @override
  @JsonKey(name: 'daily_size')
  final String? dailySize;
  @override
  @JsonKey(name: 'daily_trader')
  final int? dailyTrader;
  @override
  @JsonKey(name: 'daily_pnl')
  final String? dailyPnl;
  @override
  @JsonKey(name: 'daily_collateral')
  final String? dailyCollateral;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DailyStatsCopyWith<_DailyStats> get copyWith =>
      __$DailyStatsCopyWithImpl<_DailyStats>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DailyStatsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DailyStats &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.dailySize, dailySize) ||
                other.dailySize == dailySize) &&
            (identical(other.dailyTrader, dailyTrader) ||
                other.dailyTrader == dailyTrader) &&
            (identical(other.dailyPnl, dailyPnl) ||
                other.dailyPnl == dailyPnl) &&
            (identical(other.dailyCollateral, dailyCollateral) ||
                other.dailyCollateral == dailyCollateral));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, date, dailySize, dailyTrader, dailyPnl, dailyCollateral);

  @override
  String toString() {
    return 'DailyStats(date: $date, dailySize: $dailySize, dailyTrader: $dailyTrader, dailyPnl: $dailyPnl, dailyCollateral: $dailyCollateral)';
  }
}

/// @nodoc
abstract mixin class _$DailyStatsCopyWith<$Res>
    implements $DailyStatsCopyWith<$Res> {
  factory _$DailyStatsCopyWith(
          _DailyStats value, $Res Function(_DailyStats) _then) =
      __$DailyStatsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'date') String? date,
      @JsonKey(name: 'daily_size') String? dailySize,
      @JsonKey(name: 'daily_trader') int? dailyTrader,
      @JsonKey(name: 'daily_pnl') String? dailyPnl,
      @JsonKey(name: 'daily_collateral') String? dailyCollateral});
}

/// @nodoc
class __$DailyStatsCopyWithImpl<$Res> implements _$DailyStatsCopyWith<$Res> {
  __$DailyStatsCopyWithImpl(this._self, this._then);

  final _DailyStats _self;
  final $Res Function(_DailyStats) _then;

  /// Create a copy of DailyStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = freezed,
    Object? dailySize = freezed,
    Object? dailyTrader = freezed,
    Object? dailyPnl = freezed,
    Object? dailyCollateral = freezed,
  }) {
    return _then(_DailyStats(
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      dailySize: freezed == dailySize
          ? _self.dailySize
          : dailySize // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyTrader: freezed == dailyTrader
          ? _self.dailyTrader
          : dailyTrader // ignore: cast_nullable_to_non_nullable
              as int?,
      dailyPnl: freezed == dailyPnl
          ? _self.dailyPnl
          : dailyPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCollateral: freezed == dailyCollateral
          ? _self.dailyCollateral
          : dailyCollateral // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
