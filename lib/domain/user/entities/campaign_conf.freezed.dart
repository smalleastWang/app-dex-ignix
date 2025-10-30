// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_conf.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampaignConf {
  @JsonKey(name: 'begin_time')
  String? get beginTime;
  @JsonKey(name: 'end_time')
  String? get endTime;
  @JsonKey(name: 'stages')
  List<Stages>? get stages;

  /// Create a copy of CampaignConf
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CampaignConfCopyWith<CampaignConf> get copyWith =>
      _$CampaignConfCopyWithImpl<CampaignConf>(
          this as CampaignConf, _$identity);

  /// Serializes this CampaignConf to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CampaignConf &&
            (identical(other.beginTime, beginTime) ||
                other.beginTime == beginTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality().equals(other.stages, stages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, beginTime, endTime,
      const DeepCollectionEquality().hash(stages));

  @override
  String toString() {
    return 'CampaignConf(beginTime: $beginTime, endTime: $endTime, stages: $stages)';
  }
}

/// @nodoc
abstract mixin class $CampaignConfCopyWith<$Res> {
  factory $CampaignConfCopyWith(
          CampaignConf value, $Res Function(CampaignConf) _then) =
      _$CampaignConfCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'begin_time') String? beginTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'stages') List<Stages>? stages});
}

/// @nodoc
class _$CampaignConfCopyWithImpl<$Res> implements $CampaignConfCopyWith<$Res> {
  _$CampaignConfCopyWithImpl(this._self, this._then);

  final CampaignConf _self;
  final $Res Function(CampaignConf) _then;

  /// Create a copy of CampaignConf
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? beginTime = freezed,
    Object? endTime = freezed,
    Object? stages = freezed,
  }) {
    return _then(_self.copyWith(
      beginTime: freezed == beginTime
          ? _self.beginTime
          : beginTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      stages: freezed == stages
          ? _self.stages
          : stages // ignore: cast_nullable_to_non_nullable
              as List<Stages>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CampaignConf].
extension CampaignConfPatterns on CampaignConf {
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
    TResult Function(_CampaignConf value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CampaignConf() when $default != null:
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
    TResult Function(_CampaignConf value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignConf():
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
    TResult? Function(_CampaignConf value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignConf() when $default != null:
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
            @JsonKey(name: 'begin_time') String? beginTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'stages') List<Stages>? stages)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CampaignConf() when $default != null:
        return $default(_that.beginTime, _that.endTime, _that.stages);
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
            @JsonKey(name: 'begin_time') String? beginTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'stages') List<Stages>? stages)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignConf():
        return $default(_that.beginTime, _that.endTime, _that.stages);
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
            @JsonKey(name: 'begin_time') String? beginTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'stages') List<Stages>? stages)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CampaignConf() when $default != null:
        return $default(_that.beginTime, _that.endTime, _that.stages);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CampaignConf implements CampaignConf {
  const _CampaignConf(
      {@JsonKey(name: 'begin_time') this.beginTime,
      @JsonKey(name: 'end_time') this.endTime,
      @JsonKey(name: 'stages') final List<Stages>? stages})
      : _stages = stages;
  factory _CampaignConf.fromJson(Map<String, dynamic> json) =>
      _$CampaignConfFromJson(json);

  @override
  @JsonKey(name: 'begin_time')
  final String? beginTime;
  @override
  @JsonKey(name: 'end_time')
  final String? endTime;
  final List<Stages>? _stages;
  @override
  @JsonKey(name: 'stages')
  List<Stages>? get stages {
    final value = _stages;
    if (value == null) return null;
    if (_stages is EqualUnmodifiableListView) return _stages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of CampaignConf
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CampaignConfCopyWith<_CampaignConf> get copyWith =>
      __$CampaignConfCopyWithImpl<_CampaignConf>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CampaignConfToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CampaignConf &&
            (identical(other.beginTime, beginTime) ||
                other.beginTime == beginTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality().equals(other._stages, _stages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, beginTime, endTime,
      const DeepCollectionEquality().hash(_stages));

  @override
  String toString() {
    return 'CampaignConf(beginTime: $beginTime, endTime: $endTime, stages: $stages)';
  }
}

/// @nodoc
abstract mixin class _$CampaignConfCopyWith<$Res>
    implements $CampaignConfCopyWith<$Res> {
  factory _$CampaignConfCopyWith(
          _CampaignConf value, $Res Function(_CampaignConf) _then) =
      __$CampaignConfCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'begin_time') String? beginTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'stages') List<Stages>? stages});
}

