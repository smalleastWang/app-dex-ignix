// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_asset_form_web_socket.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserAssetFormWebSocket {
  @JsonKey(name: 'available_balance')
  String? get availableBalance;
  @JsonKey(name: 'freeze_balance')
  String? get freezeBalance;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'change_type')
  int? get changeType;
  @JsonKey(name: 'benefit_amount')
  String? get benefitAmount;
  @JsonKey(name: 'change_ts')
  int? get changeTs;
  @JsonKey(name: 'source_id')
  int? get sourceId;

  /// Create a copy of UserAssetFormWebSocket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserAssetFormWebSocketCopyWith<UserAssetFormWebSocket> get copyWith =>
      _$UserAssetFormWebSocketCopyWithImpl<UserAssetFormWebSocket>(
          this as UserAssetFormWebSocket, _$identity);

  /// Serializes this UserAssetFormWebSocket to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserAssetFormWebSocket &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.freezeBalance, freezeBalance) ||
                other.freezeBalance == freezeBalance) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.changeType, changeType) ||
                other.changeType == changeType) &&
            (identical(other.benefitAmount, benefitAmount) ||
                other.benefitAmount == benefitAmount) &&
            (identical(other.changeTs, changeTs) ||
                other.changeTs == changeTs) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, availableBalance, freezeBalance,
      coinCode, changeType, benefitAmount, changeTs, sourceId);

  @override
  String toString() {
    return 'UserAssetFormWebSocket(availableBalance: $availableBalance, freezeBalance: $freezeBalance, coinCode: $coinCode, changeType: $changeType, benefitAmount: $benefitAmount, changeTs: $changeTs, sourceId: $sourceId)';
  }
}

/// @nodoc
abstract mixin class $UserAssetFormWebSocketCopyWith<$Res> {
  factory $UserAssetFormWebSocketCopyWith(UserAssetFormWebSocket value,
          $Res Function(UserAssetFormWebSocket) _then) =
      _$UserAssetFormWebSocketCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'freeze_balance') String? freezeBalance,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'change_type') int? changeType,
      @JsonKey(name: 'benefit_amount') String? benefitAmount,
      @JsonKey(name: 'change_ts') int? changeTs,
      @JsonKey(name: 'source_id') int? sourceId});
}

/// @nodoc
class _$UserAssetFormWebSocketCopyWithImpl<$Res>
    implements $UserAssetFormWebSocketCopyWith<$Res> {
  _$UserAssetFormWebSocketCopyWithImpl(this._self, this._then);

  final UserAssetFormWebSocket _self;
  final $Res Function(UserAssetFormWebSocket) _then;

  /// Create a copy of UserAssetFormWebSocket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? availableBalance = freezed,
    Object? freezeBalance = freezed,
    Object? coinCode = freezed,
    Object? changeType = freezed,
    Object? benefitAmount = freezed,
    Object? changeTs = freezed,
    Object? sourceId = freezed,
  }) {
    return _then(_self.copyWith(
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      freezeBalance: freezed == freezeBalance
          ? _self.freezeBalance
          : freezeBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      changeType: freezed == changeType
          ? _self.changeType
          : changeType // ignore: cast_nullable_to_non_nullable
              as int?,
      benefitAmount: freezed == benefitAmount
          ? _self.benefitAmount
          : benefitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      changeTs: freezed == changeTs
          ? _self.changeTs
          : changeTs // ignore: cast_nullable_to_non_nullable
              as int?,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _UserAssetFormWebSocket implements UserAssetFormWebSocket {
  const _UserAssetFormWebSocket(
      {@JsonKey(name: 'available_balance') this.availableBalance,
      @JsonKey(name: 'freeze_balance') this.freezeBalance,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'change_type') this.changeType,
      @JsonKey(name: 'benefit_amount') this.benefitAmount,
      @JsonKey(name: 'change_ts') this.changeTs,
      @JsonKey(name: 'source_id') this.sourceId});
  factory _UserAssetFormWebSocket.fromJson(Map<String, dynamic> json) =>
      _$UserAssetFormWebSocketFromJson(json);

  @override
  @JsonKey(name: 'available_balance')
  final String? availableBalance;
  @override
  @JsonKey(name: 'freeze_balance')
  final String? freezeBalance;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'change_type')
  final int? changeType;
  @override
  @JsonKey(name: 'benefit_amount')
  final String? benefitAmount;
  @override
  @JsonKey(name: 'change_ts')
  final int? changeTs;
  @override
  @JsonKey(name: 'source_id')
  final int? sourceId;

  /// Create a copy of UserAssetFormWebSocket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserAssetFormWebSocketCopyWith<_UserAssetFormWebSocket> get copyWith =>
      __$UserAssetFormWebSocketCopyWithImpl<_UserAssetFormWebSocket>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserAssetFormWebSocketToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserAssetFormWebSocket &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.freezeBalance, freezeBalance) ||
                other.freezeBalance == freezeBalance) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.changeType, changeType) ||
                other.changeType == changeType) &&
            (identical(other.benefitAmount, benefitAmount) ||
                other.benefitAmount == benefitAmount) &&
            (identical(other.changeTs, changeTs) ||
                other.changeTs == changeTs) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, availableBalance, freezeBalance,
      coinCode, changeType, benefitAmount, changeTs, sourceId);

  @override
  String toString() {
    return 'UserAssetFormWebSocket(availableBalance: $availableBalance, freezeBalance: $freezeBalance, coinCode: $coinCode, changeType: $changeType, benefitAmount: $benefitAmount, changeTs: $changeTs, sourceId: $sourceId)';
  }
}

/// @nodoc
abstract mixin class _$UserAssetFormWebSocketCopyWith<$Res>
    implements $UserAssetFormWebSocketCopyWith<$Res> {
  factory _$UserAssetFormWebSocketCopyWith(_UserAssetFormWebSocket value,
          $Res Function(_UserAssetFormWebSocket) _then) =
      __$UserAssetFormWebSocketCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'available_balance') String? availableBalance,
      @JsonKey(name: 'freeze_balance') String? freezeBalance,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'change_type') int? changeType,
      @JsonKey(name: 'benefit_amount') String? benefitAmount,
      @JsonKey(name: 'change_ts') int? changeTs,
      @JsonKey(name: 'source_id') int? sourceId});
}

/// @nodoc
class __$UserAssetFormWebSocketCopyWithImpl<$Res>
    implements _$UserAssetFormWebSocketCopyWith<$Res> {
  __$UserAssetFormWebSocketCopyWithImpl(this._self, this._then);

  final _UserAssetFormWebSocket _self;
  final $Res Function(_UserAssetFormWebSocket) _then;

  /// Create a copy of UserAssetFormWebSocket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? availableBalance = freezed,
    Object? freezeBalance = freezed,
    Object? coinCode = freezed,
    Object? changeType = freezed,
    Object? benefitAmount = freezed,
    Object? changeTs = freezed,
    Object? sourceId = freezed,
  }) {
    return _then(_UserAssetFormWebSocket(
      availableBalance: freezed == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      freezeBalance: freezed == freezeBalance
          ? _self.freezeBalance
          : freezeBalance // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      changeType: freezed == changeType
          ? _self.changeType
          : changeType // ignore: cast_nullable_to_non_nullable
              as int?,
      benefitAmount: freezed == benefitAmount
          ? _self.benefitAmount
          : benefitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      changeTs: freezed == changeTs
          ? _self.changeTs
          : changeTs // ignore: cast_nullable_to_non_nullable
              as int?,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
