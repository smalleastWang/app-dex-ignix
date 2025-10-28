// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_internal_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawInternalState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileWithdrawInternalState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawInternalState()';
  }
}

/// @nodoc
class $ProfileWithdrawInternalStateCopyWith<$Res> {
  $ProfileWithdrawInternalStateCopyWith(ProfileWithdrawInternalState _,
      $Res Function(ProfileWithdrawInternalState) __);
}

/// @nodoc

class Initial implements ProfileWithdrawInternalState {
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
    return 'ProfileWithdrawInternalState.initial()';
  }
}

/// @nodoc

class ValidUserId implements ProfileWithdrawInternalState {
  const ValidUserId();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ValidUserId);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawInternalState.validUserId()';
  }
}

/// @nodoc

class InvalidUserId implements ProfileWithdrawInternalState {
  const InvalidUserId({required this.message});

  final String message;

  /// Create a copy of ProfileWithdrawInternalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvalidUserIdCopyWith<InvalidUserId> get copyWith =>
      _$InvalidUserIdCopyWithImpl<InvalidUserId>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvalidUserId &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProfileWithdrawInternalState.invalidUserId(message: $message)';
  }
}

/// @nodoc
abstract mixin class $InvalidUserIdCopyWith<$Res>
    implements $ProfileWithdrawInternalStateCopyWith<$Res> {
  factory $InvalidUserIdCopyWith(
          InvalidUserId value, $Res Function(InvalidUserId) _then) =
      _$InvalidUserIdCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$InvalidUserIdCopyWithImpl<$Res>
    implements $InvalidUserIdCopyWith<$Res> {
  _$InvalidUserIdCopyWithImpl(this._self, this._then);

  final InvalidUserId _self;
  final $Res Function(InvalidUserId) _then;

  /// Create a copy of ProfileWithdrawInternalState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(InvalidUserId(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ValidAmount implements ProfileWithdrawInternalState {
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
    return 'ProfileWithdrawInternalState.validAmount()';
  }
}

/// @nodoc

class InvalidAmount implements ProfileWithdrawInternalState {
  const InvalidAmount({required this.message});

  final String message;

  /// Create a copy of ProfileWithdrawInternalState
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
    return 'ProfileWithdrawInternalState.invalidAmount(message: $message)';
  }
}

/// @nodoc
abstract mixin class $InvalidAmountCopyWith<$Res>
    implements $ProfileWithdrawInternalStateCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawInternalState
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

class FormValid implements ProfileWithdrawInternalState {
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
    return 'ProfileWithdrawInternalState.formValid()';
  }
}

/// @nodoc

class Loading implements ProfileWithdrawInternalState {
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
    return 'ProfileWithdrawInternalState.loading()';
  }
}

/// @nodoc

class LoadingFailure implements ProfileWithdrawInternalState {
  const LoadingFailure(this.message);

  final String message;

  /// Create a copy of ProfileWithdrawInternalState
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
    return 'ProfileWithdrawInternalState.loadingFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoadingFailureCopyWith<$Res>
    implements $ProfileWithdrawInternalStateCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawInternalState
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

class TransferSuccess implements ProfileWithdrawInternalState {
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
    return 'ProfileWithdrawInternalState.transferSuccess()';
  }
}

/// @nodoc

class GetWithdrawParam implements ProfileWithdrawInternalState {
  const GetWithdrawParam(this.withdrawData);

  final WithdrawData? withdrawData;

  /// Create a copy of ProfileWithdrawInternalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetWithdrawParamCopyWith<GetWithdrawParam> get copyWith =>
      _$GetWithdrawParamCopyWithImpl<GetWithdrawParam>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetWithdrawParam &&
            (identical(other.withdrawData, withdrawData) ||
                other.withdrawData == withdrawData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, withdrawData);

  @override
  String toString() {
    return 'ProfileWithdrawInternalState.getWithdrawParam(withdrawData: $withdrawData)';
  }
}

/// @nodoc
abstract mixin class $GetWithdrawParamCopyWith<$Res>
    implements $ProfileWithdrawInternalStateCopyWith<$Res> {
  factory $GetWithdrawParamCopyWith(
          GetWithdrawParam value, $Res Function(GetWithdrawParam) _then) =
      _$GetWithdrawParamCopyWithImpl;
  @useResult
  $Res call({WithdrawData? withdrawData});

  $WithdrawDataCopyWith<$Res>? get withdrawData;
}

/// @nodoc
class _$GetWithdrawParamCopyWithImpl<$Res>
    implements $GetWithdrawParamCopyWith<$Res> {
  _$GetWithdrawParamCopyWithImpl(this._self, this._then);

  final GetWithdrawParam _self;
  final $Res Function(GetWithdrawParam) _then;

  /// Create a copy of ProfileWithdrawInternalState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? withdrawData = freezed,
  }) {
    return _then(GetWithdrawParam(
      freezed == withdrawData
          ? _self.withdrawData
          : withdrawData // ignore: cast_nullable_to_non_nullable
              as WithdrawData?,
    ));
  }

  /// Create a copy of ProfileWithdrawInternalState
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

class UploadReceiveAmount implements ProfileWithdrawInternalState {
  const UploadReceiveAmount(this.receiveAmount);

  final String? receiveAmount;

  /// Create a copy of ProfileWithdrawInternalState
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
    return 'ProfileWithdrawInternalState.uploadReceiveAmount(receiveAmount: $receiveAmount)';
  }
}

/// @nodoc
abstract mixin class $UploadReceiveAmountCopyWith<$Res>
    implements $ProfileWithdrawInternalStateCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawInternalState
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
