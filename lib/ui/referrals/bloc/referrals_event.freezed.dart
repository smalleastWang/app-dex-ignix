// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
