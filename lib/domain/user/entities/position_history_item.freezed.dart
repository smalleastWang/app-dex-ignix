// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'position_history_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PositionHistoryItem {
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
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'side')
  int? get side;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'margin_type')
  int? get marginType;
  @JsonKey(name: 'pos_mode')
  int? get posMode;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'im')
  String? get im;
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'realize_pnl')
  String? get realizePnl;
  @JsonKey(name: 'realize_pnl_usd')
  String? get realizePnlUsd;
  @JsonKey(name: 'roe')
  String? get roe;
  @JsonKey(name: 'entry_price')
  String? get entryPrice;
  @JsonKey(name: 'open_max_size')
  String? get openMaxSize;
  @JsonKey(name: 'exit_price')
  String? get exitPrice;
  @JsonKey(name: 'closed_size')
  String? get closedSize;
  @JsonKey(name: 'closed_at')
  String? get closedAt;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'maker_coin')
  String? get makerCoin;
  @JsonKey(name: 'maker_coin_name')
  String? get makerCoinName;
  @JsonKey(name: 'maker_coin_logo')
  String? get makerCoinLogo;
  @JsonKey(name: 'maker_coin_pnl')
  String? get makerCoinPnl;

  /// Create a copy of PositionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionHistoryItemCopyWith<PositionHistoryItem> get copyWith =>
      _$PositionHistoryItemCopyWithImpl<PositionHistoryItem>(
          this as PositionHistoryItem, _$identity);

  /// Serializes this PositionHistoryItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionHistoryItem &&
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
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.side, side) || other.side == side) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.posMode, posMode) || other.posMode == posMode) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.realizePnl, realizePnl) ||
                other.realizePnl == realizePnl) &&
            (identical(other.realizePnlUsd, realizePnlUsd) ||
                other.realizePnlUsd == realizePnlUsd) &&
            (identical(other.roe, roe) || other.roe == roe) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.openMaxSize, openMaxSize) ||
                other.openMaxSize == openMaxSize) &&
            (identical(other.exitPrice, exitPrice) ||
                other.exitPrice == exitPrice) &&
            (identical(other.closedSize, closedSize) ||
                other.closedSize == closedSize) &&
            (identical(other.closedAt, closedAt) ||
                other.closedAt == closedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.makerCoin, makerCoin) ||
                other.makerCoin == makerCoin) &&
            (identical(other.makerCoinName, makerCoinName) ||
                other.makerCoinName == makerCoinName) &&
            (identical(other.makerCoinLogo, makerCoinLogo) ||
                other.makerCoinLogo == makerCoinLogo) &&
            (identical(other.makerCoinPnl, makerCoinPnl) ||
                other.makerCoinPnl == makerCoinPnl));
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
        accountId,
        side,
        feeMode,
        marginType,
        posMode,
        leverage,
        im,
        status,
        realizePnl,
        realizePnlUsd,
        roe,
        entryPrice,
        openMaxSize,
        exitPrice,
        closedSize,
        closedAt,
        createdAt,
        makerCoin,
        makerCoinName,
        makerCoinLogo,
        makerCoinPnl
      ]);

  @override
  String toString() {
    return 'PositionHistoryItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, accountId: $accountId, side: $side, feeMode: $feeMode, marginType: $marginType, posMode: $posMode, leverage: $leverage, im: $im, status: $status, realizePnl: $realizePnl, realizePnlUsd: $realizePnlUsd, roe: $roe, entryPrice: $entryPrice, openMaxSize: $openMaxSize, exitPrice: $exitPrice, closedSize: $closedSize, closedAt: $closedAt, createdAt: $createdAt, makerCoin: $makerCoin, makerCoinName: $makerCoinName, makerCoinLogo: $makerCoinLogo, makerCoinPnl: $makerCoinPnl)';
  }
}

/// @nodoc
abstract mixin class $PositionHistoryItemCopyWith<$Res> {
  factory $PositionHistoryItemCopyWith(
          PositionHistoryItem value, $Res Function(PositionHistoryItem) _then) =
      _$PositionHistoryItemCopyWithImpl;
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
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'side') int? side,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'pos_mode') int? posMode,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'im') String? im,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'realize_pnl') String? realizePnl,
      @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
      @JsonKey(name: 'roe') String? roe,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'open_max_size') String? openMaxSize,
      @JsonKey(name: 'exit_price') String? exitPrice,
      @JsonKey(name: 'closed_size') String? closedSize,
      @JsonKey(name: 'closed_at') String? closedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'maker_coin') String? makerCoin,
      @JsonKey(name: 'maker_coin_name') String? makerCoinName,
      @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
      @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl});
}

