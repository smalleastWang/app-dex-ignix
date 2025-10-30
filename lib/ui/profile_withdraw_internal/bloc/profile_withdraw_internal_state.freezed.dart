// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [ProfileWithdrawInternalState].
extension ProfileWithdrawInternalStatePatterns on ProfileWithdrawInternalState {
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
    TResult Function(ValidUserId value)? validUserId,
    TResult Function(InvalidUserId value)? invalidUserId,
    TResult Function(ValidAmount value)? validAmount,
    TResult Function(InvalidAmount value)? invalidAmount,
    TResult Function(FormValid value)? formValid,
    TResult Function(Loading value)? loading,
    TResult Function(LoadingFailure value)? loadingFailure,
    TResult Function(TransferSuccess value)? transferSuccess,
    TResult Function(GetWithdrawParam value)? getWithdrawParam,
    TResult Function(UploadReceiveAmount value)? uploadReceiveAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidUserId() when validUserId != null:
        return validUserId(_that);
      case InvalidUserId() when invalidUserId != null:
        return invalidUserId(_that);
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
      case GetWithdrawParam() when getWithdrawParam != null:
        return getWithdrawParam(_that);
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
    required TResult Function(ValidUserId value) validUserId,
    required TResult Function(InvalidUserId value) invalidUserId,
    required TResult Function(ValidAmount value) validAmount,
    required TResult Function(InvalidAmount value) invalidAmount,
    required TResult Function(FormValid value) formValid,
    required TResult Function(Loading value) loading,
    required TResult Function(LoadingFailure value) loadingFailure,
    required TResult Function(TransferSuccess value) transferSuccess,
    required TResult Function(GetWithdrawParam value) getWithdrawParam,
    required TResult Function(UploadReceiveAmount value) uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case ValidUserId():
        return validUserId(_that);
      case InvalidUserId():
        return invalidUserId(_that);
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
      case GetWithdrawParam():
        return getWithdrawParam(_that);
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
    TResult? Function(ValidUserId value)? validUserId,
    TResult? Function(InvalidUserId value)? invalidUserId,
    TResult? Function(ValidAmount value)? validAmount,
    TResult? Function(InvalidAmount value)? invalidAmount,
    TResult? Function(FormValid value)? formValid,
    TResult? Function(Loading value)? loading,
    TResult? Function(LoadingFailure value)? loadingFailure,
    TResult? Function(TransferSuccess value)? transferSuccess,
    TResult? Function(GetWithdrawParam value)? getWithdrawParam,
    TResult? Function(UploadReceiveAmount value)? uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ValidUserId() when validUserId != null:
        return validUserId(_that);
      case InvalidUserId() when invalidUserId != null:
        return invalidUserId(_that);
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
      case GetWithdrawParam() when getWithdrawParam != null:
        return getWithdrawParam(_that);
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
    TResult Function()? validUserId,
    TResult Function(String message)? invalidUserId,
    TResult Function()? validAmount,
    TResult Function(String message)? invalidAmount,
    TResult Function()? formValid,
    TResult Function()? loading,
    TResult Function(String message)? loadingFailure,
    TResult Function()? transferSuccess,
    TResult Function(WithdrawData? withdrawData)? getWithdrawParam,
    TResult Function(String? receiveAmount)? uploadReceiveAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidUserId() when validUserId != null:
        return validUserId();
      case InvalidUserId() when invalidUserId != null:
        return invalidUserId(_that.message);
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
      case GetWithdrawParam() when getWithdrawParam != null:
        return getWithdrawParam(_that.withdrawData);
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
    required TResult Function() validUserId,
    required TResult Function(String message) invalidUserId,
    required TResult Function() validAmount,
    required TResult Function(String message) invalidAmount,
    required TResult Function() formValid,
    required TResult Function() loading,
    required TResult Function(String message) loadingFailure,
    required TResult Function() transferSuccess,
    required TResult Function(WithdrawData? withdrawData) getWithdrawParam,
    required TResult Function(String? receiveAmount) uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case ValidUserId():
        return validUserId();
      case InvalidUserId():
        return invalidUserId(_that.message);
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
      case GetWithdrawParam():
        return getWithdrawParam(_that.withdrawData);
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
    TResult? Function()? validUserId,
    TResult? Function(String message)? invalidUserId,
    TResult? Function()? validAmount,
    TResult? Function(String message)? invalidAmount,
    TResult? Function()? formValid,
    TResult? Function()? loading,
    TResult? Function(String message)? loadingFailure,
    TResult? Function()? transferSuccess,
    TResult? Function(WithdrawData? withdrawData)? getWithdrawParam,
    TResult? Function(String? receiveAmount)? uploadReceiveAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ValidUserId() when validUserId != null:
        return validUserId();
      case InvalidUserId() when invalidUserId != null:
        return invalidUserId(_that.message);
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
      case GetWithdrawParam() when getWithdrawParam != null:
        return getWithdrawParam(_that.withdrawData);
      case UploadReceiveAmount() when uploadReceiveAmount != null:
        return uploadReceiveAmount(_that.receiveAmount);
      case _:
        return null;
    }
  }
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
