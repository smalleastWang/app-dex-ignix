// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_internal_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawInternalEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileWithdrawInternalEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawInternalEvent()';
  }
}

/// @nodoc
class $ProfileWithdrawInternalEventCopyWith<$Res> {
  $ProfileWithdrawInternalEventCopyWith(ProfileWithdrawInternalEvent _,
      $Res Function(ProfileWithdrawInternalEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileWithdrawInternalEvent].
extension ProfileWithdrawInternalEventPatterns on ProfileWithdrawInternalEvent {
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
    TResult Function(ValidateUserId value)? validateUserId,
    TResult Function(ValidateAmount value)? validateAmount,
    TResult Function(Transfer value)? transfer,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ValidateUserId() when validateUserId != null:
        return validateUserId(_that);
      case ValidateAmount() when validateAmount != null:
        return validateAmount(_that);
      case Transfer() when transfer != null:
        return transfer(_that);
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
    required TResult Function(ValidateUserId value) validateUserId,
    required TResult Function(ValidateAmount value) validateAmount,
    required TResult Function(Transfer value) transfer,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case ValidateUserId():
        return validateUserId(_that);
      case ValidateAmount():
        return validateAmount(_that);
      case Transfer():
        return transfer(_that);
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
    TResult? Function(ValidateUserId value)? validateUserId,
    TResult? Function(ValidateAmount value)? validateAmount,
    TResult? Function(Transfer value)? transfer,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ValidateUserId() when validateUserId != null:
        return validateUserId(_that);
      case ValidateAmount() when validateAmount != null:
        return validateAmount(_that);
      case Transfer() when transfer != null:
        return transfer(_that);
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
    TResult Function(String userId, String emptyUserIdMessage,
            String invalidUserIdMessage)?
        validateUserId,
    TResult Function(String amount, String emptyAmountMessage,
            String invalidAmountMessage)?
        validateAmount,
    TResult Function(String accountId, String coinCode, String amount,
            String toAccountId)?
        transfer,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.coinCode);
      case ValidateUserId() when validateUserId != null:
        return validateUserId(
            _that.userId, _that.emptyUserIdMessage, _that.invalidUserIdMessage);
      case ValidateAmount() when validateAmount != null:
        return validateAmount(
            _that.amount, _that.emptyAmountMessage, _that.invalidAmountMessage);
      case Transfer() when transfer != null:
        return transfer(
            _that.accountId, _that.coinCode, _that.amount, _that.toAccountId);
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
    required TResult Function(String userId, String emptyUserIdMessage,
            String invalidUserIdMessage)
        validateUserId,
    required TResult Function(String amount, String emptyAmountMessage,
            String invalidAmountMessage)
        validateAmount,
    required TResult Function(String accountId, String coinCode, String amount,
            String toAccountId)
        transfer,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.coinCode);
      case ValidateUserId():
        return validateUserId(
            _that.userId, _that.emptyUserIdMessage, _that.invalidUserIdMessage);
      case ValidateAmount():
        return validateAmount(
            _that.amount, _that.emptyAmountMessage, _that.invalidAmountMessage);
      case Transfer():
        return transfer(
            _that.accountId, _that.coinCode, _that.amount, _that.toAccountId);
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
    TResult? Function(String userId, String emptyUserIdMessage,
            String invalidUserIdMessage)?
        validateUserId,
    TResult? Function(String amount, String emptyAmountMessage,
            String invalidAmountMessage)?
        validateAmount,
    TResult? Function(String accountId, String coinCode, String amount,
            String toAccountId)?
        transfer,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.coinCode);
      case ValidateUserId() when validateUserId != null:
        return validateUserId(
            _that.userId, _that.emptyUserIdMessage, _that.invalidUserIdMessage);
      case ValidateAmount() when validateAmount != null:
        return validateAmount(
            _that.amount, _that.emptyAmountMessage, _that.invalidAmountMessage);
      case Transfer() when transfer != null:
        return transfer(
            _that.accountId, _that.coinCode, _that.amount, _that.toAccountId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements ProfileWithdrawInternalEvent {
  const Initialize({required this.coinCode});

  final String coinCode;

  /// Create a copy of ProfileWithdrawInternalEvent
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
    return 'ProfileWithdrawInternalEvent.initialize(coinCode: $coinCode)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $ProfileWithdrawInternalEventCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawInternalEvent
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

class ValidateUserId implements ProfileWithdrawInternalEvent {
  const ValidateUserId(
      {required this.userId,
      required this.emptyUserIdMessage,
      required this.invalidUserIdMessage});

  final String userId;
  final String emptyUserIdMessage;
  final String invalidUserIdMessage;

  /// Create a copy of ProfileWithdrawInternalEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateUserIdCopyWith<ValidateUserId> get copyWith =>
      _$ValidateUserIdCopyWithImpl<ValidateUserId>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateUserId &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.emptyUserIdMessage, emptyUserIdMessage) ||
                other.emptyUserIdMessage == emptyUserIdMessage) &&
            (identical(other.invalidUserIdMessage, invalidUserIdMessage) ||
                other.invalidUserIdMessage == invalidUserIdMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, userId, emptyUserIdMessage, invalidUserIdMessage);

  @override
  String toString() {
    return 'ProfileWithdrawInternalEvent.validateUserId(userId: $userId, emptyUserIdMessage: $emptyUserIdMessage, invalidUserIdMessage: $invalidUserIdMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateUserIdCopyWith<$Res>
    implements $ProfileWithdrawInternalEventCopyWith<$Res> {
  factory $ValidateUserIdCopyWith(
          ValidateUserId value, $Res Function(ValidateUserId) _then) =
      _$ValidateUserIdCopyWithImpl;
  @useResult
  $Res call(
      {String userId, String emptyUserIdMessage, String invalidUserIdMessage});
}

/// @nodoc
class _$ValidateUserIdCopyWithImpl<$Res>
    implements $ValidateUserIdCopyWith<$Res> {
  _$ValidateUserIdCopyWithImpl(this._self, this._then);

  final ValidateUserId _self;
  final $Res Function(ValidateUserId) _then;

  /// Create a copy of ProfileWithdrawInternalEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? emptyUserIdMessage = null,
    Object? invalidUserIdMessage = null,
  }) {
    return _then(ValidateUserId(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      emptyUserIdMessage: null == emptyUserIdMessage
          ? _self.emptyUserIdMessage
          : emptyUserIdMessage // ignore: cast_nullable_to_non_nullable
              as String,
      invalidUserIdMessage: null == invalidUserIdMessage
          ? _self.invalidUserIdMessage
          : invalidUserIdMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ValidateAmount implements ProfileWithdrawInternalEvent {
  const ValidateAmount(
      {required this.amount,
      required this.emptyAmountMessage,
      required this.invalidAmountMessage});

  final String amount;
  final String emptyAmountMessage;
  final String invalidAmountMessage;

  /// Create a copy of ProfileWithdrawInternalEvent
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
    return 'ProfileWithdrawInternalEvent.validateAmount(amount: $amount, emptyAmountMessage: $emptyAmountMessage, invalidAmountMessage: $invalidAmountMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateAmountCopyWith<$Res>
    implements $ProfileWithdrawInternalEventCopyWith<$Res> {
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

  /// Create a copy of ProfileWithdrawInternalEvent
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

class Transfer implements ProfileWithdrawInternalEvent {
  const Transfer(
      {required this.accountId,
      required this.coinCode,
      required this.amount,
      required this.toAccountId});

  final String accountId;
  final String coinCode;
  final String amount;
  final String toAccountId;

  /// Create a copy of ProfileWithdrawInternalEvent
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
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, accountId, coinCode, amount, toAccountId);

  @override
  String toString() {
    return 'ProfileWithdrawInternalEvent.transfer(accountId: $accountId, coinCode: $coinCode, amount: $amount, toAccountId: $toAccountId)';
  }
}

/// @nodoc
abstract mixin class $TransferCopyWith<$Res>
    implements $ProfileWithdrawInternalEventCopyWith<$Res> {
  factory $TransferCopyWith(Transfer value, $Res Function(Transfer) _then) =
      _$TransferCopyWithImpl;
  @useResult
  $Res call(
      {String accountId, String coinCode, String amount, String toAccountId});
}

/// @nodoc
class _$TransferCopyWithImpl<$Res> implements $TransferCopyWith<$Res> {
  _$TransferCopyWithImpl(this._self, this._then);

  final Transfer _self;
  final $Res Function(Transfer) _then;

  /// Create a copy of ProfileWithdrawInternalEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = null,
    Object? coinCode = null,
    Object? amount = null,
    Object? toAccountId = null,
  }) {
    return _then(Transfer(
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      coinCode: null == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      toAccountId: null == toAccountId
          ? _self.toAccountId
          : toAccountId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
