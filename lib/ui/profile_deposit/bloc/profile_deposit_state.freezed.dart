// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_deposit_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileDepositState {
  String get coinCode;
  List<CoinChainItem> get chainList;
  bool get isCopyAddress;
  CoinChainItem? get chain;
  DepositWalletItem? get depositWallet;
  String get coinName;
  String? get minDeposit;
  bool get hasLoading;
  String? get failureMessage;

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileDepositStateCopyWith<ProfileDepositState> get copyWith =>
      _$ProfileDepositStateCopyWithImpl<ProfileDepositState>(
          this as ProfileDepositState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileDepositState &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            const DeepCollectionEquality().equals(other.chainList, chainList) &&
            (identical(other.isCopyAddress, isCopyAddress) ||
                other.isCopyAddress == isCopyAddress) &&
            (identical(other.chain, chain) || other.chain == chain) &&
            (identical(other.depositWallet, depositWallet) ||
                other.depositWallet == depositWallet) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.minDeposit, minDeposit) ||
                other.minDeposit == minDeposit) &&
            (identical(other.hasLoading, hasLoading) ||
                other.hasLoading == hasLoading) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      const DeepCollectionEquality().hash(chainList),
      isCopyAddress,
      chain,
      depositWallet,
      coinName,
      minDeposit,
      hasLoading,
      failureMessage);

  @override
  String toString() {
    return 'ProfileDepositState(coinCode: $coinCode, chainList: $chainList, isCopyAddress: $isCopyAddress, chain: $chain, depositWallet: $depositWallet, coinName: $coinName, minDeposit: $minDeposit, hasLoading: $hasLoading, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class $ProfileDepositStateCopyWith<$Res> {
  factory $ProfileDepositStateCopyWith(
          ProfileDepositState value, $Res Function(ProfileDepositState) _then) =
      _$ProfileDepositStateCopyWithImpl;
  @useResult
  $Res call(
      {String coinCode,
      List<CoinChainItem> chainList,
      bool isCopyAddress,
      CoinChainItem? chain,
      DepositWalletItem? depositWallet,
      String coinName,
      String? minDeposit,
      bool hasLoading,
      String? failureMessage});

  $CoinChainItemCopyWith<$Res>? get chain;
  $DepositWalletItemCopyWith<$Res>? get depositWallet;
}

