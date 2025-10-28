// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_data_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawDataState {
  String get coinCode;
  String get coinName;
  String get coinAddress;
  CoinChainItem? get chain;
  WithdrawData? get withdrawData;
  List<CoinChainItem> get chainList;

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileWithdrawDataStateCopyWith<ProfileWithdrawDataState> get copyWith =>
      _$ProfileWithdrawDataStateCopyWithImpl<ProfileWithdrawDataState>(
          this as ProfileWithdrawDataState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileWithdrawDataState &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinAddress, coinAddress) ||
                other.coinAddress == coinAddress) &&
            (identical(other.chain, chain) || other.chain == chain) &&
            (identical(other.withdrawData, withdrawData) ||
                other.withdrawData == withdrawData) &&
            const DeepCollectionEquality().equals(other.chainList, chainList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coinCode, coinName, coinAddress,
      chain, withdrawData, const DeepCollectionEquality().hash(chainList));

  @override
  String toString() {
    return 'ProfileWithdrawDataState(coinCode: $coinCode, coinName: $coinName, coinAddress: $coinAddress, chain: $chain, withdrawData: $withdrawData, chainList: $chainList)';
  }
}

/// @nodoc
abstract mixin class $ProfileWithdrawDataStateCopyWith<$Res> {
  factory $ProfileWithdrawDataStateCopyWith(ProfileWithdrawDataState value,
          $Res Function(ProfileWithdrawDataState) _then) =
      _$ProfileWithdrawDataStateCopyWithImpl;
  @useResult
  $Res call(
      {String coinCode,
      String coinName,
      String coinAddress,
      CoinChainItem? chain,
      WithdrawData? withdrawData,
      List<CoinChainItem> chainList});

  $CoinChainItemCopyWith<$Res>? get chain;
  $WithdrawDataCopyWith<$Res>? get withdrawData;
}

/// @nodoc
class _$ProfileWithdrawDataStateCopyWithImpl<$Res>
    implements $ProfileWithdrawDataStateCopyWith<$Res> {
  _$ProfileWithdrawDataStateCopyWithImpl(this._self, this._then);

  final ProfileWithdrawDataState _self;
  final $Res Function(ProfileWithdrawDataState) _then;

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = null,
    Object? coinName = null,
    Object? coinAddress = null,
    Object? chain = freezed,
    Object? withdrawData = freezed,
    Object? chainList = null,
  }) {
    return _then(_self.copyWith(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      coinName: null == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String,
      coinAddress: null == coinAddress
          ? _self.coinAddress
          : coinAddress // ignore: cast_nullable_to_non_nullable
              as String,
      chain: freezed == chain
          ? _self.chain
          : chain // ignore: cast_nullable_to_non_nullable
              as CoinChainItem?,
      withdrawData: freezed == withdrawData
          ? _self.withdrawData
          : withdrawData // ignore: cast_nullable_to_non_nullable
              as WithdrawData?,
      chainList: null == chainList
          ? _self.chainList
          : chainList // ignore: cast_nullable_to_non_nullable
              as List<CoinChainItem>,
    ));
  }

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<$Res>? get chain {
    if (_self.chain == null) {
      return null;
    }

    return $CoinChainItemCopyWith<$Res>(_self.chain!, (value) {
      return _then(_self.copyWith(chain: value));
    });
  }

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WithdrawDataCopyWith<$Res>? get withdrawData {
    if (_self.withdrawData == null) {
      return null;
    }

    return $WithdrawDataCopyWith<$Res>(_self.withdrawData!, (value) {
      return _then(_self.copyWith(withdrawData: value));
    });
  }
}

/// @nodoc

class _ProfileWithdrawDataState implements ProfileWithdrawDataState {
  const _ProfileWithdrawDataState(
      {this.coinCode = "",
      this.coinName = "",
      this.coinAddress = "",
      this.chain,
      this.withdrawData,
      final List<CoinChainItem> chainList = const []})
      : _chainList = chainList;

