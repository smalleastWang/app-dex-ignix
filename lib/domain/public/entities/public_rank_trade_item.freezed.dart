// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_rank_trade_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicRankTradeItem {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'order_way')
  int? get orderWay; // 2、涨 4 跌
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;
  @JsonKey(name: 'symbol')
  String? get symbol;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'done_amount')
  String? get doneAmount;
  @JsonKey(name: 'done_size')
  String? get doneSize;
  @JsonKey(name: 'coin_logo')
  String? get coinLogo;
  @JsonKey(name: 'done_vol')
  String? get doneVol;
  @JsonKey(name: 'done_vol_usd')
  String? get doneVolUsd;
  @JsonKey(name: 'entry_price')
  String? get entryPrice;
  @JsonKey(name: 'done_price')
  String? get donePrice;
  @JsonKey(name: 'done_pnl')
  String? get donePnl;
  @JsonKey(name: 'done_pnl_usd')
  String? get donePnlUsd;
  @JsonKey(name: 'roe')
  String? get roe;

  /// Create a copy of PublicRankTradeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicRankTradeItemCopyWith<PublicRankTradeItem> get copyWith =>
      _$PublicRankTradeItemCopyWithImpl<PublicRankTradeItem>(
          this as PublicRankTradeItem, _$identity);

  /// Serializes this PublicRankTradeItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicRankTradeItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.doneVolUsd, doneVolUsd) ||
                other.doneVolUsd == doneVolUsd) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.donePrice, donePrice) ||
                other.donePrice == donePrice) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.donePnlUsd, donePnlUsd) ||
                other.donePnlUsd == donePnlUsd) &&
            (identical(other.roe, roe) || other.roe == roe));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      pairId,
      userName,
      orderWay,
      pairLogo,
      symbol,
      coinName,
      leverage,
      doneAmount,
      doneSize,
      coinLogo,
      doneVol,
      doneVolUsd,
      entryPrice,
      donePrice,
      donePnl,
      donePnlUsd,
      roe);

  @override
  String toString() {
    return 'PublicRankTradeItem(id: $id, pairId: $pairId, userName: $userName, orderWay: $orderWay, pairLogo: $pairLogo, symbol: $symbol, coinName: $coinName, leverage: $leverage, doneAmount: $doneAmount, doneSize: $doneSize, coinLogo: $coinLogo, doneVol: $doneVol, doneVolUsd: $doneVolUsd, entryPrice: $entryPrice, donePrice: $donePrice, donePnl: $donePnl, donePnlUsd: $donePnlUsd, roe: $roe)';
  }
}

/// @nodoc
abstract mixin class $PublicRankTradeItemCopyWith<$Res> {
  factory $PublicRankTradeItemCopyWith(
          PublicRankTradeItem value, $Res Function(PublicRankTradeItem) _then) =
      _$PublicRankTradeItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'done_price') String? donePrice,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
      @JsonKey(name: 'roe') String? roe});
}

/// @nodoc
class _$PublicRankTradeItemCopyWithImpl<$Res>
    implements $PublicRankTradeItemCopyWith<$Res> {
  _$PublicRankTradeItemCopyWithImpl(this._self, this._then);

  final PublicRankTradeItem _self;
  final $Res Function(PublicRankTradeItem) _then;

  /// Create a copy of PublicRankTradeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? pairId = freezed,
    Object? userName = freezed,
    Object? orderWay = freezed,
    Object? pairLogo = freezed,
    Object? symbol = freezed,
    Object? coinName = freezed,
    Object? leverage = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? coinLogo = freezed,
    Object? doneVol = freezed,
    Object? doneVolUsd = freezed,
    Object? entryPrice = freezed,
    Object? donePrice = freezed,
    Object? donePnl = freezed,
    Object? donePnlUsd = freezed,
    Object? roe = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVolUsd: freezed == doneVolUsd
          ? _self.doneVolUsd
          : doneVolUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePrice: freezed == donePrice
          ? _self.donePrice
          : donePrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnlUsd: freezed == donePnlUsd
          ? _self.donePnlUsd
          : donePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicRankTradeItem].
