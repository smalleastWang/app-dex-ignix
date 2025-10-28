// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rebate_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RebateListItem {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'coin_price')
  String? get coinPrice;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'rebate_rate')
  String? get rebateRate;
  @JsonKey(name: 'trade_size')
  String? get tradeSize;
  @JsonKey(name: 'trade_pnl')
  String? get tradePnl;
  @JsonKey(name: 'trade_pnl_share')
  String? get tradePnlShare;
  @JsonKey(name: 'trade_fee_flat')
  String? get tradeFeeFlat;
  @JsonKey(name: 'trade_fee_usd')
  String? get tradeFeeUsd;
  @JsonKey(name: 'rebate')
  String? get rebate;
  @JsonKey(name: 'created_at')
  String? get createdAt;

  /// Create a copy of RebateListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RebateListItemCopyWith<RebateListItem> get copyWith =>
      _$RebateListItemCopyWithImpl<RebateListItem>(
          this as RebateListItem, _$identity);

  /// Serializes this RebateListItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RebateListItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.rebateRate, rebateRate) ||
                other.rebateRate == rebateRate) &&
            (identical(other.tradeSize, tradeSize) ||
                other.tradeSize == tradeSize) &&
            (identical(other.tradePnl, tradePnl) ||
                other.tradePnl == tradePnl) &&
            (identical(other.tradePnlShare, tradePnlShare) ||
                other.tradePnlShare == tradePnlShare) &&
            (identical(other.tradeFeeFlat, tradeFeeFlat) ||
                other.tradeFeeFlat == tradeFeeFlat) &&
            (identical(other.tradeFeeUsd, tradeFeeUsd) ||
                other.tradeFeeUsd == tradeFeeUsd) &&
            (identical(other.rebate, rebate) || other.rebate == rebate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountId,
      userName,
      coinCode,
      coinName,
      coinPrice,
      feeMode,
      rebateRate,
      tradeSize,
      tradePnl,
      tradePnlShare,
      tradeFeeFlat,
      tradeFeeUsd,
      rebate,
      createdAt);

  @override
  String toString() {
    return 'RebateListItem(id: $id, accountId: $accountId, userName: $userName, coinCode: $coinCode, coinName: $coinName, coinPrice: $coinPrice, feeMode: $feeMode, rebateRate: $rebateRate, tradeSize: $tradeSize, tradePnl: $tradePnl, tradePnlShare: $tradePnlShare, tradeFeeFlat: $tradeFeeFlat, tradeFeeUsd: $tradeFeeUsd, rebate: $rebate, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $RebateListItemCopyWith<$Res> {
  factory $RebateListItemCopyWith(
          RebateListItem value, $Res Function(RebateListItem) _then) =
      _$RebateListItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'rebate_rate') String? rebateRate,
      @JsonKey(name: 'trade_size') String? tradeSize,
      @JsonKey(name: 'trade_pnl') String? tradePnl,
      @JsonKey(name: 'trade_pnl_share') String? tradePnlShare,
      @JsonKey(name: 'trade_fee_flat') String? tradeFeeFlat,
      @JsonKey(name: 'trade_fee_usd') String? tradeFeeUsd,
      @JsonKey(name: 'rebate') String? rebate,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class _$RebateListItemCopyWithImpl<$Res>
    implements $RebateListItemCopyWith<$Res> {
  _$RebateListItemCopyWithImpl(this._self, this._then);

  final RebateListItem _self;
  final $Res Function(RebateListItem) _then;

  /// Create a copy of RebateListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinPrice = freezed,
    Object? feeMode = freezed,
    Object? rebateRate = freezed,
    Object? tradeSize = freezed,
    Object? tradePnl = freezed,
    Object? tradePnlShare = freezed,
    Object? tradeFeeFlat = freezed,
    Object? tradeFeeUsd = freezed,
    Object? rebate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateRate: freezed == rebateRate
          ? _self.rebateRate
          : rebateRate // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeSize: freezed == tradeSize
          ? _self.tradeSize
          : tradeSize // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePnl: freezed == tradePnl
          ? _self.tradePnl
          : tradePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePnlShare: freezed == tradePnlShare
          ? _self.tradePnlShare
          : tradePnlShare // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeFeeFlat: freezed == tradeFeeFlat
          ? _self.tradeFeeFlat
          : tradeFeeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeFeeUsd: freezed == tradeFeeUsd
          ? _self.tradeFeeUsd
          : tradeFeeUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      rebate: freezed == rebate
          ? _self.rebate
          : rebate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _RebateListItem implements RebateListItem {
  const _RebateListItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_price') this.coinPrice,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'rebate_rate') this.rebateRate,
      @JsonKey(name: 'trade_size') this.tradeSize,
      @JsonKey(name: 'trade_pnl') this.tradePnl,
      @JsonKey(name: 'trade_pnl_share') this.tradePnlShare,
      @JsonKey(name: 'trade_fee_flat') this.tradeFeeFlat,
      @JsonKey(name: 'trade_fee_usd') this.tradeFeeUsd,
      @JsonKey(name: 'rebate') this.rebate,
      @JsonKey(name: 'created_at') this.createdAt});
  factory _RebateListItem.fromJson(Map<String, dynamic> json) =>
      _$RebateListItemFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'coin_price')
  final String? coinPrice;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'rebate_rate')
  final String? rebateRate;
  @override
  @JsonKey(name: 'trade_size')
  final String? tradeSize;
  @override
  @JsonKey(name: 'trade_pnl')
  final String? tradePnl;
  @override
  @JsonKey(name: 'trade_pnl_share')
  final String? tradePnlShare;
  @override
  @JsonKey(name: 'trade_fee_flat')
  final String? tradeFeeFlat;
  @override
  @JsonKey(name: 'trade_fee_usd')
  final String? tradeFeeUsd;
  @override
  @JsonKey(name: 'rebate')
  final String? rebate;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;

  /// Create a copy of RebateListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RebateListItemCopyWith<_RebateListItem> get copyWith =>
      __$RebateListItemCopyWithImpl<_RebateListItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RebateListItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RebateListItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinPrice, coinPrice) ||
                other.coinPrice == coinPrice) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.rebateRate, rebateRate) ||
                other.rebateRate == rebateRate) &&
            (identical(other.tradeSize, tradeSize) ||
                other.tradeSize == tradeSize) &&
            (identical(other.tradePnl, tradePnl) ||
                other.tradePnl == tradePnl) &&
            (identical(other.tradePnlShare, tradePnlShare) ||
                other.tradePnlShare == tradePnlShare) &&
            (identical(other.tradeFeeFlat, tradeFeeFlat) ||
                other.tradeFeeFlat == tradeFeeFlat) &&
            (identical(other.tradeFeeUsd, tradeFeeUsd) ||
                other.tradeFeeUsd == tradeFeeUsd) &&
            (identical(other.rebate, rebate) || other.rebate == rebate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountId,
      userName,
      coinCode,
      coinName,
      coinPrice,
      feeMode,
      rebateRate,
      tradeSize,
      tradePnl,
      tradePnlShare,
      tradeFeeFlat,
      tradeFeeUsd,
      rebate,
      createdAt);

  @override
  String toString() {
    return 'RebateListItem(id: $id, accountId: $accountId, userName: $userName, coinCode: $coinCode, coinName: $coinName, coinPrice: $coinPrice, feeMode: $feeMode, rebateRate: $rebateRate, tradeSize: $tradeSize, tradePnl: $tradePnl, tradePnlShare: $tradePnlShare, tradeFeeFlat: $tradeFeeFlat, tradeFeeUsd: $tradeFeeUsd, rebate: $rebate, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$RebateListItemCopyWith<$Res>
    implements $RebateListItemCopyWith<$Res> {
  factory _$RebateListItemCopyWith(
          _RebateListItem value, $Res Function(_RebateListItem) _then) =
      __$RebateListItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_price') String? coinPrice,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'rebate_rate') String? rebateRate,
      @JsonKey(name: 'trade_size') String? tradeSize,
      @JsonKey(name: 'trade_pnl') String? tradePnl,
      @JsonKey(name: 'trade_pnl_share') String? tradePnlShare,
      @JsonKey(name: 'trade_fee_flat') String? tradeFeeFlat,
      @JsonKey(name: 'trade_fee_usd') String? tradeFeeUsd,
      @JsonKey(name: 'rebate') String? rebate,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class __$RebateListItemCopyWithImpl<$Res>
    implements _$RebateListItemCopyWith<$Res> {
  __$RebateListItemCopyWithImpl(this._self, this._then);

  final _RebateListItem _self;
  final $Res Function(_RebateListItem) _then;

  /// Create a copy of RebateListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinPrice = freezed,
    Object? feeMode = freezed,
    Object? rebateRate = freezed,
    Object? tradeSize = freezed,
    Object? tradePnl = freezed,
    Object? tradePnlShare = freezed,
    Object? tradeFeeFlat = freezed,
    Object? tradeFeeUsd = freezed,
    Object? rebate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_RebateListItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinPrice: freezed == coinPrice
          ? _self.coinPrice
          : coinPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateRate: freezed == rebateRate
          ? _self.rebateRate
          : rebateRate // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeSize: freezed == tradeSize
          ? _self.tradeSize
          : tradeSize // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePnl: freezed == tradePnl
          ? _self.tradePnl
          : tradePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePnlShare: freezed == tradePnlShare
          ? _self.tradePnlShare
          : tradePnlShare // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeFeeFlat: freezed == tradeFeeFlat
          ? _self.tradeFeeFlat
          : tradeFeeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      tradeFeeUsd: freezed == tradeFeeUsd
          ? _self.tradeFeeUsd
          : tradeFeeUsd // ignore: cast_nullable_to_non_nullable
              as String?,
      rebate: freezed == rebate
          ? _self.rebate
          : rebate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
