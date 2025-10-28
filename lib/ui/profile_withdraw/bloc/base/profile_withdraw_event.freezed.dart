// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileWithdrawEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawEvent()';
  }
}

/// @nodoc
class $ProfileWithdrawEventCopyWith<$Res> {
  $ProfileWithdrawEventCopyWith(
      ProfileWithdrawEvent _, $Res Function(ProfileWithdrawEvent) __);
}

/// @nodoc

class Initialize implements ProfileWithdrawEvent {
  const Initialize({required this.coinCode});

  final String coinCode;

  /// Create a copy of ProfileWithdrawEvent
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
    return 'ProfileWithdrawEvent.initialize(coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawEvent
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

class UploadChain implements ProfileWithdrawEvent {
  const UploadChain({this.chainId});

  final int? chainId;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadChainCopyWith<UploadChain> get copyWith =>
      _$UploadChainCopyWithImpl<UploadChain>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadChain &&
            (identical(other.chainId, chainId) || other.chainId == chainId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, chainId);

  @override
  String toString() {
    return 'ProfileWithdrawEvent.uploadChain(chainId: $chainId)';
  }
}

/// @nodoc
abstract mixin class $UploadChainCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
  factory $UploadChainCopyWith(
          UploadChain value, $Res Function(UploadChain) _then) =
      _$UploadChainCopyWithImpl;
  @useResult
  $Res call({int? chainId});
}

/// @nodoc
class _$UploadChainCopyWithImpl<$Res> implements $UploadChainCopyWith<$Res> {
  _$UploadChainCopyWithImpl(this._self, this._then);

