// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_order_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitOrderResult {
  @JsonKey(name: 'request_id')
  String? get requestId;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'order')
  Order? get order;

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitOrderResultCopyWith<SubmitOrderResult> get copyWith =>
      _$SubmitOrderResultCopyWithImpl<SubmitOrderResult>(
          this as SubmitOrderResult, _$identity);

  /// Serializes this SubmitOrderResult to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitOrderResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId, order);

  @override
  String toString() {
    return 'SubmitOrderResult(requestId: $requestId, accountId: $accountId, order: $order)';
  }
}

/// @nodoc
abstract mixin class $SubmitOrderResultCopyWith<$Res> {
  factory $SubmitOrderResultCopyWith(
          SubmitOrderResult value, $Res Function(SubmitOrderResult) _then) =
      _$SubmitOrderResultCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'order') Order? order});

  $OrderCopyWith<$Res>? get order;
}

/// @nodoc
class _$SubmitOrderResultCopyWithImpl<$Res>
    implements $SubmitOrderResultCopyWith<$Res> {
  _$SubmitOrderResultCopyWithImpl(this._self, this._then);

  final SubmitOrderResult _self;
  final $Res Function(SubmitOrderResult) _then;

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
    Object? order = freezed,
  }) {
    return _then(_self.copyWith(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      order: freezed == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as Order?,
    ));
  }

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
      return null;
    }

    return $OrderCopyWith<$Res>(_self.order!, (value) {
      return _then(_self.copyWith(order: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SubmitOrderResult].
extension SubmitOrderResultPatterns on SubmitOrderResult {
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
    TResult Function(_SubmitOrderResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult() when $default != null:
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
    TResult Function(_SubmitOrderResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult():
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
    TResult? Function(_SubmitOrderResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult() when $default != null:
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
            @JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'order') Order? order)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult() when $default != null:
        return $default(_that.requestId, _that.accountId, _that.order);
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
            @JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'order') Order? order)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult():
        return $default(_that.requestId, _that.accountId, _that.order);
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
            @JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'order') Order? order)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitOrderResult() when $default != null:
        return $default(_that.requestId, _that.accountId, _that.order);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubmitOrderResult implements SubmitOrderResult {
  const _SubmitOrderResult(
      {@JsonKey(name: 'request_id') this.requestId,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'order') this.order});
  factory _SubmitOrderResult.fromJson(Map<String, dynamic> json) =>
      _$SubmitOrderResultFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String? requestId;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'order')
  final Order? order;

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitOrderResultCopyWith<_SubmitOrderResult> get copyWith =>
      __$SubmitOrderResultCopyWithImpl<_SubmitOrderResult>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitOrderResultToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitOrderResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId, order);

  @override
  String toString() {
    return 'SubmitOrderResult(requestId: $requestId, accountId: $accountId, order: $order)';
  }
}

/// @nodoc
abstract mixin class _$SubmitOrderResultCopyWith<$Res>
    implements $SubmitOrderResultCopyWith<$Res> {
  factory _$SubmitOrderResultCopyWith(
          _SubmitOrderResult value, $Res Function(_SubmitOrderResult) _then) =
      __$SubmitOrderResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'order') Order? order});

  @override
  $OrderCopyWith<$Res>? get order;
}

/// @nodoc
class __$SubmitOrderResultCopyWithImpl<$Res>
    implements _$SubmitOrderResultCopyWith<$Res> {
  __$SubmitOrderResultCopyWithImpl(this._self, this._then);

  final _SubmitOrderResult _self;
  final $Res Function(_SubmitOrderResult) _then;

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
    Object? order = freezed,
  }) {
    return _then(_SubmitOrderResult(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      order: freezed == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as Order?,
    ));
  }

  /// Create a copy of SubmitOrderResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
      return null;
    }

    return $OrderCopyWith<$Res>(_self.order!, (value) {
      return _then(_self.copyWith(order: value));
    });
  }
}

