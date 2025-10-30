// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trade.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicTrade {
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
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'order_way')
  int? get orderWay;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'margin_type')
  int? get marginType;
  @JsonKey(name: 'view_type')
  String? get viewType;
  @JsonKey(name: 'entry_price')
  String? get entryPrice;
  @JsonKey(name: 'maker_coin')
  String? get makerCoin;
  @JsonKey(name: 'maker_coin_name')
  String? get makerCoinName;
  @JsonKey(name: 'done_price')
  String? get donePrice;
  @JsonKey(name: 'done_vol')
  String? get doneVol;
  @JsonKey(name: 'done_vol_usd')
  String? get doneVolUsd;
  @JsonKey(name: 'done_amount')
  String? get doneAmount;
  @JsonKey(name: 'done_size')
  String? get doneSize;
  @JsonKey(name: 'done_pnl')
  String? get donePnl;
  @JsonKey(name: 'done_pnl_usd')
  String? get donePnlUsd;
  @JsonKey(name: 'done_fee')
  String? get doneFee;
  @JsonKey(name: 'funding_fee')
  String? get fundingFee;
  @JsonKey(name: 'coin_price')
  String? get coinPrice;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'order_price')
  String? get orderPrice;
  @JsonKey(name: 'roe')
  String? get roe;

  /// Create a copy of PublicTrade
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicTradeCopyWith<PublicTrade> get copyWith =>
      _$PublicTradeCopyWithImpl<PublicTrade>(this as PublicTrade, _$identity);

  /// Serializes this PublicTrade to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicTrade &&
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
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.makerCoin, makerCoin) ||
                other.makerCoin == makerCoin) &&
            (identical(other.makerCoinName, makerCoinName) ||
                other.makerCoinName == makerCoinName) &&
            (identical(other.donePrice, donePrice) ||
                other.donePrice == donePrice) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.doneVolUsd, doneVolUsd) ||
                other.doneVolUsd == doneVolUsd) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.donePnlUsd, donePnlUsd) ||
                other.donePnlUsd == donePnlUsd) &&
            (identical(other.doneFee, doneFee) || other.doneFee == doneFee) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.orderPrice, orderPrice) ||
                other.orderPrice == orderPrice) &&
            (identical(other.roe, roe) || other.roe == roe));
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
        userName,
        accountId,
        leverage,
        orderWay,
        feeMode,
        marginType,
        viewType,
        entryPrice,
        makerCoin,
        makerCoinName,
        donePrice,
        doneVol,
        doneVolUsd,
        doneAmount,
        doneSize,
        donePnl,
        donePnlUsd,
        doneFee,
        fundingFee,
        coinPrice,
        createdAt,
        orderPrice,
        roe
      ]);

  @override
  String toString() {
    return 'PublicTrade(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, userName: $userName, accountId: $accountId, leverage: $leverage, orderWay: $orderWay, feeMode: $feeMode, marginType: $marginType, viewType: $viewType, entryPrice: $entryPrice, makerCoin: $makerCoin, makerCoinName: $makerCoinName, donePrice: $donePrice, doneVol: $doneVol, doneVolUsd: $doneVolUsd, doneAmount: $doneAmount, doneSize: $doneSize, donePnl: $donePnl, donePnlUsd: $donePnlUsd, doneFee: $doneFee, fundingFee: $fundingFee, coinPrice: $coinPrice, createdAt: $createdAt, orderPrice: $orderPrice, roe: $roe)';
  }
}

/// @nodoc
abstract mixin class $PublicTradeCopyWith<$Res> {
  factory $PublicTradeCopyWith(
          PublicTrade value, $Res Function(PublicTrade) _then) =
      _$PublicTradeCopyWithImpl;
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
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'view_type') String? viewType,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'maker_coin') String? makerCoin,
      @JsonKey(name: 'maker_coin_name') String? makerCoinName,
      @JsonKey(name: 'done_price') String? donePrice,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
      @JsonKey(name: 'done_fee') String? doneFee,
      @JsonKey(name: 'funding_fee') String? fundingFee,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'order_price') String? orderPrice,
      @JsonKey(name: 'roe') String? roe});
}

