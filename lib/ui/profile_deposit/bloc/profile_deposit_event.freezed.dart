// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_deposit_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileDepositEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileDepositEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileDepositEvent()';
  }
}

/// @nodoc
class $ProfileDepositEventCopyWith<$Res> {
  $ProfileDepositEventCopyWith(
      ProfileDepositEvent _, $Res Function(ProfileDepositEvent) __);
}

/// @nodoc

class Initialize implements ProfileDepositEvent {
  const Initialize({required this.coinCode});

  final String coinCode;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeCopyWith<Initialize> get copyWith =>
      _$InitializeCopyWithImpl<Initialize>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initialize &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coinCode);

  @override
  String toString() {
    return 'ProfileDepositEvent.initialize(coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $ProfileDepositEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String coinCode});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = null,
  }) {
    return _then(Initialize(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SelectedOfCoinChain implements ProfileDepositEvent {
  const SelectedOfCoinChain({required this.value});

  final CoinChainItem value;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SelectedOfCoinChainCopyWith<SelectedOfCoinChain> get copyWith =>
      _$SelectedOfCoinChainCopyWithImpl<SelectedOfCoinChain>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SelectedOfCoinChain &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'ProfileDepositEvent.selected(value: $value)';
  }
}

/// @nodoc
abstract mixin class $SelectedOfCoinChainCopyWith<$Res>
    implements $ProfileDepositEventCopyWith<$Res> {
  factory $SelectedOfCoinChainCopyWith(
          SelectedOfCoinChain value, $Res Function(SelectedOfCoinChain) _then) =
      _$SelectedOfCoinChainCopyWithImpl;
  @useResult
  $Res call({CoinChainItem value});

  $CoinChainItemCopyWith<$Res> get value;
}

/// @nodoc
class _$SelectedOfCoinChainCopyWithImpl<$Res>
    implements $SelectedOfCoinChainCopyWith<$Res> {
  _$SelectedOfCoinChainCopyWithImpl(this._self, this._then);

  final SelectedOfCoinChain _self;
  final $Res Function(SelectedOfCoinChain) _then;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = null,
  }) {
    return _then(SelectedOfCoinChain(
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as CoinChainItem,
    ));
  }

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<$Res> get value {
    return $CoinChainItemCopyWith<$Res>(_self.value, (value) {
      return _then(_self.copyWith(value: value));
    });
  }
}

/// @nodoc

class CopyAddress implements ProfileDepositEvent {
  const CopyAddress({required this.isCopyAddress});

  final bool isCopyAddress;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CopyAddressCopyWith<CopyAddress> get copyWith =>
      _$CopyAddressCopyWithImpl<CopyAddress>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CopyAddress &&
            (identical(other.isCopyAddress, isCopyAddress) ||
                other.isCopyAddress == isCopyAddress));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isCopyAddress);

  @override
  String toString() {
    return 'ProfileDepositEvent.copyAddress(isCopyAddress: $isCopyAddress)';
  }
}

/// @nodoc
abstract mixin class $CopyAddressCopyWith<$Res>
    implements $ProfileDepositEventCopyWith<$Res> {
  factory $CopyAddressCopyWith(
          CopyAddress value, $Res Function(CopyAddress) _then) =
      _$CopyAddressCopyWithImpl;
  @useResult
  $Res call({bool isCopyAddress});
}

/// @nodoc
class _$CopyAddressCopyWithImpl<$Res> implements $CopyAddressCopyWith<$Res> {
  _$CopyAddressCopyWithImpl(this._self, this._then);

  final CopyAddress _self;
  final $Res Function(CopyAddress) _then;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isCopyAddress = null,
  }) {
    return _then(CopyAddress(
      isCopyAddress: null == isCopyAddress
          ? _self.isCopyAddress
          : isCopyAddress // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class GetDepositWallet implements ProfileDepositEvent {
  const GetDepositWallet({required this.chain});

  final CoinChainItem chain;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetDepositWalletCopyWith<GetDepositWallet> get copyWith =>
      _$GetDepositWalletCopyWithImpl<GetDepositWallet>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetDepositWallet &&
            (identical(other.chain, chain) || other.chain == chain));
  }

  @override
  int get hashCode => Object.hash(runtimeType, chain);

  @override
  String toString() {
    return 'ProfileDepositEvent.getDepositWallet(chain: $chain)';
  }
}

/// @nodoc
abstract mixin class $GetDepositWalletCopyWith<$Res>
    implements $ProfileDepositEventCopyWith<$Res> {
  factory $GetDepositWalletCopyWith(
          GetDepositWallet value, $Res Function(GetDepositWallet) _then) =
      _$GetDepositWalletCopyWithImpl;
  @useResult
  $Res call({CoinChainItem chain});

  $CoinChainItemCopyWith<$Res> get chain;
}

/// @nodoc
class _$GetDepositWalletCopyWithImpl<$Res>
    implements $GetDepositWalletCopyWith<$Res> {
  _$GetDepositWalletCopyWithImpl(this._self, this._then);

  final GetDepositWallet _self;
  final $Res Function(GetDepositWallet) _then;

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chain = null,
  }) {
    return _then(GetDepositWallet(
      chain: null == chain
          ? _self.chain
          : chain // ignore: cast_nullable_to_non_nullable
              as CoinChainItem,
    ));
  }

  /// Create a copy of ProfileDepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoinChainItemCopyWith<$Res> get chain {
    return $CoinChainItemCopyWith<$Res>(_self.chain, (value) {
      return _then(_self.copyWith(chain: value));
    });
  }
}

// dart format on