/// @nodoc
mixin _$Order {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'pool_id')
  int? get poolId;
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'size')
  String? get size;
  @JsonKey(name: 'vol')
  String? get vol;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'order_type')
  String? get orderType;
  @JsonKey(name: 'order_way')
  int? get orderWay;
  @JsonKey(name: 'margin_type')
  int? get marginType;
  @JsonKey(name: 'dual_side')
  bool? get dualSide;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'done_vol')
  String? get doneVol;
  @JsonKey(name: 'deal_price')
  String? get dealPrice;
  @JsonKey(name: 'done_amount')
  String? get doneAmount;
  @JsonKey(name: 'done_size')
  String? get doneSize;
  @JsonKey(name: 'biz_code')
  int? get bizCode;
  @JsonKey(name: 'order_status')
  String? get orderStatus;
  @JsonKey(name: 'view_type')
  String? get viewType;
  @JsonKey(name: 'tp_price')
  String? get tpPrice;
  @JsonKey(name: 'sl_price')
  String? get slPrice;
  @JsonKey(name: 'stop_price')
  String? get stopPrice;
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @JsonKey(name: 'created_at')
  String? get createdAt;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrderCopyWith<Order> get copyWith =>
      _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Order &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.vol, vol) || other.vol == vol) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.dualSide, dualSide) ||
                other.dualSide == dualSide) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.dealPrice, dealPrice) ||
                other.dealPrice == dealPrice) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.bizCode, bizCode) || other.bizCode == bizCode) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.stopPrice, stopPrice) ||
                other.stopPrice == stopPrice) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        coinCode,
        coinName,
        price,
        size,
        vol,
        leverage,
        orderType,
        orderWay,
        marginType,
        dualSide,
        feeMode,
        doneVol,
        dealPrice,
        doneAmount,
        doneSize,
        bizCode,
        orderStatus,
        viewType,
        tpPrice,
        slPrice,
        stopPrice,
        updatedAt,
        createdAt
      ]);

  @override
  String toString() {
    return 'Order(id: $id, poolId: $poolId, pairId: $pairId, coinCode: $coinCode, coinName: $coinName, price: $price, size: $size, vol: $vol, leverage: $leverage, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, dualSide: $dualSide, feeMode: $feeMode, doneVol: $doneVol, dealPrice: $dealPrice, doneAmount: $doneAmount, doneSize: $doneSize, bizCode: $bizCode, orderStatus: $orderStatus, viewType: $viewType, tpPrice: $tpPrice, slPrice: $slPrice, stopPrice: $stopPrice, updatedAt: $updatedAt, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res> {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) =
      _$OrderCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'dual_side') bool? dualSide,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'deal_price') String? dealPrice,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'biz_code') int? bizCode,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'view_type') String? viewType,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'stop_price') String? stopPrice,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class _$OrderCopyWithImpl<$Res> implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? price = freezed,
    Object? size = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
    Object? orderType = freezed,
    Object? orderWay = freezed,
    Object? marginType = freezed,
    Object? dualSide = freezed,
    Object? feeMode = freezed,
    Object? doneVol = freezed,
    Object? dealPrice = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? bizCode = freezed,
    Object? orderStatus = freezed,
    Object? viewType = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? stopPrice = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      orderType: freezed == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      dualSide: freezed == dualSide
          ? _self.dualSide
          : dualSide // ignore: cast_nullable_to_non_nullable
              as bool?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      dealPrice: freezed == dealPrice
          ? _self.dealPrice
          : dealPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      bizCode: freezed == bizCode
          ? _self.bizCode
          : bizCode // ignore: cast_nullable_to_non_nullable
              as int?,
      orderStatus: freezed == orderStatus
          ? _self.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      viewType: freezed == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      stopPrice: freezed == stopPrice
          ? _self.stopPrice
          : stopPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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
    TResult Function(_Order value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Order() when $default != null:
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
    TResult Function(_Order value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Order():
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
    TResult? Function(_Order value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Order() when $default != null:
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'dual_side') bool? dualSide,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'deal_price') String? dealPrice,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'biz_code') int? bizCode,
            @JsonKey(name: 'order_status') String? orderStatus,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'stop_price') String? stopPrice,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Order() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.coinCode,
            _that.coinName,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.dualSide,
            _that.feeMode,
            _that.doneVol,
            _that.dealPrice,
            _that.doneAmount,
            _that.doneSize,
            _that.bizCode,
            _that.orderStatus,
            _that.viewType,
            _that.tpPrice,
            _that.slPrice,
            _that.stopPrice,
            _that.updatedAt,
            _that.createdAt);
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'dual_side') bool? dualSide,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'deal_price') String? dealPrice,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'biz_code') int? bizCode,
            @JsonKey(name: 'order_status') String? orderStatus,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'stop_price') String? stopPrice,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Order():
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.coinCode,
            _that.coinName,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.dualSide,
            _that.feeMode,
            _that.doneVol,
            _that.dealPrice,
            _that.doneAmount,
            _that.doneSize,
            _that.bizCode,
            _that.orderStatus,
            _that.viewType,
            _that.tpPrice,
            _that.slPrice,
            _that.stopPrice,
            _that.updatedAt,
            _that.createdAt);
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'dual_side') bool? dualSide,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'deal_price') String? dealPrice,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'biz_code') int? bizCode,
            @JsonKey(name: 'order_status') String? orderStatus,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'stop_price') String? stopPrice,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Order() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.coinCode,
            _that.coinName,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
            _that.dualSide,
            _that.feeMode,
            _that.doneVol,
            _that.dealPrice,
            _that.doneAmount,
            _that.doneSize,
            _that.bizCode,
            _that.orderStatus,
            _that.viewType,
            _that.tpPrice,
            _that.slPrice,
            _that.stopPrice,
            _that.updatedAt,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Order implements Order {
  const _Order(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'price') this.price,
      @JsonKey(name: 'size') this.size,
      @JsonKey(name: 'vol') this.vol,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'order_type') this.orderType,
      @JsonKey(name: 'order_way') this.orderWay,
      @JsonKey(name: 'margin_type') this.marginType,
      @JsonKey(name: 'dual_side') this.dualSide,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'done_vol') this.doneVol,
      @JsonKey(name: 'deal_price') this.dealPrice,
      @JsonKey(name: 'done_amount') this.doneAmount,
      @JsonKey(name: 'done_size') this.doneSize,
      @JsonKey(name: 'biz_code') this.bizCode,
      @JsonKey(name: 'order_status') this.orderStatus,
      @JsonKey(name: 'view_type') this.viewType,
      @JsonKey(name: 'tp_price') this.tpPrice,
      @JsonKey(name: 'sl_price') this.slPrice,
      @JsonKey(name: 'stop_price') this.stopPrice,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'created_at') this.createdAt});
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'pool_id')
  final int? poolId;
  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'size')
  final String? size;
  @override
  @JsonKey(name: 'vol')
  final String? vol;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'order_type')
  final String? orderType;
  @override
  @JsonKey(name: 'order_way')
  final int? orderWay;
  @override
  @JsonKey(name: 'margin_type')
  final int? marginType;
  @override
  @JsonKey(name: 'dual_side')
  final bool? dualSide;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'done_vol')
  final String? doneVol;
  @override
  @JsonKey(name: 'deal_price')
  final String? dealPrice;
  @override
  @JsonKey(name: 'done_amount')
  final String? doneAmount;
  @override
  @JsonKey(name: 'done_size')
  final String? doneSize;
  @override
  @JsonKey(name: 'biz_code')
  final int? bizCode;
  @override
  @JsonKey(name: 'order_status')
  final String? orderStatus;
  @override
  @JsonKey(name: 'view_type')
  final String? viewType;
  @override
  @JsonKey(name: 'tp_price')
  final String? tpPrice;
  @override
  @JsonKey(name: 'sl_price')
  final String? slPrice;
  @override
  @JsonKey(name: 'stop_price')
  final String? stopPrice;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OrderCopyWith<_Order> get copyWith =>
      __$OrderCopyWithImpl<_Order>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OrderToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Order &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.vol, vol) || other.vol == vol) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.dualSide, dualSide) ||
                other.dualSide == dualSide) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.dealPrice, dealPrice) ||
                other.dealPrice == dealPrice) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.bizCode, bizCode) || other.bizCode == bizCode) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.stopPrice, stopPrice) ||
                other.stopPrice == stopPrice) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        coinCode,
        coinName,
        price,
        size,
        vol,
        leverage,
        orderType,
        orderWay,
        marginType,
        dualSide,
        feeMode,
        doneVol,
        dealPrice,
        doneAmount,
        doneSize,
        bizCode,
        orderStatus,
        viewType,
        tpPrice,
        slPrice,
        stopPrice,
        updatedAt,
        createdAt
      ]);

  @override
  String toString() {
    return 'Order(id: $id, poolId: $poolId, pairId: $pairId, coinCode: $coinCode, coinName: $coinName, price: $price, size: $size, vol: $vol, leverage: $leverage, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, dualSide: $dualSide, feeMode: $feeMode, doneVol: $doneVol, dealPrice: $dealPrice, doneAmount: $doneAmount, doneSize: $doneSize, bizCode: $bizCode, orderStatus: $orderStatus, viewType: $viewType, tpPrice: $tpPrice, slPrice: $slPrice, stopPrice: $stopPrice, updatedAt: $updatedAt, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) =
      __$OrderCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'dual_side') bool? dualSide,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'deal_price') String? dealPrice,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'biz_code') int? bizCode,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'view_type') String? viewType,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'stop_price') String? stopPrice,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class __$OrderCopyWithImpl<$Res> implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? price = freezed,
    Object? size = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
    Object? orderType = freezed,
    Object? orderWay = freezed,
    Object? marginType = freezed,
    Object? dualSide = freezed,
    Object? feeMode = freezed,
    Object? doneVol = freezed,
    Object? dealPrice = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? bizCode = freezed,
    Object? orderStatus = freezed,
    Object? viewType = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? stopPrice = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_Order(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      orderType: freezed == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      dualSide: freezed == dualSide
          ? _self.dualSide
          : dualSide // ignore: cast_nullable_to_non_nullable
              as bool?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      dealPrice: freezed == dealPrice
          ? _self.dealPrice
          : dealPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      bizCode: freezed == bizCode
          ? _self.bizCode
          : bizCode // ignore: cast_nullable_to_non_nullable
              as int?,
      orderStatus: freezed == orderStatus
          ? _self.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      viewType: freezed == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      stopPrice: freezed == stopPrice
          ? _self.stopPrice
          : stopPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