/// @nodoc
class __$CampaignConfCopyWithImpl<$Res>
    implements _$CampaignConfCopyWith<$Res> {
  __$CampaignConfCopyWithImpl(this._self, this._then);

  final _CampaignConf _self;
  final $Res Function(_CampaignConf) _then;

  /// Create a copy of CampaignConf
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? beginTime = freezed,
    Object? endTime = freezed,
    Object? stages = freezed,
  }) {
    return _then(_CampaignConf(
      beginTime: freezed == beginTime
          ? _self.beginTime
          : beginTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      stages: freezed == stages
          ? _self._stages
          : stages // ignore: cast_nullable_to_non_nullable
              as List<Stages>?,
    ));
  }
}

/// @nodoc
mixin _$Stages {
  @JsonKey(name: 'stage')
  int? get stage;
  @JsonKey(name: 'deposit')
  String? get deposit;
  @JsonKey(name: 'trade')
  Trade? get trade;
  @JsonKey(name: 'voucher_amount')
  String? get voucherAmount;

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StagesCopyWith<Stages> get copyWith =>
      _$StagesCopyWithImpl<Stages>(this as Stages, _$identity);

  /// Serializes this Stages to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Stages &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.deposit, deposit) || other.deposit == deposit) &&
            (identical(other.trade, trade) || other.trade == trade) &&
            (identical(other.voucherAmount, voucherAmount) ||
                other.voucherAmount == voucherAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, stage, deposit, trade, voucherAmount);

  @override
  String toString() {
    return 'Stages(stage: $stage, deposit: $deposit, trade: $trade, voucherAmount: $voucherAmount)';
  }
}

/// @nodoc
abstract mixin class $StagesCopyWith<$Res> {
  factory $StagesCopyWith(Stages value, $Res Function(Stages) _then) =
      _$StagesCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'stage') int? stage,
      @JsonKey(name: 'deposit') String? deposit,
      @JsonKey(name: 'trade') Trade? trade,
      @JsonKey(name: 'voucher_amount') String? voucherAmount});

  $TradeCopyWith<$Res>? get trade;
}

/// @nodoc
class _$StagesCopyWithImpl<$Res> implements $StagesCopyWith<$Res> {
  _$StagesCopyWithImpl(this._self, this._then);

