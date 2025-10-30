// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_order_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitOpenOrderRequest {
  @JsonKey(name: 'request_id')
  int get requestId;
  @JsonKey(name: 'pair_id')
  String get pairId;
  @JsonKey(name: 'pool_id')
  int get poolId;
  @JsonKey(name: 'coin_code')
  String get coinCode;
  @JsonKey(name: 'order_type')
  String get orderType;
  @JsonKey(name: 'order_way')
  int get orderWay;
  @JsonKey(name: 'margin_type')
  int get marginType;
  @JsonKey(name: 'position_mode')
  int get positionMode;
  @JsonKey(name: 'time_in_force')
  String get timeInForce;
  @JsonKey(name: 'fee_mode')
  int get feeMode;
  @JsonKey(name: 'order_mode')
  int get orderMode; // @JsonKey(name: 'referral_code') required String referralCode,
  @JsonKey(name: 'sl_price')
  String? get slPrice;
  @JsonKey(name: 'tp_price')
  String? get tpPrice;
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'vol')
  String? get vol;
  @JsonKey(name: 'leverage')
  int? get leverage;

  /// Create a copy of SubmitOpenOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitOpenOrderRequestCopyWith<SubmitOpenOrderRequest> get copyWith =>
      _$SubmitOpenOrderRequestCopyWithImpl<SubmitOpenOrderRequest>(
          this as SubmitOpenOrderRequest, _$identity);

  /// Serializes this SubmitOpenOrderRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitOpenOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.timeInForce, timeInForce) ||
                other.timeInForce == timeInForce) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.vol, vol) || other.vol == vol) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      orderWay,
      marginType,
      positionMode,
      timeInForce,
      feeMode,
      orderMode,
      slPrice,
      tpPrice,
      price,
      vol,
      leverage);

  @override
  String toString() {
    return 'SubmitOpenOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, positionMode: $positionMode, timeInForce: $timeInForce, feeMode: $feeMode, orderMode: $orderMode, slPrice: $slPrice, tpPrice: $tpPrice, price: $price, vol: $vol, leverage: $leverage)';
  }
}

/// @nodoc
abstract mixin class $SubmitOpenOrderRequestCopyWith<$Res> {
  factory $SubmitOpenOrderRequestCopyWith(SubmitOpenOrderRequest value,
          $Res Function(SubmitOpenOrderRequest) _then) =
      _$SubmitOpenOrderRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'time_in_force') String timeInForce,
      @JsonKey(name: 'fee_mode') int feeMode,
      @JsonKey(name: 'order_mode') int orderMode,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') int? leverage});
}

