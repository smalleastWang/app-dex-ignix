// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileWithdrawState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState()';
  }
}

/// @nodoc
class $ProfileWithdrawStateCopyWith<$Res> {
  $ProfileWithdrawStateCopyWith(
      ProfileWithdrawState _, $Res Function(ProfileWithdrawState) __);
}

/// Adds pattern-matching-related methods to [ProfileWithdrawState].
extension ProfileWithdrawStatePatterns on ProfileWithdrawState {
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
    TResult Function(Initial value)? initial,
    TResult Function(ValidAddress value)? validAddress,
    TResult Function(InvalidAddress value)? invalidAddress,
    TResult Function(ValidAmount value)? validAmount,
    TResult Function(InvalidAmount value)? invalidAmount,
    TResult Function(FormValid value)? formValid,
    TResult Function(Loading value)? loading,
    TResult Function(LoadingFailure value)? loadingFailure,
    TResult Function(TransferSuccess value)? transferSuccess,
    TResult Function(ScanQrResult value)? scanQrResult,
    TResult Function(InstallWithdrawParam value)? installWithdrawParam,
    TResult Function(UploadReceiveAmount value)? uploadReceiveAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidAddress() when validAddress != null:
        return validAddress(_that);
      case InvalidAddress() when invalidAddress != null:
        return invalidAddress(_that);
      case ValidAmount() when validAmount != null:
        return validAmount(_that);
      case InvalidAmount() when invalidAmount != null:
        return invalidAmount(_that);
      case FormValid() when formValid != null:
        return formValid(_that);
      case Loading() when loading != null:
        return loading(_that);
      case LoadingFailure() when loadingFailure != null:
        return loadingFailure(_that);
      case TransferSuccess() when transferSuccess != null:
        return transferSuccess(_that);
      case ScanQrResult() when scanQrResult != null:
        return scanQrResult(_that);
      case InstallWithdrawParam() when installWithdrawParam != null:
        return installWithdrawParam(_that);
      case UploadReceiveAmount() when uploadReceiveAmount != null:
        return uploadReceiveAmount(_that);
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
    required TResult Function(Initial value) initial,
    required TResult Function(ValidAddress value) validAddress,
    required TResult Function(InvalidAddress value) invalidAddress,
    required TResult Function(ValidAmount value) validAmount,
    required TResult Function(InvalidAmount value) invalidAmount,
    required TResult Function(FormValid value) formValid,
    required TResult Function(Loading value) loading,
    required TResult Function(LoadingFailure value) loadingFailure,
    required TResult Function(TransferSuccess value) transferSuccess,
    required TResult Function(ScanQrResult value) scanQrResult,
    required TResult Function(InstallWithdrawParam value) installWithdrawParam,
    required TResult Function(UploadReceiveAmount value) uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case ValidAddress():
        return validAddress(_that);
      case InvalidAddress():
        return invalidAddress(_that);
      case ValidAmount():
        return validAmount(_that);
      case InvalidAmount():
        return invalidAmount(_that);
      case FormValid():
        return formValid(_that);
      case Loading():
        return loading(_that);
      case LoadingFailure():
        return loadingFailure(_that);
      case TransferSuccess():
        return transferSuccess(_that);
      case ScanQrResult():
        return scanQrResult(_that);
      case InstallWithdrawParam():
        return installWithdrawParam(_that);
      case UploadReceiveAmount():
        return uploadReceiveAmount(_that);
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
    TResult? Function(Initial value)? initial,
    TResult? Function(ValidAddress value)? validAddress,
    TResult? Function(InvalidAddress value)? invalidAddress,
    TResult? Function(ValidAmount value)? validAmount,
    TResult? Function(InvalidAmount value)? invalidAmount,
    TResult? Function(FormValid value)? formValid,
    TResult? Function(Loading value)? loading,
    TResult? Function(LoadingFailure value)? loadingFailure,
    TResult? Function(TransferSuccess value)? transferSuccess,
    TResult? Function(ScanQrResult value)? scanQrResult,
    TResult? Function(InstallWithdrawParam value)? installWithdrawParam,
    TResult? Function(UploadReceiveAmount value)? uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidAddress() when validAddress != null:
        return validAddress(_that);
      case InvalidAddress() when invalidAddress != null:
        return invalidAddress(_that);
      case ValidAmount() when validAmount != null:
        return validAmount(_that);
      case InvalidAmount() when invalidAmount != null:
        return invalidAmount(_that);
      case FormValid() when formValid != null:
        return formValid(_that);
      case Loading() when loading != null:
        return loading(_that);
      case LoadingFailure() when loadingFailure != null:
        return loadingFailure(_that);
      case TransferSuccess() when transferSuccess != null:
        return transferSuccess(_that);
      case ScanQrResult() when scanQrResult != null:
        return scanQrResult(_that);
      case InstallWithdrawParam() when installWithdrawParam != null:
        return installWithdrawParam(_that);
      case UploadReceiveAmount() when uploadReceiveAmount != null:
        return uploadReceiveAmount(_that);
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
    TResult Function()? initial,
    TResult Function()? validAddress,
    TResult Function(String message)? invalidAddress,
    TResult Function()? validAmount,
    TResult Function(String message)? invalidAmount,
    TResult Function()? formValid,
    TResult Function()? loading,
    TResult Function(String message)? loadingFailure,
    TResult Function()? transferSuccess,
    TResult Function(String result)? scanQrResult,
    TResult Function(WithdrawData withdrawData)? installWithdrawParam,
    TResult Function(String? receiveAmount)? uploadReceiveAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidAddress() when validAddress != null:
        return validAddress();
      case InvalidAddress() when invalidAddress != null:
        return invalidAddress(_that.message);
      case ValidAmount() when validAmount != null:
        return validAmount();
      case InvalidAmount() when invalidAmount != null:
        return invalidAmount(_that.message);
      case FormValid() when formValid != null:
        return formValid();
      case Loading() when loading != null:
        return loading();
      case LoadingFailure() when loadingFailure != null:
        return loadingFailure(_that.message);
      case TransferSuccess() when transferSuccess != null:
        return transferSuccess();
      case ScanQrResult() when scanQrResult != null:
        return scanQrResult(_that.result);
      case InstallWithdrawParam() when installWithdrawParam != null:
        return installWithdrawParam(_that.withdrawData);
      case UploadReceiveAmount() when uploadReceiveAmount != null:
        return uploadReceiveAmount(_that.receiveAmount);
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
    required TResult Function() initial,
    required TResult Function() validAddress,
    required TResult Function(String message) invalidAddress,
    required TResult Function() validAmount,
    required TResult Function(String message) invalidAmount,
    required TResult Function() formValid,
    required TResult Function() loading,
    required TResult Function(String message) loadingFailure,
    required TResult Function() transferSuccess,
    required TResult Function(String result) scanQrResult,
    required TResult Function(WithdrawData withdrawData) installWithdrawParam,
    required TResult Function(String? receiveAmount) uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case ValidAddress():
        return validAddress();
      case InvalidAddress():
        return invalidAddress(_that.message);
      case ValidAmount():
        return validAmount();
      case InvalidAmount():
        return invalidAmount(_that.message);
      case FormValid():
        return formValid();
      case Loading():
        return loading();
      case LoadingFailure():
        return loadingFailure(_that.message);
      case TransferSuccess():
        return transferSuccess();
      case ScanQrResult():
        return scanQrResult(_that.result);
      case InstallWithdrawParam():
        return installWithdrawParam(_that.withdrawData);
      case UploadReceiveAmount():
        return uploadReceiveAmount(_that.receiveAmount);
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
    TResult? Function()? initial,
    TResult? Function()? validAddress,
    TResult? Function(String message)? invalidAddress,
    TResult? Function()? validAmount,
    TResult? Function(String message)? invalidAmount,
    TResult? Function()? formValid,
    TResult? Function()? loading,
    TResult? Function(String message)? loadingFailure,
    TResult? Function()? transferSuccess,
    TResult? Function(String result)? scanQrResult,
    TResult? Function(WithdrawData withdrawData)? installWithdrawParam,
    TResult? Function(String? receiveAmount)? uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidAddress() when validAddress != null:
        return validAddress();
      case InvalidAddress() when invalidAddress != null:
        return invalidAddress(_that.message);
      case ValidAmount() when validAmount != null:
        return validAmount();
      case InvalidAmount() when invalidAmount != null:
        return invalidAmount(_that.message);
      case FormValid() when formValid != null:
        return formValid();
      case Loading() when loading != null:
        return loading();
      case LoadingFailure() when loadingFailure != null:
        return loadingFailure(_that.message);
      case TransferSuccess() when transferSuccess != null:
        return transferSuccess();
      case ScanQrResult() when scanQrResult != null:
        return scanQrResult(_that.result);
      case InstallWithdrawParam() when installWithdrawParam != null:
        return installWithdrawParam(_that.withdrawData);
      case UploadReceiveAmount() when uploadReceiveAmount != null:
        return uploadReceiveAmount(_that.receiveAmount);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements ProfileWithdrawState {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.initial()';
  }
}