/// @nodoc
class _$PositionHistoryItemCopyWithImpl<$Res>
    implements $PositionHistoryItemCopyWith<$Res> {
  _$PositionHistoryItemCopyWithImpl(this._self, this._then);

  final PositionHistoryItem _self;
  final $Res Function(PositionHistoryItem) _then;

  /// Create a copy of PositionHistoryItem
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
    Object? accountId = freezed,
    Object? side = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? posMode = freezed,
    Object? leverage = freezed,
    Object? im = freezed,
    Object? status = freezed,
    Object? realizePnl = freezed,
    Object? realizePnlUsd = freezed,
    Object? roe = freezed,
    Object? entryPrice = freezed,
    Object? openMaxSize = freezed,
    Object? exitPrice = freezed,
    Object? closedSize = freezed,
    Object? closedAt = freezed,
    Object? createdAt = freezed,
    Object? makerCoin = freezed,
    Object? makerCoinName = freezed,
    Object? makerCoinLogo = freezed,
    Object? makerCoinPnl = freezed,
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
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      side: freezed == side
          ? _self.side
          : side // ignore: cast_nullable_to_non_nullable
              as int?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      posMode: freezed == posMode
          ? _self.posMode
          : posMode // ignore: cast_nullable_to_non_nullable
              as int?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      im: freezed == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      realizePnl: freezed == realizePnl
          ? _self.realizePnl
          : realizePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      realizePnlUsd: freezed == realizePnlUsd
          ? _self.realizePnlUsd
          : realizePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      openMaxSize: freezed == openMaxSize
          ? _self.openMaxSize
          : openMaxSize // ignore: cast_nullable_to_non_nullable
              as String?,
      exitPrice: freezed == exitPrice
          ? _self.exitPrice
          : exitPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      closedSize: freezed == closedSize
          ? _self.closedSize
          : closedSize // ignore: cast_nullable_to_non_nullable
              as String?,
      closedAt: freezed == closedAt
          ? _self.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoin: freezed == makerCoin
          ? _self.makerCoin
          : makerCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinName: freezed == makerCoinName
          ? _self.makerCoinName
          : makerCoinName // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinLogo: freezed == makerCoinLogo
          ? _self.makerCoinLogo
          : makerCoinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinPnl: freezed == makerCoinPnl
          ? _self.makerCoinPnl
          : makerCoinPnl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PositionHistoryItem].