/// @nodoc
class _$PublicTradeCopyWithImpl<$Res> implements $PublicTradeCopyWith<$Res> {
  _$PublicTradeCopyWithImpl(this._self, this._then);

  final PublicTrade _self;
  final $Res Function(PublicTrade) _then;

  /// Create a copy of PublicTrade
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
    Object? userName = freezed,
    Object? accountId = freezed,
    Object? leverage = freezed,
    Object? orderWay = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? viewType = freezed,
    Object? entryPrice = freezed,
    Object? makerCoin = freezed,
    Object? makerCoinName = freezed,
    Object? donePrice = freezed,
    Object? doneVol = freezed,
    Object? doneVolUsd = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? donePnl = freezed,
    Object? donePnlUsd = freezed,
    Object? doneFee = freezed,
    Object? fundingFee = freezed,
    Object? coinPrice = freezed,
    Object? createdAt = freezed,
    Object? orderPrice = freezed,
    Object? roe = freezed,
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
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      viewType: freezed == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoin: freezed == makerCoin
          ? _self.makerCoin
          : makerCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinName: freezed == makerCoinName
          ? _self.makerCoinName
          : makerCoinName // ignore: cast_nullable_to_non_nullable
              as String?,
      donePrice: freezed == donePrice
          ? _self.donePrice
          : donePrice // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVolUsd: freezed == doneVolUsd
          ? _self.doneVolUsd
          : doneVolUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnlUsd: freezed == donePnlUsd
          ? _self.donePnlUsd
          : donePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      doneFee: freezed == doneFee
          ? _self.doneFee
          : doneFee // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFee: freezed == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      orderPrice: freezed == orderPrice
          ? _self.orderPrice
          : orderPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicTrade].