  @override
  @JsonKey()
  final String coinCode;
  @override
  @JsonKey()
  final String coinName;
  @override
  @JsonKey()
  final String coinAddress;
  @override
  final CoinChainItem? chain;
  @override
  final WithdrawData? withdrawData;
  final List<CoinChainItem> _chainList;
  @override
  @JsonKey()
  List<CoinChainItem> get chainList {
    if (_chainList is EqualUnmodifiableListView) return _chainList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chainList);
  }

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileWithdrawDataStateCopyWith<_ProfileWithdrawDataState> get copyWith =>
      __$ProfileWithdrawDataStateCopyWithImpl<_ProfileWithdrawDataState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileWithdrawDataState &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinAddress, coinAddress) ||
                other.coinAddress == coinAddress) &&
            (identical(other.chain, chain) || other.chain == chain) &&
            (identical(other.withdrawData, withdrawData) ||
                other.withdrawData == withdrawData) &&
            const DeepCollectionEquality()
                .equals(other._chainList, _chainList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coinCode, coinName, coinAddress,
      chain, withdrawData, const DeepCollectionEquality().hash(_chainList));

  @override
  String toString() {
    return 'ProfileWithdrawDataState(coinCode: $coinCode, coinName: $coinName, coinAddress: $coinAddress, chain: $chain, withdrawData: $withdrawData, chainList: $chainList)';
  }
}

/// @nodoc
abstract mixin class _$ProfileWithdrawDataStateCopyWith<$Res>
    implements $ProfileWithdrawDataStateCopyWith<$Res> {
  factory _$ProfileWithdrawDataStateCopyWith(_ProfileWithdrawDataState value,
          $Res Function(_ProfileWithdrawDataState) _then) =
      __$ProfileWithdrawDataStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String coinCode,
      String coinName,
      String coinAddress,
      CoinChainItem? chain,
      WithdrawData? withdrawData,
      List<CoinChainItem> chainList});

  @override
  $CoinChainItemCopyWith<$Res>? get chain;
  @override
  $WithdrawDataCopyWith<$Res>? get withdrawData;
}

/// @nodoc
class __$ProfileWithdrawDataStateCopyWithImpl<$Res>
    implements _$ProfileWithdrawDataStateCopyWith<$Res> {
  __$ProfileWithdrawDataStateCopyWithImpl(this._self, this._then);

  final _ProfileWithdrawDataState _self;
  final $Res Function(_ProfileWithdrawDataState) _then;

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = null,
    Object? coinName = null,
    Object? coinAddress = null,
    Object? chain = freezed,
    Object? withdrawData = freezed,
    Object? chainList = null,
  }) {
    return _then(_ProfileWithdrawDataState(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      coinName: null == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String,
      coinAddress: null == coinAddress
          ? _self.coinAddress
          : coinAddress // ignore: cast_nullable_to_non_nullable
              as String,
      chain: freezed == chain
          ? _self.chain
          : chain // ignore: cast_nullable_to_non_nullable
              as CoinChainItem?,
      withdrawData: freezed == withdrawData
          ? _self.withdrawData
          : withdrawData // ignore: cast_nullable_to_non_nullable
              as WithdrawData?,
      chainList: null == chainList
          ? _self._chainList
          : chainList // ignore: cast_nullable_to_non_nullable
              as List<CoinChainItem>,
    ));
  }

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<$Res>? get chain {
    if (_self.chain == null) {
      return null;
    }

    return $CoinChainItemCopyWith<$Res>(_self.chain!, (value) {
      return _then(_self.copyWith(chain: value));
    });
  }

  /// Create a copy of ProfileWithdrawDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WithdrawDataCopyWith<$Res>? get withdrawData {
    if (_self.withdrawData == null) {
      return null;
    }

    return $WithdrawDataCopyWith<$Res>(_self.withdrawData!, (value) {
      return _then(_self.copyWith(withdrawData: value));
    });
  }
}

// dart format on
