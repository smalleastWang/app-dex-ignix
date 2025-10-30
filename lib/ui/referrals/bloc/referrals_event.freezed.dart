// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referrals_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReferralsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReferralsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent()';
  }
}

/// @nodoc
class $ReferralsEventCopyWith<$Res> {
  $ReferralsEventCopyWith(ReferralsEvent _, $Res Function(ReferralsEvent) __);
}

/// Adds pattern-matching-related methods to [ReferralsEvent].
extension ReferralsEventPatterns on ReferralsEvent {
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
    TResult Function(ReferralsInitial value)? initial,
    TResult Function(GetInviteeList value)? getInviteeList,
    TResult Function(GetRebateHistory value)? getRebateHistory,
    TResult Function(OpenReferralsManagementDashboardWeb value)?
        openReferralsManagementDashboardWeb,
    TResult Function(InitialReferralCode value)? initialReferralCode,
    TResult Function(ValidateReferralCode value)? validateReferralCode,
    TResult Function(SetReferralCode value)? setReferralCode,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial() when initial != null:
        return initial(_that);
      case GetInviteeList() when getInviteeList != null:
        return getInviteeList(_that);
      case GetRebateHistory() when getRebateHistory != null:
        return getRebateHistory(_that);
      case OpenReferralsManagementDashboardWeb()
          when openReferralsManagementDashboardWeb != null:
        return openReferralsManagementDashboardWeb(_that);
      case InitialReferralCode() when initialReferralCode != null:
        return initialReferralCode(_that);
      case ValidateReferralCode() when validateReferralCode != null:
        return validateReferralCode(_that);
      case SetReferralCode() when setReferralCode != null:
        return setReferralCode(_that);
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
    required TResult Function(ReferralsInitial value) initial,
    required TResult Function(GetInviteeList value) getInviteeList,
    required TResult Function(GetRebateHistory value) getRebateHistory,
    required TResult Function(OpenReferralsManagementDashboardWeb value)
        openReferralsManagementDashboardWeb,
    required TResult Function(InitialReferralCode value) initialReferralCode,
    required TResult Function(ValidateReferralCode value) validateReferralCode,
    required TResult Function(SetReferralCode value) setReferralCode,
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial():
        return initial(_that);
      case GetInviteeList():
        return getInviteeList(_that);
      case GetRebateHistory():
        return getRebateHistory(_that);
      case OpenReferralsManagementDashboardWeb():
        return openReferralsManagementDashboardWeb(_that);
      case InitialReferralCode():
        return initialReferralCode(_that);
      case ValidateReferralCode():
        return validateReferralCode(_that);
      case SetReferralCode():
        return setReferralCode(_that);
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
    TResult? Function(ReferralsInitial value)? initial,
    TResult? Function(GetInviteeList value)? getInviteeList,
    TResult? Function(GetRebateHistory value)? getRebateHistory,
    TResult? Function(OpenReferralsManagementDashboardWeb value)?
        openReferralsManagementDashboardWeb,
    TResult? Function(InitialReferralCode value)? initialReferralCode,
    TResult? Function(ValidateReferralCode value)? validateReferralCode,
    TResult? Function(SetReferralCode value)? setReferralCode,
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial() when initial != null:
        return initial(_that);
      case GetInviteeList() when getInviteeList != null:
        return getInviteeList(_that);
      case GetRebateHistory() when getRebateHistory != null:
        return getRebateHistory(_that);
      case OpenReferralsManagementDashboardWeb()
          when openReferralsManagementDashboardWeb != null:
        return openReferralsManagementDashboardWeb(_that);
      case InitialReferralCode() when initialReferralCode != null:
        return initialReferralCode(_that);
      case ValidateReferralCode() when validateReferralCode != null:
        return validateReferralCode(_that);
      case SetReferralCode() when setReferralCode != null:
        return setReferralCode(_that);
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
    TResult Function()? getInviteeList,
    TResult Function()? getRebateHistory,
    TResult Function()? openReferralsManagementDashboardWeb,
    TResult Function()? initialReferralCode,
    TResult Function(String referralCode, String emptyReferralCodeMessage,
            String invalidReferralCodeMessage)?
        validateReferralCode,
    TResult Function(String code, BuildContext context)? setReferralCode,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial() when initial != null:
        return initial();
      case GetInviteeList() when getInviteeList != null:
        return getInviteeList();
      case GetRebateHistory() when getRebateHistory != null:
        return getRebateHistory();
      case OpenReferralsManagementDashboardWeb()
          when openReferralsManagementDashboardWeb != null:
        return openReferralsManagementDashboardWeb();
      case InitialReferralCode() when initialReferralCode != null:
        return initialReferralCode();
      case ValidateReferralCode() when validateReferralCode != null:
        return validateReferralCode(_that.referralCode,
            _that.emptyReferralCodeMessage, _that.invalidReferralCodeMessage);
      case SetReferralCode() when setReferralCode != null:
        return setReferralCode(_that.code, _that.context);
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
    required TResult Function() getInviteeList,
    required TResult Function() getRebateHistory,
    required TResult Function() openReferralsManagementDashboardWeb,
    required TResult Function() initialReferralCode,
    required TResult Function(String referralCode,
            String emptyReferralCodeMessage, String invalidReferralCodeMessage)
        validateReferralCode,
    required TResult Function(String code, BuildContext context)
        setReferralCode,
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial():
        return initial();
      case GetInviteeList():
        return getInviteeList();
      case GetRebateHistory():
        return getRebateHistory();
      case OpenReferralsManagementDashboardWeb():
        return openReferralsManagementDashboardWeb();
      case InitialReferralCode():
        return initialReferralCode();
      case ValidateReferralCode():
        return validateReferralCode(_that.referralCode,
            _that.emptyReferralCodeMessage, _that.invalidReferralCodeMessage);
      case SetReferralCode():
        return setReferralCode(_that.code, _that.context);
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
    TResult? Function()? getInviteeList,
    TResult? Function()? getRebateHistory,
    TResult? Function()? openReferralsManagementDashboardWeb,
    TResult? Function()? initialReferralCode,
    TResult? Function(String referralCode, String emptyReferralCodeMessage,
            String invalidReferralCodeMessage)?
        validateReferralCode,
    TResult? Function(String code, BuildContext context)? setReferralCode,
  }) {
    final _that = this;
    switch (_that) {
      case ReferralsInitial() when initial != null:
        return initial();
      case GetInviteeList() when getInviteeList != null:
        return getInviteeList();
      case GetRebateHistory() when getRebateHistory != null:
        return getRebateHistory();
      case OpenReferralsManagementDashboardWeb()
          when openReferralsManagementDashboardWeb != null:
        return openReferralsManagementDashboardWeb();
      case InitialReferralCode() when initialReferralCode != null:
        return initialReferralCode();
      case ValidateReferralCode() when validateReferralCode != null:
        return validateReferralCode(_that.referralCode,
            _that.emptyReferralCodeMessage, _that.invalidReferralCodeMessage);
      case SetReferralCode() when setReferralCode != null:
        return setReferralCode(_that.code, _that.context);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ReferralsInitial implements ReferralsEvent {
  const ReferralsInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReferralsInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent.initial()';
  }
}

/// @nodoc

class GetInviteeList implements ReferralsEvent {
  const GetInviteeList();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetInviteeList);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent.getInviteeList()';
  }
}