extension PublicTradePatterns on PublicTrade {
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
    TResult Function(_PublicTrade value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicTrade() when $default != null:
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
    TResult Function(_PublicTrade value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrade():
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
    TResult? Function(_PublicTrade value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrade() when $default != null:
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'done_fee') String? doneFee,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'coin_price') String? coinPrice,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'order_price') String? orderPrice,
            @JsonKey(name: 'roe') String? roe)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicTrade() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.userName,
            _that.accountId,
            _that.leverage,
            _that.orderWay,
            _that.feeMode,
            _that.marginType,
            _that.viewType,
            _that.entryPrice,
            _that.makerCoin,
            _that.makerCoinName,
            _that.donePrice,
            _that.doneVol,
            _that.doneVolUsd,
            _that.doneAmount,
            _that.doneSize,
            _that.donePnl,
            _that.donePnlUsd,
            _that.doneFee,
            _that.fundingFee,
            _that.coinPrice,
            _that.createdAt,
            _that.orderPrice,
            _that.roe);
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'done_fee') String? doneFee,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'coin_price') String? coinPrice,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'order_price') String? orderPrice,
            @JsonKey(name: 'roe') String? roe)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrade():
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.userName,
            _that.accountId,
            _that.leverage,
            _that.orderWay,
            _that.feeMode,
            _that.marginType,
            _that.viewType,
            _that.entryPrice,
            _that.makerCoin,
            _that.makerCoinName,
            _that.donePrice,
            _that.doneVol,
            _that.doneVolUsd,
            _that.doneAmount,
            _that.doneSize,
            _that.donePnl,
            _that.donePnlUsd,
            _that.doneFee,
            _that.fundingFee,
            _that.coinPrice,
            _that.createdAt,
            _that.orderPrice,
            _that.roe);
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'view_type') String? viewType,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'done_fee') String? doneFee,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'coin_price') String? coinPrice,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'order_price') String? orderPrice,
            @JsonKey(name: 'roe') String? roe)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrade() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.userName,
            _that.accountId,
            _that.leverage,
            _that.orderWay,
            _that.feeMode,
            _that.marginType,
            _that.viewType,
            _that.entryPrice,
            _that.makerCoin,
            _that.makerCoinName,
            _that.donePrice,
            _that.doneVol,
            _that.doneVolUsd,
            _that.doneAmount,
            _that.doneSize,
            _that.donePnl,
            _that.donePnlUsd,
            _that.doneFee,
            _that.fundingFee,
            _that.coinPrice,
            _that.createdAt,
            _that.orderPrice,
            _that.roe);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicTrade implements PublicTrade {
  const _PublicTrade(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'order_way') this.orderWay,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'margin_type') this.marginType,
      @JsonKey(name: 'view_type') this.viewType,
      @JsonKey(name: 'entry_price') this.entryPrice,
      @JsonKey(name: 'maker_coin') this.makerCoin,
      @JsonKey(name: 'maker_coin_name') this.makerCoinName,
      @JsonKey(name: 'done_price') this.donePrice,
      @JsonKey(name: 'done_vol') this.doneVol,
      @JsonKey(name: 'done_vol_usd') this.doneVolUsd,
      @JsonKey(name: 'done_amount') this.doneAmount,
      @JsonKey(name: 'done_size') this.doneSize,
      @JsonKey(name: 'done_pnl') this.donePnl,
      @JsonKey(name: 'done_pnl_usd') this.donePnlUsd,
      @JsonKey(name: 'done_fee') this.doneFee,
      @JsonKey(name: 'funding_fee') this.fundingFee,
      @JsonKey(name: 'coin_price') this.coinPrice,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'order_price') this.orderPrice,
      @JsonKey(name: 'roe') this.roe});
  factory _PublicTrade.fromJson(Map<String, dynamic> json) =>
      _$PublicTradeFromJson(json);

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
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'order_way')
  final int? orderWay;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'margin_type')
  final int? marginType;
  @override
  @JsonKey(name: 'view_type')
  final String? viewType;
  @override
  @JsonKey(name: 'entry_price')
  final String? entryPrice;
  @override
  @JsonKey(name: 'maker_coin')
  final String? makerCoin;
  @override
  @JsonKey(name: 'maker_coin_name')
  final String? makerCoinName;
  @override
  @JsonKey(name: 'done_price')
  final String? donePrice;
  @override
  @JsonKey(name: 'done_vol')
  final String? doneVol;
  @override
  @JsonKey(name: 'done_vol_usd')
  final String? doneVolUsd;
  @override
  @JsonKey(name: 'done_amount')
  final String? doneAmount;
  @override
  @JsonKey(name: 'done_size')
  final String? doneSize;
  @override
  @JsonKey(name: 'done_pnl')
  final String? donePnl;
  @override
  @JsonKey(name: 'done_pnl_usd')
  final String? donePnlUsd;
  @override
  @JsonKey(name: 'done_fee')
  final String? doneFee;
  @override
  @JsonKey(name: 'funding_fee')
  final String? fundingFee;
  @override
  @JsonKey(name: 'coin_price')
  final String? coinPrice;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'order_price')
  final String? orderPrice;
  @override
  @JsonKey(name: 'roe')
  final String? roe;

  /// Create a copy of PublicTrade
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicTradeCopyWith<_PublicTrade> get copyWith =>
      __$PublicTradeCopyWithImpl<_PublicTrade>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicTradeToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicTrade &&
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
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.makerCoin, makerCoin) ||
                other.makerCoin == makerCoin) &&
            (identical(other.makerCoinName, makerCoinName) ||
                other.makerCoinName == makerCoinName) &&
            (identical(other.donePrice, donePrice) ||
                other.donePrice == donePrice) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.doneVolUsd, doneVolUsd) ||
                other.doneVolUsd == doneVolUsd) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.donePnlUsd, donePnlUsd) ||
                other.donePnlUsd == donePnlUsd) &&
            (identical(other.doneFee, doneFee) || other.doneFee == doneFee) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.orderPrice, orderPrice) ||
                other.orderPrice == orderPrice) &&
            (identical(other.roe, roe) || other.roe == roe));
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
        userName,
        accountId,
        leverage,
        orderWay,
        feeMode,
        marginType,
        viewType,
        entryPrice,
        makerCoin,
        makerCoinName,
        donePrice,
        doneVol,
        doneVolUsd,
        doneAmount,
        doneSize,
        donePnl,
        donePnlUsd,
        doneFee,
        fundingFee,
        coinPrice,
        createdAt,
        orderPrice,
        roe
      ]);

  @override
  String toString() {
    return 'PublicTrade(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, userName: $userName, accountId: $accountId, leverage: $leverage, orderWay: $orderWay, feeMode: $feeMode, marginType: $marginType, viewType: $viewType, entryPrice: $entryPrice, makerCoin: $makerCoin, makerCoinName: $makerCoinName, donePrice: $donePrice, doneVol: $doneVol, doneVolUsd: $doneVolUsd, doneAmount: $doneAmount, doneSize: $doneSize, donePnl: $donePnl, donePnlUsd: $donePnlUsd, doneFee: $doneFee, fundingFee: $fundingFee, coinPrice: $coinPrice, createdAt: $createdAt, orderPrice: $orderPrice, roe: $roe)';
  }
}