/// @nodoc
class _$ProfileDepositStateCopyWithImpl<$Res>
    implements $ProfileDepositStateCopyWith<$Res> {
  _$ProfileDepositStateCopyWithImpl(this._self, this._then);

  final ProfileDepositState _self;
  final $Res Function(ProfileDepositState) _then;

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = null,
    Object? chainList = null,
    Object? isCopyAddress = null,
    Object? chain = freezed,
    Object? depositWallet = freezed,
    Object? coinName = null,
    Object? minDeposit = freezed,
    Object? hasLoading = null,
    Object? failureMessage = freezed,
  }) {
    return _then(_self.copyWith(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      chainList: null == chainList
          ? _self.chainList
          : chainList // ignore: cast_nullable_to_non_nullable
              as List<CoinChainItem>,
      isCopyAddress: null == isCopyAddress
          ? _self.isCopyAddress
          : isCopyAddress // ignore: cast_nullable_to_non_nullable
              as bool,
      chain: freezed == chain
          ? _self.chain
          : chain // ignore: cast_nullable_to_non_nullable
              as CoinChainItem?,
      depositWallet: freezed == depositWallet
          ? _self.depositWallet
          : depositWallet // ignore: cast_nullable_to_non_nullable
              as DepositWalletItem?,
      coinName: null == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String,
      minDeposit: freezed == minDeposit
          ? _self.minDeposit
          : minDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLoading: null == hasLoading
          ? _self.hasLoading
          : hasLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of ProfileDepositState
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

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DepositWalletItemCopyWith<$Res>? get depositWallet {
    if (_self.depositWallet == null) {
      return null;
    }

    return $DepositWalletItemCopyWith<$Res>(_self.depositWallet!, (value) {
      return _then(_self.copyWith(depositWallet: value));
    });
  }
}

/// @nodoc

class _ProfileDepositState implements ProfileDepositState {
  const _ProfileDepositState(
      {this.coinCode = "1",
      final List<CoinChainItem> chainList = const [],
      this.isCopyAddress = false,
      this.chain,
      this.depositWallet,
      this.coinName = "",
      this.minDeposit,
      this.hasLoading = false,
      this.failureMessage = null})
      : _chainList = chainList;

  @override
  @JsonKey()
  final String coinCode;
  final List<CoinChainItem> _chainList;
  @override
  @JsonKey()
  List<CoinChainItem> get chainList {
    if (_chainList is EqualUnmodifiableListView) return _chainList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chainList);
  }

  @override
  @JsonKey()
  final bool isCopyAddress;
  @override
  final CoinChainItem? chain;
  @override
  final DepositWalletItem? depositWallet;
  @override
  @JsonKey()
  final String coinName;
  @override
  final String? minDeposit;
  @override
  @JsonKey()
  final bool hasLoading;
  @override
  @JsonKey()
  final String? failureMessage;

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileDepositStateCopyWith<_ProfileDepositState> get copyWith =>
      __$ProfileDepositStateCopyWithImpl<_ProfileDepositState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileDepositState &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            const DeepCollectionEquality()
                .equals(other._chainList, _chainList) &&
            (identical(other.isCopyAddress, isCopyAddress) ||
                other.isCopyAddress == isCopyAddress) &&
            (identical(other.chain, chain) || other.chain == chain) &&
            (identical(other.depositWallet, depositWallet) ||
                other.depositWallet == depositWallet) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.minDeposit, minDeposit) ||
                other.minDeposit == minDeposit) &&
            (identical(other.hasLoading, hasLoading) ||
                other.hasLoading == hasLoading) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      const DeepCollectionEquality().hash(_chainList),
      isCopyAddress,
      chain,
      depositWallet,
      coinName,
      minDeposit,
      hasLoading,
      failureMessage);

  @override
  String toString() {
    return 'ProfileDepositState(coinCode: $coinCode, chainList: $chainList, isCopyAddress: $isCopyAddress, chain: $chain, depositWallet: $depositWallet, coinName: $coinName, minDeposit: $minDeposit, hasLoading: $hasLoading, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class _$ProfileDepositStateCopyWith<$Res>
    implements $ProfileDepositStateCopyWith<$Res> {
  factory _$ProfileDepositStateCopyWith(_ProfileDepositState value,
          $Res Function(_ProfileDepositState) _then) =
      __$ProfileDepositStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String coinCode,
      List<CoinChainItem> chainList,
      bool isCopyAddress,
      CoinChainItem? chain,
      DepositWalletItem? depositWallet,
      String coinName,
      String? minDeposit,
      bool hasLoading,
      String? failureMessage});

  @override
  $CoinChainItemCopyWith<$Res>? get chain;
  @override
  $DepositWalletItemCopyWith<$Res>? get depositWallet;
}

/// @nodoc
class __$ProfileDepositStateCopyWithImpl<$Res>
    implements _$ProfileDepositStateCopyWith<$Res> {
  __$ProfileDepositStateCopyWithImpl(this._self, this._then);

  final _ProfileDepositState _self;
  final $Res Function(_ProfileDepositState) _then;

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = null,
    Object? chainList = null,
    Object? isCopyAddress = null,
    Object? chain = freezed,
    Object? depositWallet = freezed,
    Object? coinName = null,
    Object? minDeposit = freezed,
    Object? hasLoading = null,
    Object? failureMessage = freezed,
  }) {
    return _then(_ProfileDepositState(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      chainList: null == chainList
          ? _self._chainList
          : chainList // ignore: cast_nullable_to_non_nullable
              as List<CoinChainItem>,
      isCopyAddress: null == isCopyAddress
          ? _self.isCopyAddress
          : isCopyAddress // ignore: cast_nullable_to_non_nullable
              as bool,
      chain: freezed == chain
          ? _self.chain
          : chain // ignore: cast_nullable_to_non_nullable
              as CoinChainItem?,
      depositWallet: freezed == depositWallet
          ? _self.depositWallet
          : depositWallet // ignore: cast_nullable_to_non_nullable
              as DepositWalletItem?,
      coinName: null == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String,
      minDeposit: freezed == minDeposit
          ? _self.minDeposit
          : minDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLoading: null == hasLoading
          ? _self.hasLoading
          : hasLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      failureMessage: freezed == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of ProfileDepositState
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

  /// Create a copy of ProfileDepositState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DepositWalletItemCopyWith<$Res>? get depositWallet {
    if (_self.depositWallet == null) {
      return null;
    }

    return $DepositWalletItemCopyWith<$Res>(_self.depositWallet!, (value) {
      return _then(_self.copyWith(depositWallet: value));
    });
  }
}

// dart format on
