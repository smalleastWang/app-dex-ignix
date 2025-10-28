// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_history_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionHistoryItem {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'pool_id')
  int? get poolId;
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'order_way')
  int? get orderWay;
  @JsonKey(name: 'symbol')
  String? get symbol;
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;
  @JsonKey(name: 'share_rate')
  String? get shareRate;
  @JsonKey(name: 'pair_profit_size')
  String? get pairProfitSize;
  @JsonKey(name: 'size')
  String? get size;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'entry_price')
  String? get entryPrice;
  @JsonKey(name: 'done_pnl')
  String? get donePnl;
  @JsonKey(name: 'share_pnl')
  String? get sharePnl;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'action')
  int? get action;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'coin_logo')
  String? get coinLogo;
  @JsonKey(name: 'coin_price')
  String? get coinPrice;
  @JsonKey(name: 'amount')
  String? get amount;
  @JsonKey(name: 'available_balance')
  String? get availableBalance;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'order_mode')
  int? get orderMode;

  /// Create a copy of TransactionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionHistoryItemCopyWith<TransactionHistoryItem> get copyWith =>
      _$TransactionHistoryItemCopyWithImpl<TransactionHistoryItem>(
          this as TransactionHistoryItem, _$identity);

  /// Serializes this TransactionHistoryItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionHistoryItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.shareRate, shareRate) ||
                other.shareRate == shareRate) &&
            (identical(other.pairProfitSize, pairProfitSize) ||
                other.pairProfitSize == pairProfitSize) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.sharePnl, sharePnl) ||
                other.sharePnl == sharePnl) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        orderWay,
        symbol,
        pairLogo,
        shareRate,
        pairProfitSize,
        size,
        leverage,
        entryPrice,
        donePnl,
        sharePnl,
        feeMode,
        accountId,
        action,
        coinCode,
        coinName,
        coinLogo,
        coinPrice,
        amount,
        availableBalance,
        createdAt,
        orderMode
      ]);

  @override
  String toString() {
    return 'TransactionHistoryItem(id: $id, poolId: $poolId, pairId: $pairId, orderWay: $orderWay, symbol: $symbol, pairLogo: $pairLogo, shareRate: $shareRate, pairProfitSize: $pairProfitSize, size: $size, leverage: $leverage, entryPrice: $entryPrice, donePnl: $donePnl, sharePnl: $sharePnl, feeMode: $feeMode, accountId: $accountId, action: $action, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, coinPrice: $coinPrice, amount: $amount, availableBalance: $availableBalance, createdAt: $createdAt, orderMode: $orderMode)';
  }
}

/// @nodoc
abstract mixin class $TransactionHistoryItemCopyWith<$Res> {
  factory $TransactionHistoryItemCopyWith(TransactionHistoryItem value,
          $Res Function(TransactionHistoryItem) _then) =
      _$TransactionHistoryItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'share_rate') String? shareRate,
      @JsonKey(name: 'pair_profit_size') String? pairProfitSize,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'share_pnl') String? sharePnl,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'order_mode') int? orderMode});
}