/// @nodoc

class GetRebateHistory implements ReferralsEvent {
  const GetRebateHistory();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetRebateHistory);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent.getRebateHistory()';
  }
}

/// @nodoc

class OpenReferralsManagementDashboardWeb implements ReferralsEvent {
  const OpenReferralsManagementDashboardWeb();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OpenReferralsManagementDashboardWeb);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent.openReferralsManagementDashboardWeb()';
  }
}

/// @nodoc

class InitialReferralCode implements ReferralsEvent {
  const InitialReferralCode();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InitialReferralCode);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReferralsEvent.initialReferralCode()';
  }
}

/// @nodoc

class ValidateReferralCode implements ReferralsEvent {
  const ValidateReferralCode(
      {required this.referralCode,
      required this.emptyReferralCodeMessage,
      required this.invalidReferralCodeMessage});

  final String referralCode;
  final String emptyReferralCodeMessage;
  final String invalidReferralCodeMessage;

  /// Create a copy of ReferralsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateReferralCodeCopyWith<ValidateReferralCode> get copyWith =>
      _$ValidateReferralCodeCopyWithImpl<ValidateReferralCode>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateReferralCode &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(
                    other.emptyReferralCodeMessage, emptyReferralCodeMessage) ||
                other.emptyReferralCodeMessage == emptyReferralCodeMessage) &&
            (identical(other.invalidReferralCodeMessage,
                    invalidReferralCodeMessage) ||
                other.invalidReferralCodeMessage ==
                    invalidReferralCodeMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, referralCode,
      emptyReferralCodeMessage, invalidReferralCodeMessage);

  @override
  String toString() {
    return 'ReferralsEvent.validateReferralCode(referralCode: $referralCode, emptyReferralCodeMessage: $emptyReferralCodeMessage, invalidReferralCodeMessage: $invalidReferralCodeMessage)';
  }
}