extension PositionHistoryItemPatterns on PositionHistoryItem {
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
    TResult Function(_PositionHistoryItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem() when $default != null:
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
    TResult Function(_PositionHistoryItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem():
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
    TResult? Function(_PositionHistoryItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem() when $default != null:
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'pos_mode') int? posMode,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
            @JsonKey(name: 'roe') String? roe,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'open_max_size') String? openMaxSize,
            @JsonKey(name: 'exit_price') String? exitPrice,
            @JsonKey(name: 'closed_size') String? closedSize,
            @JsonKey(name: 'closed_at') String? closedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
            @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.accountId,
            _that.side,
            _that.feeMode,
            _that.marginType,
            _that.posMode,
            _that.leverage,
            _that.im,
            _that.status,
            _that.realizePnl,
            _that.realizePnlUsd,
            _that.roe,
            _that.entryPrice,
            _that.openMaxSize,
            _that.exitPrice,
            _that.closedSize,
            _that.closedAt,
            _that.createdAt,
            _that.makerCoin,
            _that.makerCoinName,
            _that.makerCoinLogo,
            _that.makerCoinPnl);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'pos_mode') int? posMode,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
            @JsonKey(name: 'roe') String? roe,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'open_max_size') String? openMaxSize,
            @JsonKey(name: 'exit_price') String? exitPrice,
            @JsonKey(name: 'closed_size') String? closedSize,
            @JsonKey(name: 'closed_at') String? closedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
            @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem():
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.accountId,
            _that.side,
            _that.feeMode,
            _that.marginType,
            _that.posMode,
            _that.leverage,
            _that.im,
            _that.status,
            _that.realizePnl,
            _that.realizePnlUsd,
            _that.roe,
            _that.entryPrice,
            _that.openMaxSize,
            _that.exitPrice,
            _that.closedSize,
            _that.closedAt,
            _that.createdAt,
            _that.makerCoin,
            _that.makerCoinName,
            _that.makerCoinLogo,
            _that.makerCoinPnl);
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
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'pos_mode') int? posMode,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
            @JsonKey(name: 'roe') String? roe,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'open_max_size') String? openMaxSize,
            @JsonKey(name: 'exit_price') String? exitPrice,
            @JsonKey(name: 'closed_size') String? closedSize,
            @JsonKey(name: 'closed_at') String? closedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'maker_coin') String? makerCoin,
            @JsonKey(name: 'maker_coin_name') String? makerCoinName,
            @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
            @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionHistoryItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.accountId,
            _that.side,
            _that.feeMode,
            _that.marginType,
            _that.posMode,
            _that.leverage,
            _that.im,
            _that.status,
            _that.realizePnl,
            _that.realizePnlUsd,
            _that.roe,
            _that.entryPrice,
            _that.openMaxSize,
            _that.exitPrice,
            _that.closedSize,
            _that.closedAt,
            _that.createdAt,
            _that.makerCoin,
            _that.makerCoinName,
            _that.makerCoinLogo,
            _that.makerCoinPnl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PositionHistoryItem implements PositionHistoryItem {
  const _PositionHistoryItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'side') this.side,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'margin_type') this.marginType,
      @JsonKey(name: 'pos_mode') this.posMode,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'im') this.im,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'realize_pnl') this.realizePnl,
      @JsonKey(name: 'realize_pnl_usd') this.realizePnlUsd,
      @JsonKey(name: 'roe') this.roe,
      @JsonKey(name: 'entry_price') this.entryPrice,
      @JsonKey(name: 'open_max_size') this.openMaxSize,
      @JsonKey(name: 'exit_price') this.exitPrice,
      @JsonKey(name: 'closed_size') this.closedSize,
      @JsonKey(name: 'closed_at') this.closedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'maker_coin') this.makerCoin,
      @JsonKey(name: 'maker_coin_name') this.makerCoinName,
      @JsonKey(name: 'maker_coin_logo') this.makerCoinLogo,
      @JsonKey(name: 'maker_coin_pnl') this.makerCoinPnl});
  factory _PositionHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$PositionHistoryItemFromJson(json);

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
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'side')
  final int? side;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'margin_type')
  final int? marginType;
  @override
  @JsonKey(name: 'pos_mode')
  final int? posMode;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'im')
  final String? im;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'realize_pnl')
  final String? realizePnl;
  @override
  @JsonKey(name: 'realize_pnl_usd')
  final String? realizePnlUsd;
  @override
  @JsonKey(name: 'roe')
  final String? roe;
  @override
  @JsonKey(name: 'entry_price')
  final String? entryPrice;
  @override
  @JsonKey(name: 'open_max_size')
  final String? openMaxSize;
  @override
  @JsonKey(name: 'exit_price')
  final String? exitPrice;
  @override
  @JsonKey(name: 'closed_size')
  final String? closedSize;
  @override
  @JsonKey(name: 'closed_at')
  final String? closedAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'maker_coin')
  final String? makerCoin;
  @override
  @JsonKey(name: 'maker_coin_name')
  final String? makerCoinName;
  @override
  @JsonKey(name: 'maker_coin_logo')
  final String? makerCoinLogo;
  @override
  @JsonKey(name: 'maker_coin_pnl')
  final String? makerCoinPnl;

  /// Create a copy of PositionHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PositionHistoryItemCopyWith<_PositionHistoryItem> get copyWith =>
      __$PositionHistoryItemCopyWithImpl<_PositionHistoryItem>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PositionHistoryItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PositionHistoryItem &&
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
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.side, side) || other.side == side) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.posMode, posMode) || other.posMode == posMode) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.realizePnl, realizePnl) ||
                other.realizePnl == realizePnl) &&
            (identical(other.realizePnlUsd, realizePnlUsd) ||
                other.realizePnlUsd == realizePnlUsd) &&
            (identical(other.roe, roe) || other.roe == roe) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.openMaxSize, openMaxSize) ||
                other.openMaxSize == openMaxSize) &&
            (identical(other.exitPrice, exitPrice) ||
                other.exitPrice == exitPrice) &&
            (identical(other.closedSize, closedSize) ||
                other.closedSize == closedSize) &&
            (identical(other.closedAt, closedAt) ||
                other.closedAt == closedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.makerCoin, makerCoin) ||
                other.makerCoin == makerCoin) &&
            (identical(other.makerCoinName, makerCoinName) ||
                other.makerCoinName == makerCoinName) &&
            (identical(other.makerCoinLogo, makerCoinLogo) ||
                other.makerCoinLogo == makerCoinLogo) &&
            (identical(other.makerCoinPnl, makerCoinPnl) ||
                other.makerCoinPnl == makerCoinPnl));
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
        accountId,
        side,
        feeMode,
        marginType,
        posMode,
        leverage,
        im,
        status,
        realizePnl,
        realizePnlUsd,
        roe,
        entryPrice,
        openMaxSize,
        exitPrice,
        closedSize,
        closedAt,
        createdAt,
        makerCoin,
        makerCoinName,
        makerCoinLogo,
        makerCoinPnl
      ]);

  @override
  String toString() {
    return 'PositionHistoryItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, accountId: $accountId, side: $side, feeMode: $feeMode, marginType: $marginType, posMode: $posMode, leverage: $leverage, im: $im, status: $status, realizePnl: $realizePnl, realizePnlUsd: $realizePnlUsd, roe: $roe, entryPrice: $entryPrice, openMaxSize: $openMaxSize, exitPrice: $exitPrice, closedSize: $closedSize, closedAt: $closedAt, createdAt: $createdAt, makerCoin: $makerCoin, makerCoinName: $makerCoinName, makerCoinLogo: $makerCoinLogo, makerCoinPnl: $makerCoinPnl)';
  }
}

