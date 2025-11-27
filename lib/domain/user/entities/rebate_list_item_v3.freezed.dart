// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rebate_list_item_v3.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RebateListItemV3 {
  @JsonKey(name: 'time')
  String? get time;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'nickname')
  String? get nickname;
  @JsonKey(name: 'source')
  num? get source;
  @JsonKey(name: 'rebate_rate')
  num? get rebateRate;
  @JsonKey(name: 'coin_price')
  num? get coinPrice;
  @JsonKey(name: 'volume_of_business')
  int? get volumeOfBusiness;
  @JsonKey(name: 'total_fee')
  num? get totalFee;
  @JsonKey(name: 'total_profit')
  num? get totalProfit;
  @JsonKey(name: 'earn_point')
  num? get earnPoint;
  @JsonKey(name: 'rebate_amount')
  num? get rebateAmount;

  /// Create a copy of RebateListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RebateListItemV3CopyWith<RebateListItemV3> get copyWith =>
      _$RebateListItemV3CopyWithImpl<RebateListItemV3>(
          this as RebateListItemV3, _$identity);

  /// Serializes this RebateListItemV3 to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RebateListItemV3 &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.rebateRate, rebateRate) ||
                other.rebateRate == rebateRate) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.volumeOfBusiness, volumeOfBusiness) ||
                other.volumeOfBusiness == volumeOfBusiness) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.earnPoint, earnPoint) ||
                other.earnPoint == earnPoint) &&
            (identical(other.rebateAmount, rebateAmount) ||
                other.rebateAmount == rebateAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      time,
      accountId,
      nickname,
      source,
      rebateRate,
      coinPrice,
      volumeOfBusiness,
      totalFee,
      totalProfit,
      earnPoint,
      rebateAmount);

  @override
  String toString() {
    return 'RebateListItemV3(time: $time, accountId: $accountId, nickname: $nickname, source: $source, rebateRate: $rebateRate, coinPrice: $coinPrice, volumeOfBusiness: $volumeOfBusiness, totalFee: $totalFee, totalProfit: $totalProfit, earnPoint: $earnPoint, rebateAmount: $rebateAmount)';
  }
}

/// @nodoc
abstract mixin class $RebateListItemV3CopyWith<$Res> {
  factory $RebateListItemV3CopyWith(
          RebateListItemV3 value, $Res Function(RebateListItemV3) _then) =
      _$RebateListItemV3CopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'time') String? time,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'source') num? source,
      @JsonKey(name: 'rebate_rate') num? rebateRate,
      @JsonKey(name: 'coin_price') num? coinPrice,
      @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
      @JsonKey(name: 'total_fee') num? totalFee,
      @JsonKey(name: 'total_profit') num? totalProfit,
      @JsonKey(name: 'earn_point') num? earnPoint,
      @JsonKey(name: 'rebate_amount') num? rebateAmount});
}