/// @nodoc

class ValidAddress implements ProfileWithdrawState {
  const ValidAddress();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ValidAddress);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.validAddress()';
  }
}

/// @nodoc

class InvalidAddress implements ProfileWithdrawState {
  const InvalidAddress({required this.message});

  final String message;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvalidAddressCopyWith<InvalidAddress> get copyWith =>
      _$InvalidAddressCopyWithImpl<InvalidAddress>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvalidAddress &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProfileWithdrawState.invalidAddress(message: $message)';
  }
}

/// @nodoc
abstract mixin class $InvalidAddressCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $InvalidAddressCopyWith(
          InvalidAddress value, $Res Function(InvalidAddress) _then) =
      _$InvalidAddressCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$InvalidAddressCopyWithImpl<$Res>
    implements $InvalidAddressCopyWith<$Res> {
  _$InvalidAddressCopyWithImpl(this._self, this._then);

  final InvalidAddress _self;
  final $Res Function(InvalidAddress) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(InvalidAddress(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ValidAmount implements ProfileWithdrawState {
  const ValidAmount();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ValidAmount);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.validAmount()';
  }
}

/// @nodoc

class InvalidAmount implements ProfileWithdrawState {
  const InvalidAmount({required this.message});

  final String message;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvalidAmountCopyWith<InvalidAmount> get copyWith =>
      _$InvalidAmountCopyWithImpl<InvalidAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvalidAmount &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProfileWithdrawState.invalidAmount(message: $message)';
  }
}