/// @nodoc
class _$TransactionHistoryItemCopyWithImpl<$Res>
    implements $TransactionHistoryItemCopyWith<$Res> {
  _$TransactionHistoryItemCopyWithImpl(this._self, this._then);

  final TransactionHistoryItem _self;
  final $Res Function(TransactionHistoryItem) _then;

  /// Create a copy of TransactionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? orderWay = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? shareRate = freezed,
    Object? pairProfitSize = freezed,
    Object? size = freezed,
    Object? leverage = freezed,
    Object? entryPrice = freezed,
    Object? donePnl = freezed,
    Object? sharePnl = freezed,
    Object? feeMode = freezed,
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? coinPrice = freezed,
    Object? amount = freezed,
    Object? availableBalance = freezed,
    Object? createdAt = freezed,
    Object? orderMode = freezed,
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
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      shareRate: freezed == shareRate
          ? _self.shareRate
          : shareRate // ignore: cast_nullable_to_non_nullable
              as String?,
      pairProfitSize: freezed == pairProfitSize
          ? _self.pairProfitSize
          : pairProfitSize // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      sharePnl: freezed == sharePnl
          ? _self.sharePnl
          : sharePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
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
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      orderMode: freezed == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _TransactionHistoryItem implements TransactionHistoryItem {
  const _TransactionHistoryItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'order_way') this.orderWay,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'share_rate') this.shareRate,
      @JsonKey(name: 'pair_profit_size') this.pairProfitSize,
      @JsonKey(name: 'size') this.size,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'entry_price') this.entryPrice,
      @JsonKey(name: 'done_pnl') this.donePnl,
      @JsonKey(name: 'share_pnl') this.sharePnl,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'action') this.action,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'coin_price') this.coinPrice,
      @JsonKey(name: 'amount') this.amount,
      @JsonKey(name: 'available_balance') this.availableBalance,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'order_mode') this.orderMode});
  factory _TransactionHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$TransactionHistoryItemFromJson(json);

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
  @JsonKey(name: 'order_way')
  final int? orderWay;
  @override
  @JsonKey(name: 'symbol')
  final String? symbol;
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;
  @override
  @JsonKey(name: 'share_rate')
  final String? shareRate;
  @override
  @JsonKey(name: 'pair_profit_size')
  final String? pairProfitSize;
  @override
  @JsonKey(name: 'size')
  final String? size;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'entry_price')
  final String? entryPrice;
  @override
  @JsonKey(name: 'done_pnl')
  final String? donePnl;
  @override
  @JsonKey(name: 'share_pnl')
  final String? sharePnl;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'action')
  final int? action;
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
  @JsonKey(name: 'coin_price')
  final String? coinPrice;
  @override
  @JsonKey(name: 'amount')
  final String? amount;
  @override
  @JsonKey(name: 'available_balance')
  final String? availableBalance;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'order_mode')
  final int? orderMode;

  /// Create a copy of TransactionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionHistoryItemCopyWith<_TransactionHistoryItem> get copyWith =>
      __$TransactionHistoryItemCopyWithImpl<_TransactionHistoryItem>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TransactionHistoryItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionHistoryItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.shareRate, shareRate) ||
                other.shareRate == shareRate) &&
            (identical(other.pairProfitSize, pairProfitSize) ||
                other.pairProfitSize == pairProfitSize) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.sharePnl, sharePnl) ||
                other.sharePnl == sharePnl) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.orderMode, orderMode) ||
                other.orderMode == orderMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        orderWay,
        symbol,
        pairLogo,
        shareRate,
        pairProfitSize,
        size,
        leverage,
        entryPrice,
        donePnl,
        sharePnl,
        feeMode,
        accountId,
        action,
        coinCode,
        coinName,
        coinLogo,
        coinPrice,
        amount,
        availableBalance,
        createdAt,
        orderMode
      ]);

  @override
  String toString() {
    return 'TransactionHistoryItem(id: $id, poolId: $poolId, pairId: $pairId, orderWay: $orderWay, symbol: $symbol, pairLogo: $pairLogo, shareRate: $shareRate, pairProfitSize: $pairProfitSize, size: $size, leverage: $leverage, entryPrice: $entryPrice, donePnl: $donePnl, sharePnl: $sharePnl, feeMode: $feeMode, accountId: $accountId, action: $action, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, coinPrice: $coinPrice, amount: $amount, availableBalance: $availableBalance, createdAt: $createdAt, orderMode: $orderMode)';
  }
}

/// @nodoc
abstract mixin class _$TransactionHistoryItemCopyWith<$Res>
    implements $TransactionHistoryItemCopyWith<$Res> {
  factory _$TransactionHistoryItemCopyWith(_TransactionHistoryItem value,
          $Res Function(_TransactionHistoryItem) _then) =
      __$TransactionHistoryItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'share_rate') String? shareRate,
      @JsonKey(name: 'pair_profit_size') String? pairProfitSize,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'share_pnl') String? sharePnl,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'order_mode') int? orderMode});
}

/// @nodoc
class __$TransactionHistoryItemCopyWithImpl<$Res>
    implements _$TransactionHistoryItemCopyWith<$Res> {
  __$TransactionHistoryItemCopyWithImpl(this._self, this._then);

  final _TransactionHistoryItem _self;
  final $Res Function(_TransactionHistoryItem) _then;

  /// Create a copy of TransactionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? orderWay = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? shareRate = freezed,
    Object? pairProfitSize = freezed,
    Object? size = freezed,
    Object? leverage = freezed,
    Object? entryPrice = freezed,
    Object? donePnl = freezed,
    Object? sharePnl = freezed,
    Object? feeMode = freezed,
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? coinPrice = freezed,
    Object? amount = freezed,
    Object? availableBalance = freezed,
    Object? createdAt = freezed,
    Object? orderMode = freezed,
  }) {
    return _then(_TransactionHistoryItem(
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
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      shareRate: freezed == shareRate
          ? _self.shareRate
          : shareRate // ignore: cast_nullable_to_non_nullable
              as String?,
      pairProfitSize: freezed == pairProfitSize
          ? _self.pairProfitSize
          : pairProfitSize // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      sharePnl: freezed == sharePnl
          ? _self.sharePnl
          : sharePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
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
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      orderMode: freezed == orderMode
          ? _self.orderMode
          : orderMode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