/// @nodoc
abstract mixin class _$PublicTradeCopyWith<$Res>
    implements $PublicTradeCopyWith<$Res> {
  factory _$PublicTradeCopyWith(
          _PublicTrade value, $Res Function(_PublicTrade) _then) =
      __$PublicTradeCopyWithImpl;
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
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'view_type') String? viewType,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'maker_coin') String? makerCoin,
      @JsonKey(name: 'maker_coin_name') String? makerCoinName,
      @JsonKey(name: 'done_price') String? donePrice,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
      @JsonKey(name: 'done_fee') String? doneFee,
      @JsonKey(name: 'funding_fee') String? fundingFee,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'order_price') String? orderPrice,
      @JsonKey(name: 'roe') String? roe});
}

/// @nodoc
class __$PublicTradeCopyWithImpl<$Res> implements _$PublicTradeCopyWith<$Res> {
  __$PublicTradeCopyWithImpl(this._self, this._then);

  final _PublicTrade _self;
  final $Res Function(_PublicTrade) _then;

  /// Create a copy of PublicTrade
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
    Object? userName = freezed,
    Object? accountId = freezed,
    Object? leverage = freezed,
    Object? orderWay = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? viewType = freezed,
    Object? entryPrice = freezed,
    Object? makerCoin = freezed,
    Object? makerCoinName = freezed,
    Object? donePrice = freezed,
    Object? doneVol = freezed,
    Object? doneVolUsd = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? donePnl = freezed,
    Object? donePnlUsd = freezed,
    Object? doneFee = freezed,
    Object? fundingFee = freezed,
    Object? coinPrice = freezed,
    Object? createdAt = freezed,
    Object? orderPrice = freezed,
    Object? roe = freezed,
  }) {
    return _then(_PublicTrade(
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
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      viewType: freezed == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoin: freezed == makerCoin
          ? _self.makerCoin
          : makerCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinName: freezed == makerCoinName
          ? _self.makerCoinName
          : makerCoinName // ignore: cast_nullable_to_non_nullable
              as String?,
      donePrice: freezed == donePrice
          ? _self.donePrice
          : donePrice // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVolUsd: freezed == doneVolUsd
          ? _self.doneVolUsd
          : doneVolUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnlUsd: freezed == donePnlUsd
          ? _self.donePnlUsd
          : donePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      doneFee: freezed == doneFee
          ? _self.doneFee
          : doneFee // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFee: freezed == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      orderPrice: freezed == orderPrice
          ? _self.orderPrice
          : orderPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