/// @nodoc
abstract mixin class $InvalidAmountCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $InvalidAmountCopyWith(
          InvalidAmount value, $Res Function(InvalidAmount) _then) =
      _$InvalidAmountCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$InvalidAmountCopyWithImpl<$Res>
    implements $InvalidAmountCopyWith<$Res> {
  _$InvalidAmountCopyWithImpl(this._self, this._then);

  final InvalidAmount _self;
  final $Res Function(InvalidAmount) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(InvalidAmount(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class FormValid implements ProfileWithdrawState {
  const FormValid();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is FormValid);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.formValid()';
  }
}

/// @nodoc

class Loading implements ProfileWithdrawState {
  const Loading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Loading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.loading()';
  }
}

/// @nodoc

class LoadingFailure implements ProfileWithdrawState {
  const LoadingFailure(this.message);

  final String message;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadingFailureCopyWith<LoadingFailure> get copyWith =>
      _$LoadingFailureCopyWithImpl<LoadingFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadingFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProfileWithdrawState.loadingFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoadingFailureCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $LoadingFailureCopyWith(
          LoadingFailure value, $Res Function(LoadingFailure) _then) =
      _$LoadingFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$LoadingFailureCopyWithImpl<$Res>
    implements $LoadingFailureCopyWith<$Res> {
  _$LoadingFailureCopyWithImpl(this._self, this._then);

  final LoadingFailure _self;
  final $Res Function(LoadingFailure) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(LoadingFailure(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class TransferSuccess implements ProfileWithdrawState {
  const TransferSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TransferSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawState.transferSuccess()';
  }
}

/// @nodoc

class ScanQrResult implements ProfileWithdrawState {
  const ScanQrResult(this.result);

  final String result;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScanQrResultCopyWith<ScanQrResult> get copyWith =>
      _$ScanQrResultCopyWithImpl<ScanQrResult>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScanQrResult &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result);

  @override
  String toString() {
    return 'ProfileWithdrawState.scanQrResult(result: $result)';
  }
}

/// @nodoc
abstract mixin class $ScanQrResultCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $ScanQrResultCopyWith(
          ScanQrResult value, $Res Function(ScanQrResult) _then) =
      _$ScanQrResultCopyWithImpl;
  @useResult
  $Res call({String result});
}

/// @nodoc
class _$ScanQrResultCopyWithImpl<$Res> implements $ScanQrResultCopyWith<$Res> {
  _$ScanQrResultCopyWithImpl(this._self, this._then);

