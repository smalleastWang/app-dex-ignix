// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'withdraw_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WithdrawData {
  @JsonKey(name: 'available_balance')
  String? get availableBalance;
  @JsonKey(name: 'fee_rate')
  String? get feeRate;
  @JsonKey(name: 'min_amount')
  String? get minAmount;
  @JsonKey(name: 'max_amount_per_day')
  String? get maxAmountPerDay;
  @JsonKey(name: 'curr_amount')
  String? get currAmount;
  @JsonKey(name: 'available_withdraw_balance')
  String? get availableWithdrawBalance;
  @JsonKey(name: 'max_times_per_day')
  int? get maxTimesPerDay;
  @JsonKey(name: 'curr_times')
  int? get currTimes;
  @JsonKey(name: 'has_position')
  bool? get hasPosition;
  @JsonKey(name: 'un_pnl')
  String? get unPnl;
  @JsonKey(name: 'fee')
  String? get fee;

  /// Create a copy of WithdrawData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WithdrawDataCopyWith<WithdrawData> get copyWith =>
      _$WithdrawDataCopyWithImpl<WithdrawData>(
          this as WithdrawData, _$identity);

  /// Serializes this WithdrawData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WithdrawData &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.feeRate, feeRate) || other.feeRate == feeRate) &&
            (identical(other.minAmount, minAmount) ||
                other.minAmount == minAmount) &&
            (identical(other.maxAmountPerDay, maxAmountPerDay) ||
                other.maxAmountPerDay == maxAmountPerDay) &&
            (identical(other.currAmount, currAmount) ||
                other.currAmount == currAmount) &&
            (identical(
                    other.availableWithdrawBalance, availableWithdrawBalance) ||
                other.availableWithdrawBalance == availableWithdrawBalance) &&
            (identical(other.maxTimesPerDay, maxTimesPerDay) ||
                other.maxTimesPerDay == maxTimesPerDay) &&
            (identical(other.currTimes, currTimes) ||
                other.currTimes == currTimes) &&
            (identical(other.hasPosition, hasPosition) ||
                other.hasPosition == hasPosition) &&
            (identical(other.unPnl, unPnl) || other.unPnl == unPnl) &&
            (identical(other.fee, fee) || other.fee == fee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      availableBalance,
      feeRate,
      minAmount,
      maxAmountPerDay,
      currAmount,
      availableWithdrawBalance,
      maxTimesPerDay,
      currTimes,
      hasPosition,
      unPnl,
      fee);

  @override
  String toString() {
    return 'WithdrawData(availableBalance: $availableBalance, feeRate: $feeRate, minAmount: $minAmount, maxAmountPerDay: $maxAmountPerDay, currAmount: $currAmount, availableWithdrawBalance: $availableWithdrawBalance, maxTimesPerDay: $maxTimesPerDay, currTimes: $currTimes, hasPosition: $hasPosition, unPnl: $unPnl, fee: $fee)';
  }
}

/// @nodoc
abstract mixin class $WithdrawDataCopyWith<$Res> {
  factory $WithdrawDataCopyWith(
          WithdrawData value, $Res Function(WithdrawData) _then) =
      _$WithdrawDataCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'fee_rate') String? feeRate,
      @JsonKey(name: 'min_amount') String? minAmount,
      @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
      @JsonKey(name: 'curr_amount') String? currAmount,
      @JsonKey(name: 'available_withdraw_balance')
      String? availableWithdrawBalance,
      @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
      @JsonKey(name: 'curr_times') int? currTimes,
      @JsonKey(name: 'has_position') bool? hasPosition,
      @JsonKey(name: 'un_pnl') String? unPnl,
      @JsonKey(name: 'fee') String? fee});
}

/// @nodoc
class _$WithdrawDataCopyWithImpl<$Res> implements $WithdrawDataCopyWith<$Res> {
  _$WithdrawDataCopyWithImpl(this._self, this._then);

  final WithdrawData _self;
  final $Res Function(WithdrawData) _then;

