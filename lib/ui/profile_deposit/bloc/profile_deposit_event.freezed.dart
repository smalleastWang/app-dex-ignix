// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [ProfileDepositEvent].
extension ProfileDepositEventPatterns on ProfileDepositEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initialize value)? initialize,
    TResult Function(SelectedOfCoinChain value)? selected,
    TResult Function(CopyAddress value)? copyAddress,
    TResult Function(GetDepositWallet value)? getDepositWallet,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that);
      case CopyAddress() when copyAddress != null:
        return copyAddress(_that);
      case GetDepositWallet() when getDepositWallet != null:
        return getDepositWallet(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(Initialize value) initialize,
    required TResult Function(SelectedOfCoinChain value) selected,
    required TResult Function(CopyAddress value) copyAddress,
    required TResult Function(GetDepositWallet value) getDepositWallet,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case SelectedOfCoinChain():
        return selected(_that);
      case CopyAddress():
        return copyAddress(_that);
      case GetDepositWallet():
        return getDepositWallet(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initialize value)? initialize,
    TResult? Function(SelectedOfCoinChain value)? selected,
    TResult? Function(CopyAddress value)? copyAddress,
    TResult? Function(GetDepositWallet value)? getDepositWallet,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that);
      case CopyAddress() when copyAddress != null:
        return copyAddress(_that);
      case GetDepositWallet() when getDepositWallet != null:
        return getDepositWallet(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String coinCode)? initialize,
    TResult Function(CoinChainItem value)? selected,
    TResult Function(bool isCopyAddress)? copyAddress,
    TResult Function(CoinChainItem chain)? getDepositWallet,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.coinCode);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that.value);
      case CopyAddress() when copyAddress != null:
        return copyAddress(_that.isCopyAddress);
      case GetDepositWallet() when getDepositWallet != null:
        return getDepositWallet(_that.chain);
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
  TResult when<TResult extends Object?>({
    required TResult Function(String coinCode) initialize,
    required TResult Function(CoinChainItem value) selected,
    required TResult Function(bool isCopyAddress) copyAddress,
    required TResult Function(CoinChainItem chain) getDepositWallet,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.coinCode);
      case SelectedOfCoinChain():
        return selected(_that.value);
      case CopyAddress():
        return copyAddress(_that.isCopyAddress);
      case GetDepositWallet():
        return getDepositWallet(_that.chain);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String coinCode)? initialize,
    TResult? Function(CoinChainItem value)? selected,
    TResult? Function(bool isCopyAddress)? copyAddress,
    TResult? Function(CoinChainItem chain)? getDepositWallet,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.coinCode);
      case SelectedOfCoinChain() when selected != null:
        return selected(_that.value);
      case CopyAddress() when copyAddress != null:
        return copyAddress(_that.isCopyAddress);
      case GetDepositWallet() when getDepositWallet != null:
        return getDepositWallet(_that.chain);
      case _:
        return null;
    }
  }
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
