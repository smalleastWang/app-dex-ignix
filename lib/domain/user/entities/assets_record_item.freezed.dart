// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assets_record_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetsRecordItem {
  @JsonKey(name: 'account_id')
  int? get accountId;
  @JsonKey(name: 'action')
  int? get action;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'amount')
  String? get amount;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'chain_id')
  int? get chainId;
  @JsonKey(name: 'from_address')
  String? get fromAddress;
  @JsonKey(name: 'to_address')
  String? get toAddress;
  @JsonKey(name: 'fee')
  String? get fee;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'logo')
  String? get logo;

  /// Create a copy of AssetsRecordItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetsRecordItemCopyWith<AssetsRecordItem> get copyWith =>
      _$AssetsRecordItemCopyWithImpl<AssetsRecordItem>(
          this as AssetsRecordItem, _$identity);

  /// Serializes this AssetsRecordItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetsRecordItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.fromAddress, fromAddress) ||
                other.fromAddress == fromAddress) &&
            (identical(other.toAddress, toAddress) ||
                other.toAddress == toAddress) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      accountId,
      action,
      coinCode,
      amount,
      createdAt,
      updatedAt,
      status,
      id,
      chainId,
      fromAddress,
      toAddress,
      fee,
      coinName,
      logo);

  @override
  String toString() {
    return 'AssetsRecordItem(accountId: $accountId, action: $action, coinCode: $coinCode, amount: $amount, createdAt: $createdAt, updatedAt: $updatedAt, status: $status, id: $id, chainId: $chainId, fromAddress: $fromAddress, toAddress: $toAddress, fee: $fee, coinName: $coinName, logo: $logo)';
  }
}

/// @nodoc
abstract mixin class $AssetsRecordItemCopyWith<$Res> {
  factory $AssetsRecordItemCopyWith(
          AssetsRecordItem value, $Res Function(AssetsRecordItem) _then) =
      _$AssetsRecordItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'id') String? id,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'from_address') String? fromAddress,
      @JsonKey(name: 'to_address') String? toAddress,
      @JsonKey(name: 'fee') String? fee,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'logo') String? logo});
}

/// @nodoc
class _$AssetsRecordItemCopyWithImpl<$Res>
    implements $AssetsRecordItemCopyWith<$Res> {
  _$AssetsRecordItemCopyWithImpl(this._self, this._then);

  final AssetsRecordItem _self;
  final $Res Function(AssetsRecordItem) _then;

  /// Create a copy of AssetsRecordItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? amount = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
    Object? id = freezed,
    Object? chainId = freezed,
    Object? fromAddress = freezed,
    Object? toAddress = freezed,
    Object? fee = freezed,
    Object? coinName = freezed,
    Object? logo = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      fromAddress: freezed == fromAddress
          ? _self.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      toAddress: freezed == toAddress
          ? _self.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _AssetsRecordItem implements AssetsRecordItem {
  const _AssetsRecordItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'action') this.action,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'amount') this.amount,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'id') this.id,
      @JsonKey(name: 'chain_id') this.chainId,
      @JsonKey(name: 'from_address') this.fromAddress,
      @JsonKey(name: 'to_address') this.toAddress,
      @JsonKey(name: 'fee') this.fee,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'logo') this.logo});
  factory _AssetsRecordItem.fromJson(Map<String, dynamic> json) =>
      _$AssetsRecordItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final int? accountId;
  @override
  @JsonKey(name: 'action')
  final int? action;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'amount')
  final String? amount;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'chain_id')
  final int? chainId;
  @override
  @JsonKey(name: 'from_address')
  final String? fromAddress;
  @override
  @JsonKey(name: 'to_address')
  final String? toAddress;
  @override
  @JsonKey(name: 'fee')
  final String? fee;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'logo')
  final String? logo;

  /// Create a copy of AssetsRecordItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetsRecordItemCopyWith<_AssetsRecordItem> get copyWith =>
      __$AssetsRecordItemCopyWithImpl<_AssetsRecordItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssetsRecordItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetsRecordItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.fromAddress, fromAddress) ||
                other.fromAddress == fromAddress) &&
            (identical(other.toAddress, toAddress) ||
                other.toAddress == toAddress) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      accountId,
      action,
      coinCode,
      amount,
      createdAt,
      updatedAt,
      status,
      id,
      chainId,
      fromAddress,
      toAddress,
      fee,
      coinName,
      logo);

  @override
  String toString() {
    return 'AssetsRecordItem(accountId: $accountId, action: $action, coinCode: $coinCode, amount: $amount, createdAt: $createdAt, updatedAt: $updatedAt, status: $status, id: $id, chainId: $chainId, fromAddress: $fromAddress, toAddress: $toAddress, fee: $fee, coinName: $coinName, logo: $logo)';
  }
}

/// @nodoc
abstract mixin class _$AssetsRecordItemCopyWith<$Res>
    implements $AssetsRecordItemCopyWith<$Res> {
  factory _$AssetsRecordItemCopyWith(
          _AssetsRecordItem value, $Res Function(_AssetsRecordItem) _then) =
      __$AssetsRecordItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') int? accountId,
      @JsonKey(name: 'action') int? action,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'amount') String? amount,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'id') String? id,
      @JsonKey(name: 'chain_id') int? chainId,
      @JsonKey(name: 'from_address') String? fromAddress,
      @JsonKey(name: 'to_address') String? toAddress,
      @JsonKey(name: 'fee') String? fee,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'logo') String? logo});
}

/// @nodoc
class __$AssetsRecordItemCopyWithImpl<$Res>
    implements _$AssetsRecordItemCopyWith<$Res> {
  __$AssetsRecordItemCopyWithImpl(this._self, this._then);

  final _AssetsRecordItem _self;
  final $Res Function(_AssetsRecordItem) _then;

  /// Create a copy of AssetsRecordItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? action = freezed,
    Object? coinCode = freezed,
    Object? amount = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
    Object? id = freezed,
    Object? chainId = freezed,
    Object? fromAddress = freezed,
    Object? toAddress = freezed,
    Object? fee = freezed,
    Object? coinName = freezed,
    Object? logo = freezed,
  }) {
    return _then(_AssetsRecordItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
      fromAddress: freezed == fromAddress
          ? _self.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      toAddress: freezed == toAddress
          ? _self.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      logo: freezed == logo
          ? _self.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