extension PublicRankTradeItemPatterns on PublicRankTradeItem {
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
    TResult Function(_PublicRankTradeItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem() when $default != null:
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
    TResult Function(_PublicRankTradeItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem():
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
    TResult? Function(_PublicRankTradeItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem() when $default != null:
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'roe') String? roe)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem() when $default != null:
        return $default(
            _that.id,
            _that.pairId,
            _that.userName,
            _that.orderWay,
            _that.pairLogo,
            _that.symbol,
            _that.coinName,
            _that.leverage,
            _that.doneAmount,
            _that.doneSize,
            _that.coinLogo,
            _that.doneVol,
            _that.doneVolUsd,
            _that.entryPrice,
            _that.donePrice,
            _that.donePnl,
            _that.donePnlUsd,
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'roe') String? roe)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem():
        return $default(
            _that.id,
            _that.pairId,
            _that.userName,
            _that.orderWay,
            _that.pairLogo,
            _that.symbol,
            _that.coinName,
            _that.leverage,
            _that.doneAmount,
            _that.doneSize,
            _that.coinLogo,
            _that.doneVol,
            _that.doneVolUsd,
            _that.entryPrice,
            _that.donePrice,
            _that.donePnl,
            _that.donePnlUsd,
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'order_way') int? orderWay,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'done_amount') String? doneAmount,
            @JsonKey(name: 'done_size') String? doneSize,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'done_vol') String? doneVol,
            @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
            @JsonKey(name: 'entry_price') String? entryPrice,
            @JsonKey(name: 'done_price') String? donePrice,
            @JsonKey(name: 'done_pnl') String? donePnl,
            @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
            @JsonKey(name: 'roe') String? roe)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicRankTradeItem() when $default != null:
        return $default(
            _that.id,
            _that.pairId,
            _that.userName,
            _that.orderWay,
            _that.pairLogo,
            _that.symbol,
            _that.coinName,
            _that.leverage,
            _that.doneAmount,
            _that.doneSize,
            _that.coinLogo,
            _that.doneVol,
            _that.doneVolUsd,
            _that.entryPrice,
            _that.donePrice,
            _that.donePnl,
            _that.donePnlUsd,
            _that.roe);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PublicRankTradeItem implements PublicRankTradeItem {
  const _PublicRankTradeItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'order_way') this.orderWay,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'done_amount') this.doneAmount,
      @JsonKey(name: 'done_size') this.doneSize,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'done_vol') this.doneVol,
      @JsonKey(name: 'done_vol_usd') this.doneVolUsd,
      @JsonKey(name: 'entry_price') this.entryPrice,
      @JsonKey(name: 'done_price') this.donePrice,
      @JsonKey(name: 'done_pnl') this.donePnl,
      @JsonKey(name: 'done_pnl_usd') this.donePnlUsd,
      @JsonKey(name: 'roe') this.roe});
  factory _PublicRankTradeItem.fromJson(Map<String, dynamic> json) =>
      _$PublicRankTradeItemFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'order_way')
  final int? orderWay;
