// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_rank_rebate_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicRankRebateItem {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'referral_level')
  int? get referralLevel;
  @JsonKey(name: 'referral_num')
  int? get referralNum;
  @JsonKey(name: 'referral_rebate')
  String? get referralRebate;
  @JsonKey(name: 'user_name')
  String? get userName;

  /// Create a copy of PublicRankRebateItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicRankRebateItemCopyWith<PublicRankRebateItem> get copyWith =>
      _$PublicRankRebateItemCopyWithImpl<PublicRankRebateItem>(
          this as PublicRankRebateItem, _$identity);

  /// Serializes this PublicRankRebateItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicRankRebateItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralLevel, referralLevel) ||
                other.referralLevel == referralLevel) &&
            (identical(other.referralNum, referralNum) ||
                other.referralNum == referralNum) &&
            (identical(other.referralRebate, referralRebate) ||
                other.referralRebate == referralRebate) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, referralLevel,
      referralNum, referralRebate, userName);

  @override
  String toString() {
    return 'PublicRankRebateItem(accountId: $accountId, referralLevel: $referralLevel, referralNum: $referralNum, referralRebate: $referralRebate, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class $PublicRankRebateItemCopyWith<$Res> {
  factory $PublicRankRebateItemCopyWith(PublicRankRebateItem value,
          $Res Function(PublicRankRebateItem) _then) =
      _$PublicRankRebateItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_level') int? referralLevel,
      @JsonKey(name: 'referral_num') int? referralNum,
      @JsonKey(name: 'referral_rebate') String? referralRebate,
      @JsonKey(name: 'user_name') String? userName});
}

/// @nodoc
class _$PublicRankRebateItemCopyWithImpl<$Res>
    implements $PublicRankRebateItemCopyWith<$Res> {
  _$PublicRankRebateItemCopyWithImpl(this._self, this._then);

  final PublicRankRebateItem _self;
  final $Res Function(PublicRankRebateItem) _then;

  /// Create a copy of PublicRankRebateItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? referralLevel = freezed,
    Object? referralNum = freezed,
    Object? referralRebate = freezed,
    Object? userName = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      referralLevel: freezed == referralLevel
          ? _self.referralLevel
          : referralLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      referralNum: freezed == referralNum
          ? _self.referralNum
          : referralNum // ignore: cast_nullable_to_non_nullable
              as int?,
      referralRebate: freezed == referralRebate
          ? _self.referralRebate
          : referralRebate // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _PublicRankRebateItem implements PublicRankRebateItem {
  const _PublicRankRebateItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'referral_level') this.referralLevel,
      @JsonKey(name: 'referral_num') this.referralNum,
      @JsonKey(name: 'referral_rebate') this.referralRebate,
      @JsonKey(name: 'user_name') this.userName});
  factory _PublicRankRebateItem.fromJson(Map<String, dynamic> json) =>
      _$PublicRankRebateItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'referral_level')
  final int? referralLevel;
  @override
  @JsonKey(name: 'referral_num')
  final int? referralNum;
  @override
  @JsonKey(name: 'referral_rebate')
  final String? referralRebate;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;

  /// Create a copy of PublicRankRebateItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicRankRebateItemCopyWith<_PublicRankRebateItem> get copyWith =>
      __$PublicRankRebateItemCopyWithImpl<_PublicRankRebateItem>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PublicRankRebateItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicRankRebateItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralLevel, referralLevel) ||
                other.referralLevel == referralLevel) &&
            (identical(other.referralNum, referralNum) ||
                other.referralNum == referralNum) &&
            (identical(other.referralRebate, referralRebate) ||
                other.referralRebate == referralRebate) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, referralLevel,
      referralNum, referralRebate, userName);

  @override
  String toString() {
    return 'PublicRankRebateItem(accountId: $accountId, referralLevel: $referralLevel, referralNum: $referralNum, referralRebate: $referralRebate, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class _$PublicRankRebateItemCopyWith<$Res>
    implements $PublicRankRebateItemCopyWith<$Res> {
  factory _$PublicRankRebateItemCopyWith(_PublicRankRebateItem value,
          $Res Function(_PublicRankRebateItem) _then) =
      __$PublicRankRebateItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_level') int? referralLevel,
      @JsonKey(name: 'referral_num') int? referralNum,
      @JsonKey(name: 'referral_rebate') String? referralRebate,
      @JsonKey(name: 'user_name') String? userName});
}

/// @nodoc
class __$PublicRankRebateItemCopyWithImpl<$Res>
    implements _$PublicRankRebateItemCopyWith<$Res> {
  __$PublicRankRebateItemCopyWithImpl(this._self, this._then);

  final _PublicRankRebateItem _self;
  final $Res Function(_PublicRankRebateItem) _then;

  /// Create a copy of PublicRankRebateItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? referralLevel = freezed,
    Object? referralNum = freezed,
    Object? referralRebate = freezed,
    Object? userName = freezed,
  }) {
    return _then(_PublicRankRebateItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      referralLevel: freezed == referralLevel
          ? _self.referralLevel
          : referralLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      referralNum: freezed == referralNum
          ? _self.referralNum
          : referralNum // ignore: cast_nullable_to_non_nullable
              as int?,
      referralRebate: freezed == referralRebate
          ? _self.referralRebate
          : referralRebate // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