/// @nodoc
class _$RebateListItemV3CopyWithImpl<$Res>
    implements $RebateListItemV3CopyWith<$Res> {
  _$RebateListItemV3CopyWithImpl(this._self, this._then);

  final RebateListItemV3 _self;
  final $Res Function(RebateListItemV3) _then;

  /// Create a copy of RebateListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = freezed,
    Object? accountId = freezed,
    Object? nickname = freezed,
    Object? source = freezed,
    Object? rebateRate = freezed,
    Object? coinPrice = freezed,
    Object? volumeOfBusiness = freezed,
    Object? totalFee = freezed,
    Object? totalProfit = freezed,
    Object? earnPoint = freezed,
    Object? rebateAmount = freezed,
  }) {
    return _then(_self.copyWith(
      time: freezed == time
          ? _self.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateRate: freezed == rebateRate
          ? _self.rebateRate
          : rebateRate // ignore: cast_nullable_to_non_nullable
              as num?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as num?,
      volumeOfBusiness: freezed == volumeOfBusiness
          ? _self.volumeOfBusiness
          : volumeOfBusiness // ignore: cast_nullable_to_non_nullable
              as int?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as num?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as num?,
      earnPoint: freezed == earnPoint
          ? _self.earnPoint
          : earnPoint // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateAmount: freezed == rebateAmount
          ? _self.rebateAmount
          : rebateAmount // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
  }
}

/// Adds pattern-matching-related methods to [RebateListItemV3].
extension RebateListItemV3Patterns on RebateListItemV3 {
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
    TResult Function(_RebateListItemV3 value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3() when $default != null:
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
    TResult Function(_RebateListItemV3 value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3():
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
    TResult? Function(_RebateListItemV3 value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3() when $default != null:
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
            @JsonKey(name: 'time') String? time,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'source') num? source,
            @JsonKey(name: 'rebate_rate') num? rebateRate,
            @JsonKey(name: 'coin_price') num? coinPrice,
            @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'earn_point') num? earnPoint,
            @JsonKey(name: 'rebate_amount') num? rebateAmount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3() when $default != null:
        return $default(
            _that.time,
            _that.accountId,
            _that.nickname,
            _that.source,
            _that.rebateRate,
            _that.coinPrice,
            _that.volumeOfBusiness,
            _that.totalFee,
            _that.totalProfit,
            _that.earnPoint,
            _that.rebateAmount);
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
            @JsonKey(name: 'time') String? time,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'source') num? source,
            @JsonKey(name: 'rebate_rate') num? rebateRate,
            @JsonKey(name: 'coin_price') num? coinPrice,
            @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'earn_point') num? earnPoint,
            @JsonKey(name: 'rebate_amount') num? rebateAmount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3():
        return $default(
            _that.time,
            _that.accountId,
            _that.nickname,
            _that.source,
            _that.rebateRate,
            _that.coinPrice,
            _that.volumeOfBusiness,
            _that.totalFee,
            _that.totalProfit,
            _that.earnPoint,
            _that.rebateAmount);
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
            @JsonKey(name: 'time') String? time,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'source') num? source,
            @JsonKey(name: 'rebate_rate') num? rebateRate,
            @JsonKey(name: 'coin_price') num? coinPrice,
            @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'earn_point') num? earnPoint,
            @JsonKey(name: 'rebate_amount') num? rebateAmount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateListItemV3() when $default != null:
        return $default(
            _that.time,
            _that.accountId,
            _that.nickname,
            _that.source,
            _that.rebateRate,
            _that.coinPrice,
            _that.volumeOfBusiness,
            _that.totalFee,
            _that.totalProfit,
            _that.earnPoint,
            _that.rebateAmount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RebateListItemV3 implements RebateListItemV3 {
  const _RebateListItemV3(
      {@JsonKey(name: 'time') this.time,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'nickname') this.nickname,
      @JsonKey(name: 'source') this.source,
      @JsonKey(name: 'rebate_rate') this.rebateRate,
      @JsonKey(name: 'coin_price') this.coinPrice,
      @JsonKey(name: 'volume_of_business') this.volumeOfBusiness,
      @JsonKey(name: 'total_fee') this.totalFee,
      @JsonKey(name: 'total_profit') this.totalProfit,
      @JsonKey(name: 'earn_point') this.earnPoint,
      @JsonKey(name: 'rebate_amount') this.rebateAmount});
  factory _RebateListItemV3.fromJson(Map<String, dynamic> json) =>
      _$RebateListItemV3FromJson(json);

  @override
  @JsonKey(name: 'time')
  final String? time;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'nickname')
  final String? nickname;
  @override
  @JsonKey(name: 'source')
  final num? source;
  @override
  @JsonKey(name: 'rebate_rate')
  final num? rebateRate;
  @override
  @JsonKey(name: 'coin_price')
  final num? coinPrice;
  @override
  @JsonKey(name: 'volume_of_business')
  final int? volumeOfBusiness;
  @override
  @JsonKey(name: 'total_fee')
  final num? totalFee;
  @override
  @JsonKey(name: 'total_profit')
  final num? totalProfit;
  @override
  @JsonKey(name: 'earn_point')
  final num? earnPoint;
  @override
  @JsonKey(name: 'rebate_amount')
  final num? rebateAmount;

  /// Create a copy of RebateListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RebateListItemV3CopyWith<_RebateListItemV3> get copyWith =>
      __$RebateListItemV3CopyWithImpl<_RebateListItemV3>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RebateListItemV3ToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RebateListItemV3 &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.rebateRate, rebateRate) ||
                other.rebateRate == rebateRate) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.volumeOfBusiness, volumeOfBusiness) ||
                other.volumeOfBusiness == volumeOfBusiness) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.earnPoint, earnPoint) ||
                other.earnPoint == earnPoint) &&
            (identical(other.rebateAmount, rebateAmount) ||
                other.rebateAmount == rebateAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      time,
      accountId,
      nickname,
      source,
      rebateRate,
      coinPrice,
      volumeOfBusiness,
      totalFee,
      totalProfit,
      earnPoint,
      rebateAmount);

  @override
  String toString() {
    return 'RebateListItemV3(time: $time, accountId: $accountId, nickname: $nickname, source: $source, rebateRate: $rebateRate, coinPrice: $coinPrice, volumeOfBusiness: $volumeOfBusiness, totalFee: $totalFee, totalProfit: $totalProfit, earnPoint: $earnPoint, rebateAmount: $rebateAmount)';
  }
}