  final ScanQrResult _self;
  final $Res Function(ScanQrResult) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? result = null,
  }) {
    return _then(ScanQrResult(
      null == result
          ? _self.result
          : result // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class InstallWithdrawParam implements ProfileWithdrawState {
  const InstallWithdrawParam(this.withdrawData);

  final WithdrawData withdrawData;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InstallWithdrawParamCopyWith<InstallWithdrawParam> get copyWith =>
      _$InstallWithdrawParamCopyWithImpl<InstallWithdrawParam>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InstallWithdrawParam &&
            (identical(other.withdrawData, withdrawData) ||
                other.withdrawData == withdrawData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, withdrawData);

  @override
  String toString() {
    return 'ProfileWithdrawState.installWithdrawParam(withdrawData: $withdrawData)';
  }
}

/// @nodoc
abstract mixin class $InstallWithdrawParamCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $InstallWithdrawParamCopyWith(InstallWithdrawParam value,
          $Res Function(InstallWithdrawParam) _then) =
      _$InstallWithdrawParamCopyWithImpl;
  @useResult
  $Res call({WithdrawData withdrawData});

  $WithdrawDataCopyWith<$Res> get withdrawData;
}

/// @nodoc
class _$InstallWithdrawParamCopyWithImpl<$Res>
    implements $InstallWithdrawParamCopyWith<$Res> {
  _$InstallWithdrawParamCopyWithImpl(this._self, this._then);

  final InstallWithdrawParam _self;
  final $Res Function(InstallWithdrawParam) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? withdrawData = null,
  }) {
    return _then(InstallWithdrawParam(
      null == withdrawData
          ? _self.withdrawData
          : withdrawData // ignore: cast_nullable_to_non_nullable
              as WithdrawData,
    ));
  }

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WithdrawDataCopyWith<$Res> get withdrawData {
    return $WithdrawDataCopyWith<$Res>(_self.withdrawData, (value) {
      return _then(_self.copyWith(withdrawData: value));
    });
  }
}

/// @nodoc

class UploadReceiveAmount implements ProfileWithdrawState {
  const UploadReceiveAmount(this.receiveAmount);

  final String? receiveAmount;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadReceiveAmountCopyWith<UploadReceiveAmount> get copyWith =>
      _$UploadReceiveAmountCopyWithImpl<UploadReceiveAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadReceiveAmount &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, receiveAmount);

  @override
  String toString() {
    return 'ProfileWithdrawState.uploadReceiveAmount(receiveAmount: $receiveAmount)';
  }
}

/// @nodoc
abstract mixin class $UploadReceiveAmountCopyWith<$Res>
    implements $ProfileWithdrawStateCopyWith<$Res> {
  factory $UploadReceiveAmountCopyWith(
          UploadReceiveAmount value, $Res Function(UploadReceiveAmount) _then) =
      _$UploadReceiveAmountCopyWithImpl;
  @useResult
  $Res call({String? receiveAmount});
}

/// @nodoc
class _$UploadReceiveAmountCopyWithImpl<$Res>
    implements $UploadReceiveAmountCopyWith<$Res> {
  _$UploadReceiveAmountCopyWithImpl(this._self, this._then);

  final UploadReceiveAmount _self;
  final $Res Function(UploadReceiveAmount) _then;

  /// Create a copy of ProfileWithdrawState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receiveAmount = freezed,
  }) {
    return _then(UploadReceiveAmount(
      freezed == receiveAmount
          ? _self.receiveAmount
          : receiveAmount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