/// @nodoc
class _$SubmitOpenOrderRequestCopyWithImpl<$Res>
    implements $SubmitOpenOrderRequestCopyWith<$Res> {
  _$SubmitOpenOrderRequestCopyWithImpl(this._self, this._then);

  final SubmitOpenOrderRequest _self;
  final $Res Function(SubmitOpenOrderRequest) _then;

  /// Create a copy of SubmitOpenOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? orderWay = null,
    Object? marginType = null,
    Object? positionMode = null,
    Object? timeInForce = null,
    Object? feeMode = null,
    Object? orderMode = null,
    Object? slPrice = freezed,
    Object? tpPrice = freezed,
    Object? price = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
  }) {
    return _then(_self.copyWith(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      timeInForce: null == timeInForce
          ? _self.timeInForce
          : timeInForce // ignore: cast_nullable_to_non_nullable
              as String,
      feeMode: null == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int,
      orderMode: null == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitOpenOrderRequest].
extension SubmitOpenOrderRequestPatterns on SubmitOpenOrderRequest {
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
    TResult Function(_SubmitOpenOrderRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest() when $default != null:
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
    TResult Function(_SubmitOpenOrderRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest():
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
    TResult? Function(_SubmitOpenOrderRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest() when $default != null:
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'time_in_force') String timeInForce,
            @JsonKey(name: 'fee_mode') int feeMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') int? leverage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.positionMode,
            _that.timeInForce,
            _that.feeMode,
            _that.orderMode,
            _that.slPrice,
            _that.tpPrice,
            _that.price,
            _that.vol,
            _that.leverage);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'time_in_force') String timeInForce,
            @JsonKey(name: 'fee_mode') int feeMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') int? leverage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest():
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.positionMode,
            _that.timeInForce,
            _that.feeMode,
            _that.orderMode,
            _that.slPrice,
            _that.tpPrice,
            _that.price,
            _that.vol,
            _that.leverage);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'time_in_force') String timeInForce,
            @JsonKey(name: 'fee_mode') int feeMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') int? leverage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOpenOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.positionMode,
            _that.timeInForce,
            _that.feeMode,
            _that.orderMode,
            _that.slPrice,
            _that.tpPrice,
            _that.price,
            _that.vol,
            _that.leverage);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitOpenOrderRequest implements SubmitOpenOrderRequest {
  const _SubmitOpenOrderRequest(
      {@JsonKey(name: 'request_id') required this.requestId,
      @JsonKey(name: 'pair_id') required this.pairId,
      @JsonKey(name: 'pool_id') required this.poolId,
      @JsonKey(name: 'coin_code') required this.coinCode,
      @JsonKey(name: 'order_type') required this.orderType,
      @JsonKey(name: 'order_way') required this.orderWay,
      @JsonKey(name: 'margin_type') required this.marginType,
      @JsonKey(name: 'position_mode') required this.positionMode,
      @JsonKey(name: 'time_in_force') required this.timeInForce,
      @JsonKey(name: 'fee_mode') required this.feeMode,
      @JsonKey(name: 'order_mode') required this.orderMode,
      @JsonKey(name: 'sl_price') this.slPrice,
      @JsonKey(name: 'tp_price') this.tpPrice,
      @JsonKey(name: 'price') this.price,
      @JsonKey(name: 'vol') this.vol,
      @JsonKey(name: 'leverage') this.leverage});
  factory _SubmitOpenOrderRequest.fromJson(Map<String, dynamic> json) =>
      _$SubmitOpenOrderRequestFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final int requestId;
  @override
  @JsonKey(name: 'pair_id')
  final String pairId;
  @override
  @JsonKey(name: 'pool_id')
  final int poolId;
  @override
  @JsonKey(name: 'coin_code')
  final String coinCode;
  @override
  @JsonKey(name: 'order_type')
  final String orderType;
  @override
  @JsonKey(name: 'order_way')
  final int orderWay;
  @override
  @JsonKey(name: 'margin_type')
  final int marginType;
  @override
  @JsonKey(name: 'position_mode')
  final int positionMode;
  @override
  @JsonKey(name: 'time_in_force')
  final String timeInForce;
  @override
  @JsonKey(name: 'fee_mode')
  final int feeMode;
  @override
  @JsonKey(name: 'order_mode')
  final int orderMode;
// @JsonKey(name: 'referral_code') required String referralCode,
  @override
  @JsonKey(name: 'sl_price')
  final String? slPrice;
  @override
  @JsonKey(name: 'tp_price')
  final String? tpPrice;
  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'vol')
  final String? vol;
  @override
  @JsonKey(name: 'leverage')
  final int? leverage;

  /// Create a copy of SubmitOpenOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitOpenOrderRequestCopyWith<_SubmitOpenOrderRequest> get copyWith =>
      __$SubmitOpenOrderRequestCopyWithImpl<_SubmitOpenOrderRequest>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitOpenOrderRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitOpenOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.timeInForce, timeInForce) ||
                other.timeInForce == timeInForce) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.vol, vol) || other.vol == vol) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      orderWay,
      marginType,
      positionMode,
      timeInForce,
      feeMode,
      orderMode,
      slPrice,
      tpPrice,
      price,
      vol,
      leverage);

  @override
  String toString() {
    return 'SubmitOpenOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, positionMode: $positionMode, timeInForce: $timeInForce, feeMode: $feeMode, orderMode: $orderMode, slPrice: $slPrice, tpPrice: $tpPrice, price: $price, vol: $vol, leverage: $leverage)';
  }
}