/// @nodoc
abstract mixin class _$RebateListItemV3CopyWith<$Res>
    implements $RebateListItemV3CopyWith<$Res> {
  factory _$RebateListItemV3CopyWith(
          _RebateListItemV3 value, $Res Function(_RebateListItemV3) _then) =
      __$RebateListItemV3CopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'time') String? time,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'source') num? source,
      @JsonKey(name: 'rebate_rate') num? rebateRate,
      @JsonKey(name: 'coin_price') num? coinPrice,
      @JsonKey(name: 'volume_of_business') int? volumeOfBusiness,
      @JsonKey(name: 'total_fee') num? totalFee,
      @JsonKey(name: 'total_profit') num? totalProfit,
      @JsonKey(name: 'earn_point') num? earnPoint,
      @JsonKey(name: 'rebate_amount') num? rebateAmount});
}

/// @nodoc
class __$RebateListItemV3CopyWithImpl<$Res>
    implements _$RebateListItemV3CopyWith<$Res> {
  __$RebateListItemV3CopyWithImpl(this._self, this._then);

  final _RebateListItemV3 _self;
  final $Res Function(_RebateListItemV3) _then;

  /// Create a copy of RebateListItemV3
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? time = freezed,
    Object? accountId = freezed,
    Object? nickname = freezed,
    Object? source = freezed,
    Object? rebateRate = freezed,
    Object? coinPrice = freezed,
    Object? volumeOfBusiness = freezed,
    Object? totalFee = freezed,
    Object? totalProfit = freezed,
    Object? earnPoint = freezed,
    Object? rebateAmount = freezed,
  }) {
    return _then(_RebateListItemV3(
      time: freezed == time
          ? _self.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateRate: freezed == rebateRate
          ? _self.rebateRate
          : rebateRate // ignore: cast_nullable_to_non_nullable
              as num?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as num?,
      volumeOfBusiness: freezed == volumeOfBusiness
          ? _self.volumeOfBusiness
          : volumeOfBusiness // ignore: cast_nullable_to_non_nullable
              as int?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as num?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as num?,
      earnPoint: freezed == earnPoint
          ? _self.earnPoint
          : earnPoint // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateAmount: freezed == rebateAmount
          ? _self.rebateAmount
          : rebateAmount // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
  }
}

// dart format on