  /// Create a copy of WithdrawData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? availableBalance = freezed,
    Object? feeRate = freezed,
    Object? minAmount = freezed,
    Object? maxAmountPerDay = freezed,
    Object? currAmount = freezed,
    Object? availableWithdrawBalance = freezed,
    Object? maxTimesPerDay = freezed,
    Object? currTimes = freezed,
    Object? hasPosition = freezed,
    Object? unPnl = freezed,
    Object? fee = freezed,
  }) {
    return _then(_self.copyWith(
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      feeRate: freezed == feeRate
          ? _self.feeRate
          : feeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      minAmount: freezed == minAmount
          ? _self.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      maxAmountPerDay: freezed == maxAmountPerDay
          ? _self.maxAmountPerDay
          : maxAmountPerDay // ignore: cast_nullable_to_non_nullable
              as String?,
      currAmount: freezed == currAmount
          ? _self.currAmount
          : currAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      availableWithdrawBalance: freezed == availableWithdrawBalance
          ? _self.availableWithdrawBalance
          : availableWithdrawBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      maxTimesPerDay: freezed == maxTimesPerDay
          ? _self.maxTimesPerDay
          : maxTimesPerDay // ignore: cast_nullable_to_non_nullable
              as int?,
      currTimes: freezed == currTimes
          ? _self.currTimes
          : currTimes // ignore: cast_nullable_to_non_nullable
              as int?,
      hasPosition: freezed == hasPosition
          ? _self.hasPosition
          : hasPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      unPnl: freezed == unPnl
          ? _self.unPnl
          : unPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [WithdrawData].
extension WithdrawDataPatterns on WithdrawData {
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
    TResult Function(_WithdrawData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WithdrawData() when $default != null:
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
    TResult Function(_WithdrawData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawData():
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
    TResult? Function(_WithdrawData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawData() when $default != null:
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
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'min_amount') String? minAmount,
            @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
            @JsonKey(name: 'curr_amount') String? currAmount,
            @JsonKey(name: 'available_withdraw_balance')
            String? availableWithdrawBalance,
            @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
            @JsonKey(name: 'curr_times') int? currTimes,
            @JsonKey(name: 'has_position') bool? hasPosition,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'fee') String? fee)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WithdrawData() when $default != null:
        return $default(
            _that.availableBalance,
            _that.feeRate,
            _that.minAmount,
            _that.maxAmountPerDay,
            _that.currAmount,
            _that.availableWithdrawBalance,
            _that.maxTimesPerDay,
            _that.currTimes,
            _that.hasPosition,
            _that.unPnl,
            _that.fee);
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
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'min_amount') String? minAmount,
            @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
            @JsonKey(name: 'curr_amount') String? currAmount,
            @JsonKey(name: 'available_withdraw_balance')
            String? availableWithdrawBalance,
            @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
            @JsonKey(name: 'curr_times') int? currTimes,
            @JsonKey(name: 'has_position') bool? hasPosition,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'fee') String? fee)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawData():
        return $default(
            _that.availableBalance,
            _that.feeRate,
            _that.minAmount,
            _that.maxAmountPerDay,
            _that.currAmount,
            _that.availableWithdrawBalance,
            _that.maxTimesPerDay,
            _that.currTimes,
            _that.hasPosition,
            _that.unPnl,
            _that.fee);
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
            @JsonKey(name: 'available_balance') String? availableBalance,
            @JsonKey(name: 'fee_rate') String? feeRate,
            @JsonKey(name: 'min_amount') String? minAmount,
            @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
            @JsonKey(name: 'curr_amount') String? currAmount,
            @JsonKey(name: 'available_withdraw_balance')
            String? availableWithdrawBalance,
            @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
            @JsonKey(name: 'curr_times') int? currTimes,
            @JsonKey(name: 'has_position') bool? hasPosition,
            @JsonKey(name: 'un_pnl') String? unPnl,
            @JsonKey(name: 'fee') String? fee)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WithdrawData() when $default != null:
        return $default(
            _that.availableBalance,
            _that.feeRate,
            _that.minAmount,
            _that.maxAmountPerDay,
            _that.currAmount,
            _that.availableWithdrawBalance,
            _that.maxTimesPerDay,
            _that.currTimes,
            _that.hasPosition,
            _that.unPnl,
            _that.fee);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _WithdrawData implements WithdrawData {
  const _WithdrawData(
      {@JsonKey(name: 'available_balance') this.availableBalance,
      @JsonKey(name: 'fee_rate') this.feeRate,
      @JsonKey(name: 'min_amount') this.minAmount,
      @JsonKey(name: 'max_amount_per_day') this.maxAmountPerDay,
      @JsonKey(name: 'curr_amount') this.currAmount,
      @JsonKey(name: 'available_withdraw_balance')
      this.availableWithdrawBalance,
      @JsonKey(name: 'max_times_per_day') this.maxTimesPerDay,
      @JsonKey(name: 'curr_times') this.currTimes,
      @JsonKey(name: 'has_position') this.hasPosition,
      @JsonKey(name: 'un_pnl') this.unPnl,
      @JsonKey(name: 'fee') this.fee});
  factory _WithdrawData.fromJson(Map<String, dynamic> json) =>
      _$WithdrawDataFromJson(json);

  @override
  @JsonKey(name: 'available_balance')
  final String? availableBalance;
  @override
  @JsonKey(name: 'fee_rate')
  final String? feeRate;
  @override
  @JsonKey(name: 'min_amount')
  final String? minAmount;
  @override
  @JsonKey(name: 'max_amount_per_day')
  final String? maxAmountPerDay;
  @override
  @JsonKey(name: 'curr_amount')
  final String? currAmount;
  @override
  @JsonKey(name: 'available_withdraw_balance')
  final String? availableWithdrawBalance;
  @override
  @JsonKey(name: 'max_times_per_day')
  final int? maxTimesPerDay;
  @override
  @JsonKey(name: 'curr_times')
  final int? currTimes;
  @override
  @JsonKey(name: 'has_position')
  final bool? hasPosition;
  @override
  @JsonKey(name: 'un_pnl')
  final String? unPnl;
  @override
  @JsonKey(name: 'fee')
  final String? fee;

  /// Create a copy of WithdrawData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WithdrawDataCopyWith<_WithdrawData> get copyWith =>
      __$WithdrawDataCopyWithImpl<_WithdrawData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WithdrawDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WithdrawData &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.feeRate, feeRate) || other.feeRate == feeRate) &&
            (identical(other.minAmount, minAmount) ||
                other.minAmount == minAmount) &&
            (identical(other.maxAmountPerDay, maxAmountPerDay) ||
                other.maxAmountPerDay == maxAmountPerDay) &&
            (identical(other.currAmount, currAmount) ||
                other.currAmount == currAmount) &&
            (identical(
                    other.availableWithdrawBalance, availableWithdrawBalance) ||
                other.availableWithdrawBalance == availableWithdrawBalance) &&
            (identical(other.maxTimesPerDay, maxTimesPerDay) ||
                other.maxTimesPerDay == maxTimesPerDay) &&
            (identical(other.currTimes, currTimes) ||
                other.currTimes == currTimes) &&
            (identical(other.hasPosition, hasPosition) ||
                other.hasPosition == hasPosition) &&
            (identical(other.unPnl, unPnl) || other.unPnl == unPnl) &&
            (identical(other.fee, fee) || other.fee == fee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      availableBalance,
      feeRate,
      minAmount,
      maxAmountPerDay,
      currAmount,
      availableWithdrawBalance,
      maxTimesPerDay,
      currTimes,
      hasPosition,
      unPnl,
      fee);

  @override
  String toString() {
    return 'WithdrawData(availableBalance: $availableBalance, feeRate: $feeRate, minAmount: $minAmount, maxAmountPerDay: $maxAmountPerDay, currAmount: $currAmount, availableWithdrawBalance: $availableWithdrawBalance, maxTimesPerDay: $maxTimesPerDay, currTimes: $currTimes, hasPosition: $hasPosition, unPnl: $unPnl, fee: $fee)';
  }
}