/// @nodoc
abstract mixin class _$SubmitOpenOrderRequestCopyWith<$Res>
    implements $SubmitOpenOrderRequestCopyWith<$Res> {
  factory _$SubmitOpenOrderRequestCopyWith(_SubmitOpenOrderRequest value,
          $Res Function(_SubmitOpenOrderRequest) _then) =
      __$SubmitOpenOrderRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'time_in_force') String timeInForce,
      @JsonKey(name: 'fee_mode') int feeMode,
      @JsonKey(name: 'order_mode') int orderMode,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') int? leverage});
}

/// @nodoc
class __$SubmitOpenOrderRequestCopyWithImpl<$Res>
    implements _$SubmitOpenOrderRequestCopyWith<$Res> {
  __$SubmitOpenOrderRequestCopyWithImpl(this._self, this._then);

  final _SubmitOpenOrderRequest _self;
  final $Res Function(_SubmitOpenOrderRequest) _then;

  /// Create a copy of SubmitOpenOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? orderWay = null,
    Object? marginType = null,
    Object? positionMode = null,
    Object? timeInForce = null,
    Object? feeMode = null,
    Object? orderMode = null,
    Object? slPrice = freezed,
    Object? tpPrice = freezed,
    Object? price = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
  }) {
    return _then(_SubmitOpenOrderRequest(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      timeInForce: null == timeInForce
          ? _self.timeInForce
          : timeInForce // ignore: cast_nullable_to_non_nullable
              as String,
      feeMode: null == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int,
      orderMode: null == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
mixin _$SubmitMarketPriceCloseOrderRequest {
  @JsonKey(name: 'request_id')
  int get requestId;
  @JsonKey(name: 'pair_id')
  String get pairId;
  @JsonKey(name: 'pool_id')
  int get poolId;
  @JsonKey(name: 'coin_code')
  String get coinCode;
  @JsonKey(name: 'order_type')
  String get orderType;
  @JsonKey(name: 'margin_type')
  int get marginType;
  @JsonKey(name: 'order_way')
  int get orderWay;
  @JsonKey(name: 'size')
  String get size;
  @JsonKey(name: 'position_mode')
  int get positionMode;
  @JsonKey(name: 'position_id')
  String get positionId;

  /// Create a copy of SubmitMarketPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitMarketPriceCloseOrderRequestCopyWith<
          SubmitMarketPriceCloseOrderRequest>
      get copyWith => _$SubmitMarketPriceCloseOrderRequestCopyWithImpl<
              SubmitMarketPriceCloseOrderRequest>(
          this as SubmitMarketPriceCloseOrderRequest, _$identity);

  /// Serializes this SubmitMarketPriceCloseOrderRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitMarketPriceCloseOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      marginType,
      orderWay,
      size,
      positionMode,
      positionId);

  @override
  String toString() {
    return 'SubmitMarketPriceCloseOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, marginType: $marginType, orderWay: $orderWay, size: $size, positionMode: $positionMode, positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $SubmitMarketPriceCloseOrderRequestCopyWith<$Res> {
  factory $SubmitMarketPriceCloseOrderRequestCopyWith(
          SubmitMarketPriceCloseOrderRequest value,
          $Res Function(SubmitMarketPriceCloseOrderRequest) _then) =
      _$SubmitMarketPriceCloseOrderRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'size') String size,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'position_id') String positionId});
}