/// @nodoc
abstract mixin class _$PositionHistoryItemCopyWith<$Res>
    implements $PositionHistoryItemCopyWith<$Res> {
  factory _$PositionHistoryItemCopyWith(_PositionHistoryItem value,
          $Res Function(_PositionHistoryItem) _then) =
      __$PositionHistoryItemCopyWithImpl;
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
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'side') int? side,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'pos_mode') int? posMode,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'im') String? im,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'realize_pnl') String? realizePnl,
      @JsonKey(name: 'realize_pnl_usd') String? realizePnlUsd,
      @JsonKey(name: 'roe') String? roe,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'open_max_size') String? openMaxSize,
      @JsonKey(name: 'exit_price') String? exitPrice,
      @JsonKey(name: 'closed_size') String? closedSize,
      @JsonKey(name: 'closed_at') String? closedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'maker_coin') String? makerCoin,
      @JsonKey(name: 'maker_coin_name') String? makerCoinName,
      @JsonKey(name: 'maker_coin_logo') String? makerCoinLogo,
      @JsonKey(name: 'maker_coin_pnl') String? makerCoinPnl});
}

/// @nodoc
class __$PositionHistoryItemCopyWithImpl<$Res>
    implements _$PositionHistoryItemCopyWith<$Res> {
  __$PositionHistoryItemCopyWithImpl(this._self, this._then);

  final _PositionHistoryItem _self;
  final $Res Function(_PositionHistoryItem) _then;

  /// Create a copy of PositionHistoryItem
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
    Object? accountId = freezed,
    Object? side = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? posMode = freezed,
    Object? leverage = freezed,
    Object? im = freezed,
    Object? status = freezed,
    Object? realizePnl = freezed,
    Object? realizePnlUsd = freezed,
    Object? roe = freezed,
    Object? entryPrice = freezed,
    Object? openMaxSize = freezed,
    Object? exitPrice = freezed,
    Object? closedSize = freezed,
    Object? closedAt = freezed,
    Object? createdAt = freezed,
    Object? makerCoin = freezed,
    Object? makerCoinName = freezed,
    Object? makerCoinLogo = freezed,
    Object? makerCoinPnl = freezed,
  }) {
    return _then(_PositionHistoryItem(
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
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      side: freezed == side
          ? _self.side
          : side // ignore: cast_nullable_to_non_nullable
              as int?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      posMode: freezed == posMode
          ? _self.posMode
          : posMode // ignore: cast_nullable_to_non_nullable
              as int?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      im: freezed == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      realizePnl: freezed == realizePnl
          ? _self.realizePnl
          : realizePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      realizePnlUsd: freezed == realizePnlUsd
          ? _self.realizePnlUsd
          : realizePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      openMaxSize: freezed == openMaxSize
          ? _self.openMaxSize
          : openMaxSize // ignore: cast_nullable_to_non_nullable
              as String?,
      exitPrice: freezed == exitPrice
          ? _self.exitPrice
          : exitPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      closedSize: freezed == closedSize
          ? _self.closedSize
          : closedSize // ignore: cast_nullable_to_non_nullable
              as String?,
      closedAt: freezed == closedAt
          ? _self.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoin: freezed == makerCoin
          ? _self.makerCoin
          : makerCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinName: freezed == makerCoinName
          ? _self.makerCoinName
          : makerCoinName // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinLogo: freezed == makerCoinLogo
          ? _self.makerCoinLogo
          : makerCoinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      makerCoinPnl: freezed == makerCoinPnl
          ? _self.makerCoinPnl
          : makerCoinPnl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
