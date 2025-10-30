// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderItem {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'pool_id')
  int? get poolId;
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'symbol')
  String? get symbol;
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'coin_logo')
  String? get coinLogo;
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
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'pos_mode')
  int? get positionMode;

  /// Create a copy of OpenOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OpenOrderItemCopyWith<OpenOrderItem> get copyWith =>
      _$OpenOrderItemCopyWithImpl<OpenOrderItem>(
          this as OpenOrderItem, _$identity);

  /// Serializes this OpenOrderItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OpenOrderItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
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
                other.createdAt == createdAt) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        symbol,
        pairLogo,
        coinCode,
        coinName,
        coinLogo,
        price,
        size,
        vol,
        leverage,
        orderType,
        orderWay,
        marginType,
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
        createdAt,
        accountId,
        positionMode
      ]);

  @override
  String toString() {
    return 'OpenOrderItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, price: $price, size: $size, vol: $vol, leverage: $leverage, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, feeMode: $feeMode, doneVol: $doneVol, dealPrice: $dealPrice, doneAmount: $doneAmount, doneSize: $doneSize, bizCode: $bizCode, orderStatus: $orderStatus, viewType: $viewType, tpPrice: $tpPrice, slPrice: $slPrice, stopPrice: $stopPrice, updatedAt: $updatedAt, createdAt: $createdAt, accountId: $accountId, positionMode: $positionMode)';
  }
}

/// @nodoc
abstract mixin class $OpenOrderItemCopyWith<$Res> {
  factory $OpenOrderItemCopyWith(
          OpenOrderItem value, $Res Function(OpenOrderItem) _then) =
      _$OpenOrderItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'margin_type') int? marginType,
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
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'pos_mode') int? positionMode});
}

/// @nodoc
class _$OpenOrderItemCopyWithImpl<$Res>
    implements $OpenOrderItemCopyWith<$Res> {
  _$OpenOrderItemCopyWithImpl(this._self, this._then);

  final OpenOrderItem _self;
  final $Res Function(OpenOrderItem) _then;

  /// Create a copy of OpenOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? price = freezed,
    Object? size = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
    Object? orderType = freezed,
    Object? orderWay = freezed,
    Object? marginType = freezed,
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
    Object? accountId = freezed,
    Object? positionMode = freezed,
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
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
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
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [OpenOrderItem].
extension OpenOrderItemPatterns on OpenOrderItem {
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
    TResult Function(_OpenOrderItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem() when $default != null:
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
    TResult Function(_OpenOrderItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem():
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
    TResult? Function(_OpenOrderItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem() when $default != null:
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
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
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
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
            _that.createdAt,
            _that.accountId,
            _that.positionMode);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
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
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem():
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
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
            _that.createdAt,
            _that.accountId,
            _that.positionMode);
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
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'price') String? price,
            @JsonKey(name: 'size') String? size,
            @JsonKey(name: 'vol') String? vol,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_type') String? orderType,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'margin_type') int? marginType,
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
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OpenOrderItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.price,
            _that.size,
            _that.vol,
            _that.leverage,
            _that.orderType,
            _that.orderWay,
            _that.marginType,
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
            _that.createdAt,
            _that.accountId,
            _that.positionMode);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _OpenOrderItem implements OpenOrderItem {
  const _OpenOrderItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'price') this.price,
      @JsonKey(name: 'size') this.size,
      @JsonKey(name: 'vol') this.vol,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'order_type') this.orderType,
      @JsonKey(name: 'order_way') this.orderWay,
      @JsonKey(name: 'margin_type') this.marginType,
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
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'pos_mode') this.positionMode});
  factory _OpenOrderItem.fromJson(Map<String, dynamic> json) =>
      _$OpenOrderItemFromJson(json);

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
  @JsonKey(name: 'symbol')
  final String? symbol;
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'coin_logo')
  final String? coinLogo;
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
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'pos_mode')
  final int? positionMode;

  /// Create a copy of OpenOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OpenOrderItemCopyWith<_OpenOrderItem> get copyWith =>
      __$OpenOrderItemCopyWithImpl<_OpenOrderItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OpenOrderItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OpenOrderItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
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
                other.createdAt == createdAt) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        symbol,
        pairLogo,
        coinCode,
        coinName,
        coinLogo,
        price,
        size,
        vol,
        leverage,
        orderType,
        orderWay,
        marginType,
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
        createdAt,
        accountId,
        positionMode
      ]);

  @override
  String toString() {
    return 'OpenOrderItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, price: $price, size: $size, vol: $vol, leverage: $leverage, orderType: $orderType, orderWay: $orderWay, marginType: $marginType, feeMode: $feeMode, doneVol: $doneVol, dealPrice: $dealPrice, doneAmount: $doneAmount, doneSize: $doneSize, bizCode: $bizCode, orderStatus: $orderStatus, viewType: $viewType, tpPrice: $tpPrice, slPrice: $slPrice, stopPrice: $stopPrice, updatedAt: $updatedAt, createdAt: $createdAt, accountId: $accountId, positionMode: $positionMode)';
  }
}

/// @nodoc
abstract mixin class _$OpenOrderItemCopyWith<$Res>
    implements $OpenOrderItemCopyWith<$Res> {
  factory _$OpenOrderItemCopyWith(
          _OpenOrderItem value, $Res Function(_OpenOrderItem) _then) =
      __$OpenOrderItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'vol') String? vol,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_type') String? orderType,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'margin_type') int? marginType,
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
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'pos_mode') int? positionMode});
}

/// @nodoc
class __$OpenOrderItemCopyWithImpl<$Res>
    implements _$OpenOrderItemCopyWith<$Res> {
  __$OpenOrderItemCopyWithImpl(this._self, this._then);

  final _OpenOrderItem _self;
  final $Res Function(_OpenOrderItem) _then;

  /// Create a copy of OpenOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? price = freezed,
    Object? size = freezed,
    Object? vol = freezed,
    Object? leverage = freezed,
    Object? orderType = freezed,
    Object? orderWay = freezed,
    Object? marginType = freezed,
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
    Object? accountId = freezed,
    Object? positionMode = freezed,
  }) {
    return _then(_OpenOrderItem(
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
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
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
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