/// @nodoc
abstract mixin class $ValidateReferralCodeCopyWith<$Res>
    implements $ReferralsEventCopyWith<$Res> {
  factory $ValidateReferralCodeCopyWith(ValidateReferralCode value,
          $Res Function(ValidateReferralCode) _then) =
      _$ValidateReferralCodeCopyWithImpl;
  @useResult
  $Res call(
      {String referralCode,
      String emptyReferralCodeMessage,
      String invalidReferralCodeMessage});
}

/// @nodoc
class _$ValidateReferralCodeCopyWithImpl<$Res>
    implements $ValidateReferralCodeCopyWith<$Res> {
  _$ValidateReferralCodeCopyWithImpl(this._self, this._then);

  final ValidateReferralCode _self;
  final $Res Function(ValidateReferralCode) _then;

  /// Create a copy of ReferralsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? referralCode = null,
    Object? emptyReferralCodeMessage = null,
    Object? invalidReferralCodeMessage = null,
  }) {
    return _then(ValidateReferralCode(
      referralCode: null == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String,
      emptyReferralCodeMessage: null == emptyReferralCodeMessage
          ? _self.emptyReferralCodeMessage
          : emptyReferralCodeMessage // ignore: cast_nullable_to_non_nullable
              as String,
      invalidReferralCodeMessage: null == invalidReferralCodeMessage
          ? _self.invalidReferralCodeMessage
          : invalidReferralCodeMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SetReferralCode implements ReferralsEvent {
  const SetReferralCode({required this.code, required this.context});

  final String code;
  final BuildContext context;

  /// Create a copy of ReferralsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetReferralCodeCopyWith<SetReferralCode> get copyWith =>
      _$SetReferralCodeCopyWithImpl<SetReferralCode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetReferralCode &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, context);

  @override
  String toString() {
    return 'ReferralsEvent.setReferralCode(code: $code, context: $context)';
  }
}

/// @nodoc
abstract mixin class $SetReferralCodeCopyWith<$Res>
    implements $ReferralsEventCopyWith<$Res> {
  factory $SetReferralCodeCopyWith(
          SetReferralCode value, $Res Function(SetReferralCode) _then) =
      _$SetReferralCodeCopyWithImpl;
  @useResult
  $Res call({String code, BuildContext context});
}

/// @nodoc
class _$SetReferralCodeCopyWithImpl<$Res>
    implements $SetReferralCodeCopyWith<$Res> {
  _$SetReferralCodeCopyWithImpl(this._self, this._then);

  final SetReferralCode _self;
  final $Res Function(SetReferralCode) _then;

  /// Create a copy of ReferralsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
    Object? context = null,
  }) {
    return _then(SetReferralCode(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
    ));
  }
}

// dart format on