/// @nodoc
class _$SubmitMarketPriceCloseOrderRequestCopyWithImpl<$Res>
    implements $SubmitMarketPriceCloseOrderRequestCopyWith<$Res> {
  _$SubmitMarketPriceCloseOrderRequestCopyWithImpl(this._self, this._then);

  final SubmitMarketPriceCloseOrderRequest _self;
  final $Res Function(SubmitMarketPriceCloseOrderRequest) _then;

  /// Create a copy of SubmitMarketPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? marginType = null,
    Object? orderWay = null,
    Object? size = null,
    Object? positionMode = null,
    Object? positionId = null,
  }) {
    return _then(_self.copyWith(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitMarketPriceCloseOrderRequest].
extension SubmitMarketPriceCloseOrderRequestPatterns
    on SubmitMarketPriceCloseOrderRequest {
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
    TResult Function(_SubmitMarketPriceCloseOrderRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest() when $default != null:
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
    TResult Function(_SubmitMarketPriceCloseOrderRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest():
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
    TResult? Function(_SubmitMarketPriceCloseOrderRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest() when $default != null:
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'size') String size,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'position_id') String positionId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.size,
            _that.positionMode,
            _that.positionId);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'size') String size,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'position_id') String positionId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest():
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.size,
            _that.positionMode,
            _that.positionId);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'size') String size,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'position_id') String positionId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitMarketPriceCloseOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.size,
            _that.positionMode,
            _that.positionId);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitMarketPriceCloseOrderRequest
    implements SubmitMarketPriceCloseOrderRequest {
  const _SubmitMarketPriceCloseOrderRequest(
      {@JsonKey(name: 'request_id') required this.requestId,
      @JsonKey(name: 'pair_id') required this.pairId,
      @JsonKey(name: 'pool_id') required this.poolId,
      @JsonKey(name: 'coin_code') required this.coinCode,
      @JsonKey(name: 'order_type') required this.orderType,
      @JsonKey(name: 'margin_type') required this.marginType,
      @JsonKey(name: 'order_way') required this.orderWay,
      @JsonKey(name: 'size') required this.size,
      @JsonKey(name: 'position_mode') required this.positionMode,
      @JsonKey(name: 'position_id') required this.positionId});
  factory _SubmitMarketPriceCloseOrderRequest.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitMarketPriceCloseOrderRequestFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final int requestId;
  @override
  @JsonKey(name: 'pair_id')
  final String pairId;
  @override
  @JsonKey(name: 'pool_id')
  final int poolId;
  @override
  @JsonKey(name: 'coin_code')
  final String coinCode;
  @override
  @JsonKey(name: 'order_type')
  final String orderType;
  @override
  @JsonKey(name: 'margin_type')
  final int marginType;
  @override
  @JsonKey(name: 'order_way')
  final int orderWay;
  @override
  @JsonKey(name: 'size')
  final String size;
  @override
  @JsonKey(name: 'position_mode')
  final int positionMode;
  @override
  @JsonKey(name: 'position_id')
  final String positionId;

  /// Create a copy of SubmitMarketPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitMarketPriceCloseOrderRequestCopyWith<
          _SubmitMarketPriceCloseOrderRequest>
      get copyWith => __$SubmitMarketPriceCloseOrderRequestCopyWithImpl<
          _SubmitMarketPriceCloseOrderRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitMarketPriceCloseOrderRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitMarketPriceCloseOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      marginType,
      orderWay,
      size,
      positionMode,
      positionId);

  @override
  String toString() {
    return 'SubmitMarketPriceCloseOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, marginType: $marginType, orderWay: $orderWay, size: $size, positionMode: $positionMode, positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class _$SubmitMarketPriceCloseOrderRequestCopyWith<$Res>
    implements $SubmitMarketPriceCloseOrderRequestCopyWith<$Res> {
  factory _$SubmitMarketPriceCloseOrderRequestCopyWith(
          _SubmitMarketPriceCloseOrderRequest value,
          $Res Function(_SubmitMarketPriceCloseOrderRequest) _then) =
      __$SubmitMarketPriceCloseOrderRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'size') String size,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'position_id') String positionId});
}