  final Stages _self;
  final $Res Function(Stages) _then;

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stage = freezed,
    Object? deposit = freezed,
    Object? trade = freezed,
    Object? voucherAmount = freezed,
  }) {
    return _then(_self.copyWith(
      stage: freezed == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as int?,
      deposit: freezed == deposit
          ? _self.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as String?,
      trade: freezed == trade
          ? _self.trade
          : trade // ignore: cast_nullable_to_non_nullable
              as Trade?,
      voucherAmount: freezed == voucherAmount
          ? _self.voucherAmount
          : voucherAmount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeCopyWith<$Res>? get trade {
    if (_self.trade == null) {
      return null;
    }

    return $TradeCopyWith<$Res>(_self.trade!, (value) {
      return _then(_self.copyWith(trade: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Stages].
extension StagesPatterns on Stages {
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
    TResult Function(_Stages value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Stages() when $default != null:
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
    TResult Function(_Stages value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Stages():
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
    TResult? Function(_Stages value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Stages() when $default != null:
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade') Trade? trade,
            @JsonKey(name: 'voucher_amount') String? voucherAmount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Stages() when $default != null:
        return $default(
            _that.stage, _that.deposit, _that.trade, _that.voucherAmount);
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade') Trade? trade,
            @JsonKey(name: 'voucher_amount') String? voucherAmount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Stages():
        return $default(
            _that.stage, _that.deposit, _that.trade, _that.voucherAmount);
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
            @JsonKey(name: 'stage') int? stage,
            @JsonKey(name: 'deposit') String? deposit,
            @JsonKey(name: 'trade') Trade? trade,
            @JsonKey(name: 'voucher_amount') String? voucherAmount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Stages() when $default != null:
        return $default(
            _that.stage, _that.deposit, _that.trade, _that.voucherAmount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Stages implements Stages {
  const _Stages(
      {@JsonKey(name: 'stage') this.stage,
      @JsonKey(name: 'deposit') this.deposit,
      @JsonKey(name: 'trade') this.trade,
      @JsonKey(name: 'voucher_amount') this.voucherAmount});
  factory _Stages.fromJson(Map<String, dynamic> json) => _$StagesFromJson(json);

  @override
  @JsonKey(name: 'stage')
  final int? stage;
  @override
  @JsonKey(name: 'deposit')
  final String? deposit;
  @override
  @JsonKey(name: 'trade')
  final Trade? trade;
  @override
  @JsonKey(name: 'voucher_amount')
  final String? voucherAmount;

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StagesCopyWith<_Stages> get copyWith =>
      __$StagesCopyWithImpl<_Stages>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StagesToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Stages &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.deposit, deposit) || other.deposit == deposit) &&
            (identical(other.trade, trade) || other.trade == trade) &&
            (identical(other.voucherAmount, voucherAmount) ||
                other.voucherAmount == voucherAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, stage, deposit, trade, voucherAmount);

  @override
  String toString() {
    return 'Stages(stage: $stage, deposit: $deposit, trade: $trade, voucherAmount: $voucherAmount)';
  }
}

/// @nodoc
abstract mixin class _$StagesCopyWith<$Res> implements $StagesCopyWith<$Res> {
  factory _$StagesCopyWith(_Stages value, $Res Function(_Stages) _then) =
      __$StagesCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'stage') int? stage,
      @JsonKey(name: 'deposit') String? deposit,
      @JsonKey(name: 'trade') Trade? trade,
      @JsonKey(name: 'voucher_amount') String? voucherAmount});

  @override
  $TradeCopyWith<$Res>? get trade;
}

/// @nodoc
class __$StagesCopyWithImpl<$Res> implements _$StagesCopyWith<$Res> {
  __$StagesCopyWithImpl(this._self, this._then);

  final _Stages _self;
  final $Res Function(_Stages) _then;

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stage = freezed,
    Object? deposit = freezed,
    Object? trade = freezed,
    Object? voucherAmount = freezed,
  }) {
    return _then(_Stages(
      stage: freezed == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as int?,
      deposit: freezed == deposit
          ? _self.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as String?,
      trade: freezed == trade
          ? _self.trade
          : trade // ignore: cast_nullable_to_non_nullable
              as Trade?,
      voucherAmount: freezed == voucherAmount
          ? _self.voucherAmount
          : voucherAmount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of Stages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeCopyWith<$Res>? get trade {
    if (_self.trade == null) {
      return null;
    }

    return $TradeCopyWith<$Res>(_self.trade!, (value) {
      return _then(_self.copyWith(trade: value));
    });
  }
}

/// @nodoc
mixin _$Trade {
  @JsonKey(name: 'count')
  int? get count;
  @JsonKey(name: 'amount')
  String? get amount;

  /// Create a copy of Trade
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradeCopyWith<Trade> get copyWith =>
      _$TradeCopyWithImpl<Trade>(this as Trade, _$identity);

  /// Serializes this Trade to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Trade &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, amount);

  @override
  String toString() {
    return 'Trade(count: $count, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $TradeCopyWith<$Res> {
  factory $TradeCopyWith(Trade value, $Res Function(Trade) _then) =
      _$TradeCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int? count,
      @JsonKey(name: 'amount') String? amount});
}

/// @nodoc
class _$TradeCopyWithImpl<$Res> implements $TradeCopyWith<$Res> {
  _$TradeCopyWithImpl(this._self, this._then);

  final Trade _self;
  final $Res Function(Trade) _then;

  /// Create a copy of Trade
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? amount = freezed,
  }) {
    return _then(_self.copyWith(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Trade].
extension TradePatterns on Trade {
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
    TResult Function(_Trade value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Trade() when $default != null:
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
    TResult Function(_Trade value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Trade():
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
    TResult? Function(_Trade value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Trade() when $default != null:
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
    TResult Function(@JsonKey(name: 'count') int? count,
            @JsonKey(name: 'amount') String? amount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Trade() when $default != null:
        return $default(_that.count, _that.amount);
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
    TResult Function(@JsonKey(name: 'count') int? count,
            @JsonKey(name: 'amount') String? amount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Trade():
        return $default(_that.count, _that.amount);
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
    TResult? Function(@JsonKey(name: 'count') int? count,
            @JsonKey(name: 'amount') String? amount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Trade() when $default != null:
        return $default(_that.count, _that.amount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Trade implements Trade {
  const _Trade(
      {@JsonKey(name: 'count') this.count,
      @JsonKey(name: 'amount') this.amount});
  factory _Trade.fromJson(Map<String, dynamic> json) => _$TradeFromJson(json);

  @override
  @JsonKey(name: 'count')
  final int? count;
  @override
  @JsonKey(name: 'amount')
  final String? amount;

  /// Create a copy of Trade
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradeCopyWith<_Trade> get copyWith =>
      __$TradeCopyWithImpl<_Trade>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TradeToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Trade &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, amount);

  @override
  String toString() {
    return 'Trade(count: $count, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class _$TradeCopyWith<$Res> implements $TradeCopyWith<$Res> {
  factory _$TradeCopyWith(_Trade value, $Res Function(_Trade) _then) =
      __$TradeCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int? count,
      @JsonKey(name: 'amount') String? amount});
}

/// @nodoc
class __$TradeCopyWithImpl<$Res> implements _$TradeCopyWith<$Res> {
  __$TradeCopyWithImpl(this._self, this._then);

  final _Trade _self;
  final $Res Function(_Trade) _then;

  /// Create a copy of Trade
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = freezed,
    Object? amount = freezed,
  }) {
    return _then(_Trade(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