/// @nodoc
abstract mixin class _$WithdrawDataCopyWith<$Res>
    implements $WithdrawDataCopyWith<$Res> {
  factory _$WithdrawDataCopyWith(
          _WithdrawData value, $Res Function(_WithdrawData) _then) =
      __$WithdrawDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'fee_rate') String? feeRate,
      @JsonKey(name: 'min_amount') String? minAmount,
      @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
      @JsonKey(name: 'curr_amount') String? currAmount,
      @JsonKey(name: 'available_withdraw_balance')
      String? availableWithdrawBalance,
      @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
      @JsonKey(name: 'curr_times') int? currTimes,
      @JsonKey(name: 'has_position') bool? hasPosition,
      @JsonKey(name: 'un_pnl') String? unPnl,
      @JsonKey(name: 'fee') String? fee});
}

/// @nodoc
class __$WithdrawDataCopyWithImpl<$Res>
    implements _$WithdrawDataCopyWith<$Res> {
  __$WithdrawDataCopyWithImpl(this._self, this._then);

  final _WithdrawData _self;
  final $Res Function(_WithdrawData) _then;

  /// Create a copy of WithdrawData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? availableBalance = freezed,
    Object? feeRate = freezed,
    Object? minAmount = freezed,
    Object? maxAmountPerDay = freezed,
    Object? currAmount = freezed,
    Object? availableWithdrawBalance = freezed,
    Object? maxTimesPerDay = freezed,
    Object? currTimes = freezed,
    Object? hasPosition = freezed,
    Object? unPnl = freezed,
    Object? fee = freezed,
  }) {
    return _then(_WithdrawData(
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      feeRate: freezed == feeRate
          ? _self.feeRate
          : feeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      minAmount: freezed == minAmount
          ? _self.minAmount
          : minAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      maxAmountPerDay: freezed == maxAmountPerDay
          ? _self.maxAmountPerDay
          : maxAmountPerDay // ignore: cast_nullable_to_non_nullable
              as String?,
      currAmount: freezed == currAmount
          ? _self.currAmount
          : currAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      availableWithdrawBalance: freezed == availableWithdrawBalance
          ? _self.availableWithdrawBalance
          : availableWithdrawBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      maxTimesPerDay: freezed == maxTimesPerDay
          ? _self.maxTimesPerDay
          : maxTimesPerDay // ignore: cast_nullable_to_non_nullable
              as int?,
      currTimes: freezed == currTimes
          ? _self.currTimes
          : currTimes // ignore: cast_nullable_to_non_nullable
              as int?,
      hasPosition: freezed == hasPosition
          ? _self.hasPosition
          : hasPosition // ignore: cast_nullable_to_non_nullable
              as bool?,
      unPnl: freezed == unPnl
          ? _self.unPnl
          : unPnl // ignore: cast_nullable_to_non_nullable
              as String?,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