/// @nodoc
class __$SubmitMarketPriceCloseOrderRequestCopyWithImpl<$Res>
    implements _$SubmitMarketPriceCloseOrderRequestCopyWith<$Res> {
  __$SubmitMarketPriceCloseOrderRequestCopyWithImpl(this._self, this._then);

  final _SubmitMarketPriceCloseOrderRequest _self;
  final $Res Function(_SubmitMarketPriceCloseOrderRequest) _then;

  /// Create a copy of SubmitMarketPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? marginType = null,
    Object? orderWay = null,
    Object? size = null,
    Object? positionMode = null,
    Object? positionId = null,
  }) {
    return _then(_SubmitMarketPriceCloseOrderRequest(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$SubmitLimitPriceCloseOrderRequest {
  @JsonKey(name: 'request_id')
  int get requestId;
  @JsonKey(name: 'pair_id')
  String get pairId;
  @JsonKey(name: 'pool_id')
  int get poolId;
  @JsonKey(name: 'coin_code')
  String get coinCode;
  @JsonKey(name: 'order_type')
  String get orderType;
  @JsonKey(name: 'margin_type')
  int get marginType;
  @JsonKey(name: 'order_way')
  int get orderWay;
  @JsonKey(name: 'position_mode')
  int get positionMode;
  @JsonKey(name: 'order_mode')
  int get orderMode;
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'size')
  String get size;

  /// Create a copy of SubmitLimitPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitLimitPriceCloseOrderRequestCopyWith<SubmitLimitPriceCloseOrderRequest>
      get copyWith => _$SubmitLimitPriceCloseOrderRequestCopyWithImpl<
              SubmitLimitPriceCloseOrderRequest>(
          this as SubmitLimitPriceCloseOrderRequest, _$identity);

  /// Serializes this SubmitLimitPriceCloseOrderRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitLimitPriceCloseOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      marginType,
      orderWay,
      positionMode,
      orderMode,
      price,
      size);

  @override
  String toString() {
    return 'SubmitLimitPriceCloseOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, marginType: $marginType, orderWay: $orderWay, positionMode: $positionMode, orderMode: $orderMode, price: $price, size: $size)';
  }
}

/// @nodoc
abstract mixin class $SubmitLimitPriceCloseOrderRequestCopyWith<$Res> {
  factory $SubmitLimitPriceCloseOrderRequestCopyWith(
          SubmitLimitPriceCloseOrderRequest value,
          $Res Function(SubmitLimitPriceCloseOrderRequest) _then) =
      _$SubmitLimitPriceCloseOrderRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'order_mode') int orderMode,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String size});
}

