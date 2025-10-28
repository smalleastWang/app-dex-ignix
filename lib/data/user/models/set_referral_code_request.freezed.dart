// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_referral_code_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SetReferralCodeRequest {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'referral_code')
  String? get referralCode;

  /// Create a copy of SetReferralCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetReferralCodeRequestCopyWith<SetReferralCodeRequest> get copyWith =>
      _$SetReferralCodeRequestCopyWithImpl<SetReferralCodeRequest>(
          this as SetReferralCodeRequest, _$identity);

  /// Serializes this SetReferralCodeRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetReferralCodeRequest &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, referralCode);

  @override
  String toString() {
    return 'SetReferralCodeRequest(accountId: $accountId, referralCode: $referralCode)';
  }
}

/// @nodoc
abstract mixin class $SetReferralCodeRequestCopyWith<$Res> {
  factory $SetReferralCodeRequestCopyWith(SetReferralCodeRequest value,
          $Res Function(SetReferralCodeRequest) _then) =
      _$SetReferralCodeRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_code') String? referralCode});
}

/// @nodoc
class _$SetReferralCodeRequestCopyWithImpl<$Res>
    implements $SetReferralCodeRequestCopyWith<$Res> {
  _$SetReferralCodeRequestCopyWithImpl(this._self, this._then);

  final SetReferralCodeRequest _self;
  final $Res Function(SetReferralCodeRequest) _then;

  /// Create a copy of SetReferralCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? referralCode = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SetReferralCodeRequest implements SetReferralCodeRequest {
  const _SetReferralCodeRequest(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'referral_code') this.referralCode});
  factory _SetReferralCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$SetReferralCodeRequestFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'referral_code')
  final String? referralCode;

  /// Create a copy of SetReferralCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SetReferralCodeRequestCopyWith<_SetReferralCodeRequest> get copyWith =>
      __$SetReferralCodeRequestCopyWithImpl<_SetReferralCodeRequest>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SetReferralCodeRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SetReferralCodeRequest &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, referralCode);

  @override
  String toString() {
    return 'SetReferralCodeRequest(accountId: $accountId, referralCode: $referralCode)';
  }
}

/// @nodoc
abstract mixin class _$SetReferralCodeRequestCopyWith<$Res>
    implements $SetReferralCodeRequestCopyWith<$Res> {
  factory _$SetReferralCodeRequestCopyWith(_SetReferralCodeRequest value,
          $Res Function(_SetReferralCodeRequest) _then) =
      __$SetReferralCodeRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_code') String? referralCode});
}

/// @nodoc
class __$SetReferralCodeRequestCopyWithImpl<$Res>
    implements _$SetReferralCodeRequestCopyWith<$Res> {
  __$SetReferralCodeRequestCopyWithImpl(this._self, this._then);

  final _SetReferralCodeRequest _self;
  final $Res Function(_SetReferralCodeRequest) _then;

  /// Create a copy of SetReferralCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? referralCode = freezed,
  }) {
    return _then(_SetReferralCodeRequest(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