// 2、涨 4 跌
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;
  @override
  @JsonKey(name: 'symbol')
  final String? symbol;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'done_amount')
  final String? doneAmount;
  @override
  @JsonKey(name: 'done_size')
  final String? doneSize;
  @override
  @JsonKey(name: 'coin_logo')
  final String? coinLogo;
  @override
  @JsonKey(name: 'done_vol')
  final String? doneVol;
  @override
  @JsonKey(name: 'done_vol_usd')
  final String? doneVolUsd;
  @override
  @JsonKey(name: 'entry_price')
  final String? entryPrice;
  @override
  @JsonKey(name: 'done_price')
  final String? donePrice;
  @override
  @JsonKey(name: 'done_pnl')
  final String? donePnl;
  @override
  @JsonKey(name: 'done_pnl_usd')
  final String? donePnlUsd;
  @override
  @JsonKey(name: 'roe')
  final String? roe;

  /// Create a copy of PublicRankTradeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicRankTradeItemCopyWith<_PublicRankTradeItem> get copyWith =>
      __$PublicRankTradeItemCopyWithImpl<_PublicRankTradeItem>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicRankTradeItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicRankTradeItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.doneAmount, doneAmount) ||
                other.doneAmount == doneAmount) &&
            (identical(other.doneSize, doneSize) ||
                other.doneSize == doneSize) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.doneVol, doneVol) || other.doneVol == doneVol) &&
            (identical(other.doneVolUsd, doneVolUsd) ||
                other.doneVolUsd == doneVolUsd) &&
            (identical(other.entryPrice, entryPrice) ||
                other.entryPrice == entryPrice) &&
            (identical(other.donePrice, donePrice) ||
                other.donePrice == donePrice) &&
            (identical(other.donePnl, donePnl) || other.donePnl == donePnl) &&
            (identical(other.donePnlUsd, donePnlUsd) ||
                other.donePnlUsd == donePnlUsd) &&
            (identical(other.roe, roe) || other.roe == roe));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      pairId,
      userName,
      orderWay,
      pairLogo,
      symbol,
      coinName,
      leverage,
      doneAmount,
      doneSize,
      coinLogo,
      doneVol,
      doneVolUsd,
      entryPrice,
      donePrice,
      donePnl,
      donePnlUsd,
      roe);

  @override
  String toString() {
    return 'PublicRankTradeItem(id: $id, pairId: $pairId, userName: $userName, orderWay: $orderWay, pairLogo: $pairLogo, symbol: $symbol, coinName: $coinName, leverage: $leverage, doneAmount: $doneAmount, doneSize: $doneSize, coinLogo: $coinLogo, doneVol: $doneVol, doneVolUsd: $doneVolUsd, entryPrice: $entryPrice, donePrice: $donePrice, donePnl: $donePnl, donePnlUsd: $donePnlUsd, roe: $roe)';
  }
}

/// @nodoc
abstract mixin class _$PublicRankTradeItemCopyWith<$Res>
    implements $PublicRankTradeItemCopyWith<$Res> {
  factory _$PublicRankTradeItemCopyWith(_PublicRankTradeItem value,
          $Res Function(_PublicRankTradeItem) _then) =
      __$PublicRankTradeItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'order_way') int? orderWay,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'done_amount') String? doneAmount,
      @JsonKey(name: 'done_size') String? doneSize,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'done_vol') String? doneVol,
      @JsonKey(name: 'done_vol_usd') String? doneVolUsd,
      @JsonKey(name: 'entry_price') String? entryPrice,
      @JsonKey(name: 'done_price') String? donePrice,
      @JsonKey(name: 'done_pnl') String? donePnl,
      @JsonKey(name: 'done_pnl_usd') String? donePnlUsd,
      @JsonKey(name: 'roe') String? roe});
}

/// @nodoc
class __$PublicRankTradeItemCopyWithImpl<$Res>
    implements _$PublicRankTradeItemCopyWith<$Res> {
  __$PublicRankTradeItemCopyWithImpl(this._self, this._then);

  final _PublicRankTradeItem _self;
  final $Res Function(_PublicRankTradeItem) _then;

  /// Create a copy of PublicRankTradeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? pairId = freezed,
    Object? userName = freezed,
    Object? orderWay = freezed,
    Object? pairLogo = freezed,
    Object? symbol = freezed,
    Object? coinName = freezed,
    Object? leverage = freezed,
    Object? doneAmount = freezed,
    Object? doneSize = freezed,
    Object? coinLogo = freezed,
    Object? doneVol = freezed,
    Object? doneVolUsd = freezed,
    Object? entryPrice = freezed,
    Object? donePrice = freezed,
    Object? donePnl = freezed,
    Object? donePnlUsd = freezed,
    Object? roe = freezed,
  }) {
    return _then(_PublicRankTradeItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      orderWay: freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as int?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      doneAmount: freezed == doneAmount
          ? _self.doneAmount
          : doneAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      doneSize: freezed == doneSize
          ? _self.doneSize
          : doneSize // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVol: freezed == doneVol
          ? _self.doneVol
          : doneVol // ignore: cast_nullable_to_non_nullable
              as String?,
      doneVolUsd: freezed == doneVolUsd
          ? _self.doneVolUsd
          : doneVolUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      entryPrice: freezed == entryPrice
          ? _self.entryPrice
          : entryPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePrice: freezed == donePrice
          ? _self.donePrice
          : donePrice // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnl: freezed == donePnl
          ? _self.donePnl
          : donePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      donePnlUsd: freezed == donePnlUsd
          ? _self.donePnlUsd
          : donePnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      roe: freezed == roe
          ? _self.roe
          : roe // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