/// @nodoc
class _$SubmitLimitPriceCloseOrderRequestCopyWithImpl<$Res>
    implements $SubmitLimitPriceCloseOrderRequestCopyWith<$Res> {
  _$SubmitLimitPriceCloseOrderRequestCopyWithImpl(this._self, this._then);

  final SubmitLimitPriceCloseOrderRequest _self;
  final $Res Function(SubmitLimitPriceCloseOrderRequest) _then;

  /// Create a copy of SubmitLimitPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? marginType = null,
    Object? orderWay = null,
    Object? positionMode = null,
    Object? orderMode = null,
    Object? price = freezed,
    Object? size = null,
  }) {
    return _then(_self.copyWith(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      orderMode: null == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitLimitPriceCloseOrderRequest].
extension SubmitLimitPriceCloseOrderRequestPatterns
    on SubmitLimitPriceCloseOrderRequest {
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
    TResult Function(_SubmitLimitPriceCloseOrderRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest() when $default != null:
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
    TResult Function(_SubmitLimitPriceCloseOrderRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest():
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
    TResult? Function(_SubmitLimitPriceCloseOrderRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest() when $default != null:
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String size)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.positionMode,
            _that.orderMode,
            _that.price,
            _that.size);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String size)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest():
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.positionMode,
            _that.orderMode,
            _that.price,
            _that.size);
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
            @JsonKey(name: 'request_id') int requestId,
            @JsonKey(name: 'pair_id') String pairId,
            @JsonKey(name: 'pool_id') int poolId,
            @JsonKey(name: 'coin_code') String coinCode,
            @JsonKey(name: 'order_type') String orderType,
            @JsonKey(name: 'margin_type') int marginType,
            @JsonKey(name: 'order_way') int orderWay,
            @JsonKey(name: 'position_mode') int positionMode,
            @JsonKey(name: 'order_mode') int orderMode,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String size)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitLimitPriceCloseOrderRequest() when $default != null:
        return $default(
            _that.requestId,
            _that.pairId,
            _that.poolId,
            _that.coinCode,
            _that.orderType,
            _that.marginType,
            _that.orderWay,
            _that.positionMode,
            _that.orderMode,
            _that.price,
            _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitLimitPriceCloseOrderRequest
    implements SubmitLimitPriceCloseOrderRequest {
  const _SubmitLimitPriceCloseOrderRequest(
      {@JsonKey(name: 'request_id') required this.requestId,
      @JsonKey(name: 'pair_id') required this.pairId,
      @JsonKey(name: 'pool_id') required this.poolId,
      @JsonKey(name: 'coin_code') required this.coinCode,
      @JsonKey(name: 'order_type') required this.orderType,
      @JsonKey(name: 'margin_type') required this.marginType,
      @JsonKey(name: 'order_way') required this.orderWay,
      @JsonKey(name: 'position_mode') required this.positionMode,
      @JsonKey(name: 'order_mode') required this.orderMode,
      @JsonKey(name: 'price') required this.price,
      @JsonKey(name: 'size') required this.size});
  factory _SubmitLimitPriceCloseOrderRequest.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitLimitPriceCloseOrderRequestFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final int requestId;
  @override
  @JsonKey(name: 'pair_id')
  final String pairId;
  @override
  @JsonKey(name: 'pool_id')
  final int poolId;
  @override
  @JsonKey(name: 'coin_code')
  final String coinCode;
  @override
  @JsonKey(name: 'order_type')
  final String orderType;
  @override
  @JsonKey(name: 'margin_type')
  final int marginType;
  @override
  @JsonKey(name: 'order_way')
  final int orderWay;
  @override
  @JsonKey(name: 'position_mode')
  final int positionMode;
  @override
  @JsonKey(name: 'order_mode')
  final int orderMode;
  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'size')
  final String size;

  /// Create a copy of SubmitLimitPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitLimitPriceCloseOrderRequestCopyWith<
          _SubmitLimitPriceCloseOrderRequest>
      get copyWith => __$SubmitLimitPriceCloseOrderRequestCopyWithImpl<
          _SubmitLimitPriceCloseOrderRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitLimitPriceCloseOrderRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitLimitPriceCloseOrderRequest &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      requestId,
      pairId,
      poolId,
      coinCode,
      orderType,
      marginType,
      orderWay,
      positionMode,
      orderMode,
      price,
      size);

  @override
  String toString() {
    return 'SubmitLimitPriceCloseOrderRequest(requestId: $requestId, pairId: $pairId, poolId: $poolId, coinCode: $coinCode, orderType: $orderType, marginType: $marginType, orderWay: $orderWay, positionMode: $positionMode, orderMode: $orderMode, price: $price, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$SubmitLimitPriceCloseOrderRequestCopyWith<$Res>
    implements $SubmitLimitPriceCloseOrderRequestCopyWith<$Res> {
  factory _$SubmitLimitPriceCloseOrderRequestCopyWith(
          _SubmitLimitPriceCloseOrderRequest value,
          $Res Function(_SubmitLimitPriceCloseOrderRequest) _then) =
      __$SubmitLimitPriceCloseOrderRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') int requestId,
      @JsonKey(name: 'pair_id') String pairId,
      @JsonKey(name: 'pool_id') int poolId,
      @JsonKey(name: 'coin_code') String coinCode,
      @JsonKey(name: 'order_type') String orderType,
      @JsonKey(name: 'margin_type') int marginType,
      @JsonKey(name: 'order_way') int orderWay,
      @JsonKey(name: 'position_mode') int positionMode,
      @JsonKey(name: 'order_mode') int orderMode,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String size});
}

/// @nodoc
class __$SubmitLimitPriceCloseOrderRequestCopyWithImpl<$Res>
    implements _$SubmitLimitPriceCloseOrderRequestCopyWith<$Res> {
  __$SubmitLimitPriceCloseOrderRequestCopyWithImpl(this._self, this._then);

  final _SubmitLimitPriceCloseOrderRequest _self;
  final $Res Function(_SubmitLimitPriceCloseOrderRequest) _then;

  /// Create a copy of SubmitLimitPriceCloseOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = null,
    Object? pairId = null,
    Object? poolId = null,
    Object? coinCode = null,
    Object? orderType = null,
    Object? marginType = null,
    Object? orderWay = null,
    Object? positionMode = null,
    Object? orderMode = null,
    Object? price = freezed,
    Object? size = null,
  }) {
    return _then(_SubmitLimitPriceCloseOrderRequest(
      requestId: null == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as int,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      poolId: null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      orderType: null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String,
      marginType: null == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int,
      orderWay: null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int,
      positionMode: null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int,
      orderMode: null == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