  final UploadChain _self;
  final $Res Function(UploadChain) _then;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? chainId = freezed,
  }) {
    return _then(UploadChain(
      chainId: freezed == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class ValidateAddress implements ProfileWithdrawEvent {
  const ValidateAddress(
      {required this.address,
      required this.emptyAddressMessage,
      required this.invalidAddressMessage});

  final String address;
  final String emptyAddressMessage;
  final String invalidAddressMessage;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateAddressCopyWith<ValidateAddress> get copyWith =>
      _$ValidateAddressCopyWithImpl<ValidateAddress>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateAddress &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.emptyAddressMessage, emptyAddressMessage) ||
                other.emptyAddressMessage == emptyAddressMessage) &&
            (identical(other.invalidAddressMessage, invalidAddressMessage) ||
                other.invalidAddressMessage == invalidAddressMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, address, emptyAddressMessage, invalidAddressMessage);

  @override
  String toString() {
    return 'ProfileWithdrawEvent.validateAddress(address: $address, emptyAddressMessage: $emptyAddressMessage, invalidAddressMessage: $invalidAddressMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateAddressCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
  factory $ValidateAddressCopyWith(
          ValidateAddress value, $Res Function(ValidateAddress) _then) =
      _$ValidateAddressCopyWithImpl;
  @useResult
  $Res call(
      {String address,
      String emptyAddressMessage,
      String invalidAddressMessage});
}

/// @nodoc
class _$ValidateAddressCopyWithImpl<$Res>
    implements $ValidateAddressCopyWith<$Res> {
  _$ValidateAddressCopyWithImpl(this._self, this._then);

  final ValidateAddress _self;
  final $Res Function(ValidateAddress) _then;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? address = null,
    Object? emptyAddressMessage = null,
    Object? invalidAddressMessage = null,
  }) {
    return _then(ValidateAddress(
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      emptyAddressMessage: null == emptyAddressMessage
          ? _self.emptyAddressMessage
          : emptyAddressMessage // ignore: cast_nullable_to_non_nullable
              as String,
      invalidAddressMessage: null == invalidAddressMessage
          ? _self.invalidAddressMessage
          : invalidAddressMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ValidateAmount implements ProfileWithdrawEvent {
  const ValidateAmount(
      {required this.amount,
      required this.emptyAmountMessage,
      required this.invalidAmountMessage});

  final String amount;
  final String emptyAmountMessage;
  final String invalidAmountMessage;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateAmountCopyWith<ValidateAmount> get copyWith =>
      _$ValidateAmountCopyWithImpl<ValidateAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateAmount &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.emptyAmountMessage, emptyAmountMessage) ||
                other.emptyAmountMessage == emptyAmountMessage) &&
            (identical(other.invalidAmountMessage, invalidAmountMessage) ||
                other.invalidAmountMessage == invalidAmountMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, amount, emptyAmountMessage, invalidAmountMessage);

  @override
  String toString() {
    return 'ProfileWithdrawEvent.validateAmount(amount: $amount, emptyAmountMessage: $emptyAmountMessage, invalidAmountMessage: $invalidAmountMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateAmountCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
  factory $ValidateAmountCopyWith(
          ValidateAmount value, $Res Function(ValidateAmount) _then) =
      _$ValidateAmountCopyWithImpl;
  @useResult
  $Res call(
      {String amount, String emptyAmountMessage, String invalidAmountMessage});
}

/// @nodoc
class _$ValidateAmountCopyWithImpl<$Res>
    implements $ValidateAmountCopyWith<$Res> {
  _$ValidateAmountCopyWithImpl(this._self, this._then);

  final ValidateAmount _self;
  final $Res Function(ValidateAmount) _then;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? amount = null,
    Object? emptyAmountMessage = null,
    Object? invalidAmountMessage = null,
  }) {
    return _then(ValidateAmount(
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      emptyAmountMessage: null == emptyAmountMessage
          ? _self.emptyAmountMessage
          : emptyAmountMessage // ignore: cast_nullable_to_non_nullable
              as String,
      invalidAmountMessage: null == invalidAmountMessage
          ? _self.invalidAmountMessage
          : invalidAmountMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Transfer implements ProfileWithdrawEvent {
  const Transfer(
      {required this.coinCode,
      required this.amount,
      required this.chainId,
      required this.targetAddress,
      this.comment});

  final String coinCode;
  final String amount;
  final int chainId;
  final String targetAddress;
  final String? comment;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransferCopyWith<Transfer> get copyWith =>
      _$TransferCopyWithImpl<Transfer>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Transfer &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.chainId, chainId) || other.chainId == chainId) &&
            (identical(other.targetAddress, targetAddress) ||
                other.targetAddress == targetAddress) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, coinCode, amount, chainId, targetAddress, comment);

  @override
  String toString() {
    return 'ProfileWithdrawEvent.transfer(coinCode: $coinCode, amount: $amount, chainId: $chainId, targetAddress: $targetAddress, comment: $comment)';
  }
}

/// @nodoc
abstract mixin class $TransferCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
  factory $TransferCopyWith(Transfer value, $Res Function(Transfer) _then) =
      _$TransferCopyWithImpl;
  @useResult
  $Res call(
      {String coinCode,
      String amount,
      int chainId,
      String targetAddress,
      String? comment});
}

/// @nodoc
class _$TransferCopyWithImpl<$Res> implements $TransferCopyWith<$Res> {
  _$TransferCopyWithImpl(this._self, this._then);

  final Transfer _self;
  final $Res Function(Transfer) _then;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = null,
    Object? amount = null,
    Object? chainId = null,
    Object? targetAddress = null,
    Object? comment = freezed,
  }) {
    return _then(Transfer(
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      chainId: null == chainId
          ? _self.chainId
          : chainId // ignore: cast_nullable_to_non_nullable
              as int,
      targetAddress: null == targetAddress
          ? _self.targetAddress
          : targetAddress // ignore: cast_nullable_to_non_nullable
              as String,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class SendScanQrResult implements ProfileWithdrawEvent {
  const SendScanQrResult({required this.result});

  final String result;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendScanQrResultCopyWith<SendScanQrResult> get copyWith =>
      _$SendScanQrResultCopyWithImpl<SendScanQrResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendScanQrResult &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result);

  @override
  String toString() {
    return 'ProfileWithdrawEvent.sendScanQrResult(result: $result)';
  }
}

/// @nodoc
abstract mixin class $SendScanQrResultCopyWith<$Res>
    implements $ProfileWithdrawEventCopyWith<$Res> {
  factory $SendScanQrResultCopyWith(
          SendScanQrResult value, $Res Function(SendScanQrResult) _then) =
      _$SendScanQrResultCopyWithImpl;
  @useResult
  $Res call({String result});
}

/// @nodoc
class _$SendScanQrResultCopyWithImpl<$Res>
    implements $SendScanQrResultCopyWith<$Res> {
  _$SendScanQrResultCopyWithImpl(this._self, this._then);

  final SendScanQrResult _self;
  final $Res Function(SendScanQrResult) _then;

  /// Create a copy of ProfileWithdrawEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? result = null,
  }) {
    return _then(SendScanQrResult(
      result: null == result
          ? _self.result
          : result // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
