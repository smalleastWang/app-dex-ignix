// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rebate_info_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RebateInfoItem {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'referral_code')
  String? get referralCode;
  @JsonKey(name: 'referrer_id')
  String? get referrerId;
  @JsonKey(name: 'rebate_agent_level')
  int? get rebateAgentLevel;
  @JsonKey(name: 'rebate_agent_0')
  bool? get rebateAgent0;
  @JsonKey(name: 'traders_referred')
  int? get tradersReferred;
  @JsonKey(name: 'my_teams')
  int? get myTeams;
  @JsonKey(name: 'total_earning')
  String? get totalEarning;
  @JsonKey(name: 'my_pool_tvl')
  String? get myPoolTvl;
  @JsonKey(name: 'split_rate')
  String? get splitRate;
  @JsonKey(name: 'split_amount')
  String? get splitAmount;
  @JsonKey(name: 'rebate_rate_flat')
  String? get rebateRateFlat;
  @JsonKey(name: 'rebate_rate_share')
  String? get rebateRateShare;
  @JsonKey(name: 'total_deposit')
  String? get totalDeposit;
  @JsonKey(name: 'total_flat_fee')
  String? get totalFlatFee;
  @JsonKey(name: 'total_volume_flat')
  String? get totalVolumeFlat;
  @JsonKey(name: 'total_volume_share')
  String? get totalVolumeShare;
  @JsonKey(name: 'total_profit_share')
  String? get totalProfitShare;
  @JsonKey(name: 'total_rebate_flat')
  String? get totalRebateFlat;
  @JsonKey(name: 'total_rebate_share')
  String? get totalRebateShare;
  @JsonKey(name: 'referral_data')
  ReferralData? get referralData;

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RebateInfoItemCopyWith<RebateInfoItem> get copyWith =>
      _$RebateInfoItemCopyWithImpl<RebateInfoItem>(
          this as RebateInfoItem, _$identity);

  /// Serializes this RebateInfoItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RebateInfoItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.referrerId, referrerId) ||
                other.referrerId == referrerId) &&
            (identical(other.rebateAgentLevel, rebateAgentLevel) ||
                other.rebateAgentLevel == rebateAgentLevel) &&
            (identical(other.rebateAgent0, rebateAgent0) ||
                other.rebateAgent0 == rebateAgent0) &&
            (identical(other.tradersReferred, tradersReferred) ||
                other.tradersReferred == tradersReferred) &&
            (identical(other.myTeams, myTeams) || other.myTeams == myTeams) &&
            (identical(other.totalEarning, totalEarning) ||
                other.totalEarning == totalEarning) &&
            (identical(other.myPoolTvl, myPoolTvl) ||
                other.myPoolTvl == myPoolTvl) &&
            (identical(other.splitRate, splitRate) ||
                other.splitRate == splitRate) &&
            (identical(other.splitAmount, splitAmount) ||
                other.splitAmount == splitAmount) &&
            (identical(other.rebateRateFlat, rebateRateFlat) ||
                other.rebateRateFlat == rebateRateFlat) &&
            (identical(other.rebateRateShare, rebateRateShare) ||
                other.rebateRateShare == rebateRateShare) &&
            (identical(other.totalDeposit, totalDeposit) ||
                other.totalDeposit == totalDeposit) &&
            (identical(other.totalFlatFee, totalFlatFee) ||
                other.totalFlatFee == totalFlatFee) &&
            (identical(other.totalVolumeFlat, totalVolumeFlat) ||
                other.totalVolumeFlat == totalVolumeFlat) &&
            (identical(other.totalVolumeShare, totalVolumeShare) ||
                other.totalVolumeShare == totalVolumeShare) &&
            (identical(other.totalProfitShare, totalProfitShare) ||
                other.totalProfitShare == totalProfitShare) &&
            (identical(other.totalRebateFlat, totalRebateFlat) ||
                other.totalRebateFlat == totalRebateFlat) &&
            (identical(other.totalRebateShare, totalRebateShare) ||
                other.totalRebateShare == totalRebateShare) &&
            (identical(other.referralData, referralData) ||
                other.referralData == referralData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        accountId,
        referralCode,
        referrerId,
        rebateAgentLevel,
        rebateAgent0,
        tradersReferred,
        myTeams,
        totalEarning,
        myPoolTvl,
        splitRate,
        splitAmount,
        rebateRateFlat,
        rebateRateShare,
        totalDeposit,
        totalFlatFee,
        totalVolumeFlat,
        totalVolumeShare,
        totalProfitShare,
        totalRebateFlat,
        totalRebateShare,
        referralData
      ]);

  @override
  String toString() {
    return 'RebateInfoItem(accountId: $accountId, referralCode: $referralCode, referrerId: $referrerId, rebateAgentLevel: $rebateAgentLevel, rebateAgent0: $rebateAgent0, tradersReferred: $tradersReferred, myTeams: $myTeams, totalEarning: $totalEarning, myPoolTvl: $myPoolTvl, splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare, referralData: $referralData)';
  }
}

/// @nodoc
abstract mixin class $RebateInfoItemCopyWith<$Res> {
  factory $RebateInfoItemCopyWith(
          RebateInfoItem value, $Res Function(RebateInfoItem) _then) =
      _$RebateInfoItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'referrer_id') String? referrerId,
      @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
      @JsonKey(name: 'traders_referred') int? tradersReferred,
      @JsonKey(name: 'my_teams') int? myTeams,
      @JsonKey(name: 'total_earning') String? totalEarning,
      @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
      @JsonKey(name: 'split_rate') String? splitRate,
      @JsonKey(name: 'split_amount') String? splitAmount,
      @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
      @JsonKey(name: 'total_deposit') String? totalDeposit,
      @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
      @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
      @JsonKey(name: 'total_profit_share') String? totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
      @JsonKey(name: 'referral_data') ReferralData? referralData});

  $ReferralDataCopyWith<$Res>? get referralData;
}

/// @nodoc
class _$RebateInfoItemCopyWithImpl<$Res>
    implements $RebateInfoItemCopyWith<$Res> {
  _$RebateInfoItemCopyWithImpl(this._self, this._then);

  final RebateInfoItem _self;
  final $Res Function(RebateInfoItem) _then;

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? referralCode = freezed,
    Object? referrerId = freezed,
    Object? rebateAgentLevel = freezed,
    Object? rebateAgent0 = freezed,
    Object? tradersReferred = freezed,
    Object? myTeams = freezed,
    Object? totalEarning = freezed,
    Object? myPoolTvl = freezed,
    Object? splitRate = freezed,
    Object? splitAmount = freezed,
    Object? rebateRateFlat = freezed,
    Object? rebateRateShare = freezed,
    Object? totalDeposit = freezed,
    Object? totalFlatFee = freezed,
    Object? totalVolumeFlat = freezed,
    Object? totalVolumeShare = freezed,
    Object? totalProfitShare = freezed,
    Object? totalRebateFlat = freezed,
    Object? totalRebateShare = freezed,
    Object? referralData = freezed,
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
      referrerId: freezed == referrerId
          ? _self.referrerId
          : referrerId // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateAgentLevel: freezed == rebateAgentLevel
          ? _self.rebateAgentLevel
          : rebateAgentLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateAgent0: freezed == rebateAgent0
          ? _self.rebateAgent0
          : rebateAgent0 // ignore: cast_nullable_to_non_nullable
              as bool?,
      tradersReferred: freezed == tradersReferred
          ? _self.tradersReferred
          : tradersReferred // ignore: cast_nullable_to_non_nullable
              as int?,
      myTeams: freezed == myTeams
          ? _self.myTeams
          : myTeams // ignore: cast_nullable_to_non_nullable
              as int?,
      totalEarning: freezed == totalEarning
          ? _self.totalEarning
          : totalEarning // ignore: cast_nullable_to_non_nullable
              as String?,
      myPoolTvl: freezed == myPoolTvl
          ? _self.myPoolTvl
          : myPoolTvl // ignore: cast_nullable_to_non_nullable
              as String?,
      splitRate: freezed == splitRate
          ? _self.splitRate
          : splitRate // ignore: cast_nullable_to_non_nullable
              as String?,
      splitAmount: freezed == splitAmount
          ? _self.splitAmount
          : splitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateFlat: freezed == rebateRateFlat
          ? _self.rebateRateFlat
          : rebateRateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateShare: freezed == rebateRateShare
          ? _self.rebateRateShare
          : rebateRateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalDeposit: freezed == totalDeposit
          ? _self.totalDeposit
          : totalDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFlatFee: freezed == totalFlatFee
          ? _self.totalFlatFee
          : totalFlatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeFlat: freezed == totalVolumeFlat
          ? _self.totalVolumeFlat
          : totalVolumeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeShare: freezed == totalVolumeShare
          ? _self.totalVolumeShare
          : totalVolumeShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfitShare: freezed == totalProfitShare
          ? _self.totalProfitShare
          : totalProfitShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateFlat: freezed == totalRebateFlat
          ? _self.totalRebateFlat
          : totalRebateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateShare: freezed == totalRebateShare
          ? _self.totalRebateShare
          : totalRebateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      referralData: freezed == referralData
          ? _self.referralData
          : referralData // ignore: cast_nullable_to_non_nullable
              as ReferralData?,
    ));
  }

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReferralDataCopyWith<$Res>? get referralData {
    if (_self.referralData == null) {
      return null;
    }

    return $ReferralDataCopyWith<$Res>(_self.referralData!, (value) {
      return _then(_self.copyWith(referralData: value));
    });
  }
}

/// Adds pattern-matching-related methods to [RebateInfoItem].
extension RebateInfoItemPatterns on RebateInfoItem {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RebateInfoItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_RebateInfoItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RebateInfoItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'referrer_id') String? referrerId,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'traders_referred') int? tradersReferred,
            @JsonKey(name: 'my_teams') int? myTeams,
            @JsonKey(name: 'total_earning') String? totalEarning,
            @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
            @JsonKey(name: 'referral_data') ReferralData? referralData)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(
            _that.accountId,
            _that.referralCode,
            _that.referrerId,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.tradersReferred,
            _that.myTeams,
            _that.totalEarning,
            _that.myPoolTvl,
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare,
            _that.referralData);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'referrer_id') String? referrerId,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'traders_referred') int? tradersReferred,
            @JsonKey(name: 'my_teams') int? myTeams,
            @JsonKey(name: 'total_earning') String? totalEarning,
            @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
            @JsonKey(name: 'referral_data') ReferralData? referralData)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem():
        return $default(
            _that.accountId,
            _that.referralCode,
            _that.referrerId,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.tradersReferred,
            _that.myTeams,
            _that.totalEarning,
            _that.myPoolTvl,
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare,
            _that.referralData);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'referral_code') String? referralCode,
            @JsonKey(name: 'referrer_id') String? referrerId,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'traders_referred') int? tradersReferred,
            @JsonKey(name: 'my_teams') int? myTeams,
            @JsonKey(name: 'total_earning') String? totalEarning,
            @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
            @JsonKey(name: 'referral_data') ReferralData? referralData)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(
            _that.accountId,
            _that.referralCode,
            _that.referrerId,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.tradersReferred,
            _that.myTeams,
            _that.totalEarning,
            _that.myPoolTvl,
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare,
            _that.referralData);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RebateInfoItem implements RebateInfoItem {
  const _RebateInfoItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'referral_code') this.referralCode,
      @JsonKey(name: 'referrer_id') this.referrerId,
      @JsonKey(name: 'rebate_agent_level') this.rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') this.rebateAgent0,
      @JsonKey(name: 'traders_referred') this.tradersReferred,
      @JsonKey(name: 'my_teams') this.myTeams,
      @JsonKey(name: 'total_earning') this.totalEarning,
      @JsonKey(name: 'my_pool_tvl') this.myPoolTvl,
      @JsonKey(name: 'split_rate') this.splitRate,
      @JsonKey(name: 'split_amount') this.splitAmount,
      @JsonKey(name: 'rebate_rate_flat') this.rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') this.rebateRateShare,
      @JsonKey(name: 'total_deposit') this.totalDeposit,
      @JsonKey(name: 'total_flat_fee') this.totalFlatFee,
      @JsonKey(name: 'total_volume_flat') this.totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') this.totalVolumeShare,
      @JsonKey(name: 'total_profit_share') this.totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') this.totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') this.totalRebateShare,
      @JsonKey(name: 'referral_data') this.referralData});
  factory _RebateInfoItem.fromJson(Map<String, dynamic> json) =>
      _$RebateInfoItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'referral_code')
  final String? referralCode;
  @override
  @JsonKey(name: 'referrer_id')
  final String? referrerId;
  @override
  @JsonKey(name: 'rebate_agent_level')
  final int? rebateAgentLevel;
  @override
  @JsonKey(name: 'rebate_agent_0')
  final bool? rebateAgent0;
  @override
  @JsonKey(name: 'traders_referred')
  final int? tradersReferred;
  @override
  @JsonKey(name: 'my_teams')
  final int? myTeams;
  @override
  @JsonKey(name: 'total_earning')
  final String? totalEarning;
  @override
  @JsonKey(name: 'my_pool_tvl')
  final String? myPoolTvl;
  @override
  @JsonKey(name: 'split_rate')
  final String? splitRate;
  @override
  @JsonKey(name: 'split_amount')
  final String? splitAmount;
  @override
  @JsonKey(name: 'rebate_rate_flat')
  final String? rebateRateFlat;
  @override
  @JsonKey(name: 'rebate_rate_share')
  final String? rebateRateShare;
  @override
  @JsonKey(name: 'total_deposit')
  final String? totalDeposit;
  @override
  @JsonKey(name: 'total_flat_fee')
  final String? totalFlatFee;
  @override
  @JsonKey(name: 'total_volume_flat')
  final String? totalVolumeFlat;
  @override
  @JsonKey(name: 'total_volume_share')
  final String? totalVolumeShare;
  @override
  @JsonKey(name: 'total_profit_share')
  final String? totalProfitShare;
  @override
  @JsonKey(name: 'total_rebate_flat')
  final String? totalRebateFlat;
  @override
  @JsonKey(name: 'total_rebate_share')
  final String? totalRebateShare;
  @override
  @JsonKey(name: 'referral_data')
  final ReferralData? referralData;

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RebateInfoItemCopyWith<_RebateInfoItem> get copyWith =>
      __$RebateInfoItemCopyWithImpl<_RebateInfoItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RebateInfoItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RebateInfoItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.referrerId, referrerId) ||
                other.referrerId == referrerId) &&
            (identical(other.rebateAgentLevel, rebateAgentLevel) ||
                other.rebateAgentLevel == rebateAgentLevel) &&
            (identical(other.rebateAgent0, rebateAgent0) ||
                other.rebateAgent0 == rebateAgent0) &&
            (identical(other.tradersReferred, tradersReferred) ||
                other.tradersReferred == tradersReferred) &&
            (identical(other.myTeams, myTeams) || other.myTeams == myTeams) &&
            (identical(other.totalEarning, totalEarning) ||
                other.totalEarning == totalEarning) &&
            (identical(other.myPoolTvl, myPoolTvl) ||
                other.myPoolTvl == myPoolTvl) &&
            (identical(other.splitRate, splitRate) ||
                other.splitRate == splitRate) &&
            (identical(other.splitAmount, splitAmount) ||
                other.splitAmount == splitAmount) &&
            (identical(other.rebateRateFlat, rebateRateFlat) ||
                other.rebateRateFlat == rebateRateFlat) &&
            (identical(other.rebateRateShare, rebateRateShare) ||
                other.rebateRateShare == rebateRateShare) &&
            (identical(other.totalDeposit, totalDeposit) ||
                other.totalDeposit == totalDeposit) &&
            (identical(other.totalFlatFee, totalFlatFee) ||
                other.totalFlatFee == totalFlatFee) &&
            (identical(other.totalVolumeFlat, totalVolumeFlat) ||
                other.totalVolumeFlat == totalVolumeFlat) &&
            (identical(other.totalVolumeShare, totalVolumeShare) ||
                other.totalVolumeShare == totalVolumeShare) &&
            (identical(other.totalProfitShare, totalProfitShare) ||
                other.totalProfitShare == totalProfitShare) &&
            (identical(other.totalRebateFlat, totalRebateFlat) ||
                other.totalRebateFlat == totalRebateFlat) &&
            (identical(other.totalRebateShare, totalRebateShare) ||
                other.totalRebateShare == totalRebateShare) &&
            (identical(other.referralData, referralData) ||
                other.referralData == referralData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        accountId,
        referralCode,
        referrerId,
        rebateAgentLevel,
        rebateAgent0,
        tradersReferred,
        myTeams,
        totalEarning,
        myPoolTvl,
        splitRate,
        splitAmount,
        rebateRateFlat,
        rebateRateShare,
        totalDeposit,
        totalFlatFee,
        totalVolumeFlat,
        totalVolumeShare,
        totalProfitShare,
        totalRebateFlat,
        totalRebateShare,
        referralData
      ]);

  @override
  String toString() {
    return 'RebateInfoItem(accountId: $accountId, referralCode: $referralCode, referrerId: $referrerId, rebateAgentLevel: $rebateAgentLevel, rebateAgent0: $rebateAgent0, tradersReferred: $tradersReferred, myTeams: $myTeams, totalEarning: $totalEarning, myPoolTvl: $myPoolTvl, splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare, referralData: $referralData)';
  }
}

/// @nodoc
abstract mixin class _$RebateInfoItemCopyWith<$Res>
    implements $RebateInfoItemCopyWith<$Res> {
  factory _$RebateInfoItemCopyWith(
          _RebateInfoItem value, $Res Function(_RebateInfoItem) _then) =
      __$RebateInfoItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'referrer_id') String? referrerId,
      @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
      @JsonKey(name: 'traders_referred') int? tradersReferred,
      @JsonKey(name: 'my_teams') int? myTeams,
      @JsonKey(name: 'total_earning') String? totalEarning,
      @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
      @JsonKey(name: 'split_rate') String? splitRate,
      @JsonKey(name: 'split_amount') String? splitAmount,
      @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
      @JsonKey(name: 'total_deposit') String? totalDeposit,
      @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
      @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
      @JsonKey(name: 'total_profit_share') String? totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
      @JsonKey(name: 'referral_data') ReferralData? referralData});

  @override
  $ReferralDataCopyWith<$Res>? get referralData;
}

/// @nodoc
class __$RebateInfoItemCopyWithImpl<$Res>
    implements _$RebateInfoItemCopyWith<$Res> {
  __$RebateInfoItemCopyWithImpl(this._self, this._then);

  final _RebateInfoItem _self;
  final $Res Function(_RebateInfoItem) _then;

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? referralCode = freezed,
    Object? referrerId = freezed,
    Object? rebateAgentLevel = freezed,
    Object? rebateAgent0 = freezed,
    Object? tradersReferred = freezed,
    Object? myTeams = freezed,
    Object? totalEarning = freezed,
    Object? myPoolTvl = freezed,
    Object? splitRate = freezed,
    Object? splitAmount = freezed,
    Object? rebateRateFlat = freezed,
    Object? rebateRateShare = freezed,
    Object? totalDeposit = freezed,
    Object? totalFlatFee = freezed,
    Object? totalVolumeFlat = freezed,
    Object? totalVolumeShare = freezed,
    Object? totalProfitShare = freezed,
    Object? totalRebateFlat = freezed,
    Object? totalRebateShare = freezed,
    Object? referralData = freezed,
  }) {
    return _then(_RebateInfoItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCode: freezed == referralCode
          ? _self.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      referrerId: freezed == referrerId
          ? _self.referrerId
          : referrerId // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateAgentLevel: freezed == rebateAgentLevel
          ? _self.rebateAgentLevel
          : rebateAgentLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateAgent0: freezed == rebateAgent0
          ? _self.rebateAgent0
          : rebateAgent0 // ignore: cast_nullable_to_non_nullable
              as bool?,
      tradersReferred: freezed == tradersReferred
          ? _self.tradersReferred
          : tradersReferred // ignore: cast_nullable_to_non_nullable
              as int?,
      myTeams: freezed == myTeams
          ? _self.myTeams
          : myTeams // ignore: cast_nullable_to_non_nullable
              as int?,
      totalEarning: freezed == totalEarning
          ? _self.totalEarning
          : totalEarning // ignore: cast_nullable_to_non_nullable
              as String?,
      myPoolTvl: freezed == myPoolTvl
          ? _self.myPoolTvl
          : myPoolTvl // ignore: cast_nullable_to_non_nullable
              as String?,
      splitRate: freezed == splitRate
          ? _self.splitRate
          : splitRate // ignore: cast_nullable_to_non_nullable
              as String?,
      splitAmount: freezed == splitAmount
          ? _self.splitAmount
          : splitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateFlat: freezed == rebateRateFlat
          ? _self.rebateRateFlat
          : rebateRateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateShare: freezed == rebateRateShare
          ? _self.rebateRateShare
          : rebateRateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalDeposit: freezed == totalDeposit
          ? _self.totalDeposit
          : totalDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFlatFee: freezed == totalFlatFee
          ? _self.totalFlatFee
          : totalFlatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeFlat: freezed == totalVolumeFlat
          ? _self.totalVolumeFlat
          : totalVolumeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeShare: freezed == totalVolumeShare
          ? _self.totalVolumeShare
          : totalVolumeShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfitShare: freezed == totalProfitShare
          ? _self.totalProfitShare
          : totalProfitShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateFlat: freezed == totalRebateFlat
          ? _self.totalRebateFlat
          : totalRebateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateShare: freezed == totalRebateShare
          ? _self.totalRebateShare
          : totalRebateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      referralData: freezed == referralData
          ? _self.referralData
          : referralData // ignore: cast_nullable_to_non_nullable
              as ReferralData?,
    ));
  }

  /// Create a copy of RebateInfoItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReferralDataCopyWith<$Res>? get referralData {
    if (_self.referralData == null) {
      return null;
    }

    return $ReferralDataCopyWith<$Res>(_self.referralData!, (value) {
      return _then(_self.copyWith(referralData: value));
    });
  }
}

/// @nodoc
mixin _$ReferralData {
  @JsonKey(name: 'split_rate')
  String? get splitRate;
  @JsonKey(name: 'split_amount')
  String? get splitAmount;
  @JsonKey(name: 'rebate_rate_flat')
  String? get rebateRateFlat;
  @JsonKey(name: 'rebate_rate_share')
  String? get rebateRateShare;
  @JsonKey(name: 'total_deposit')
  String? get totalDeposit;
  @JsonKey(name: 'total_flat_fee')
  String? get totalFlatFee;
  @JsonKey(name: 'total_volume_flat')
  String? get totalVolumeFlat;
  @JsonKey(name: 'total_volume_share')
  String? get totalVolumeShare;
  @JsonKey(name: 'total_profit_share')
  String? get totalProfitShare;
  @JsonKey(name: 'total_rebate_flat')
  String? get totalRebateFlat;
  @JsonKey(name: 'total_rebate_share')
  String? get totalRebateShare;

  /// Create a copy of ReferralData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReferralDataCopyWith<ReferralData> get copyWith =>
      _$ReferralDataCopyWithImpl<ReferralData>(
          this as ReferralData, _$identity);

  /// Serializes this ReferralData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReferralData &&
            (identical(other.splitRate, splitRate) ||
                other.splitRate == splitRate) &&
            (identical(other.splitAmount, splitAmount) ||
                other.splitAmount == splitAmount) &&
            (identical(other.rebateRateFlat, rebateRateFlat) ||
                other.rebateRateFlat == rebateRateFlat) &&
            (identical(other.rebateRateShare, rebateRateShare) ||
                other.rebateRateShare == rebateRateShare) &&
            (identical(other.totalDeposit, totalDeposit) ||
                other.totalDeposit == totalDeposit) &&
            (identical(other.totalFlatFee, totalFlatFee) ||
                other.totalFlatFee == totalFlatFee) &&
            (identical(other.totalVolumeFlat, totalVolumeFlat) ||
                other.totalVolumeFlat == totalVolumeFlat) &&
            (identical(other.totalVolumeShare, totalVolumeShare) ||
                other.totalVolumeShare == totalVolumeShare) &&
            (identical(other.totalProfitShare, totalProfitShare) ||
                other.totalProfitShare == totalProfitShare) &&
            (identical(other.totalRebateFlat, totalRebateFlat) ||
                other.totalRebateFlat == totalRebateFlat) &&
            (identical(other.totalRebateShare, totalRebateShare) ||
                other.totalRebateShare == totalRebateShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      splitRate,
      splitAmount,
      rebateRateFlat,
      rebateRateShare,
      totalDeposit,
      totalFlatFee,
      totalVolumeFlat,
      totalVolumeShare,
      totalProfitShare,
      totalRebateFlat,
      totalRebateShare);

  @override
  String toString() {
    return 'ReferralData(splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare)';
  }
}

/// @nodoc
abstract mixin class $ReferralDataCopyWith<$Res> {
  factory $ReferralDataCopyWith(
          ReferralData value, $Res Function(ReferralData) _then) =
      _$ReferralDataCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'split_rate') String? splitRate,
      @JsonKey(name: 'split_amount') String? splitAmount,
      @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
      @JsonKey(name: 'total_deposit') String? totalDeposit,
      @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
      @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
      @JsonKey(name: 'total_profit_share') String? totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') String? totalRebateShare});
}

/// @nodoc
class _$ReferralDataCopyWithImpl<$Res> implements $ReferralDataCopyWith<$Res> {
  _$ReferralDataCopyWithImpl(this._self, this._then);

  final ReferralData _self;
  final $Res Function(ReferralData) _then;

  /// Create a copy of ReferralData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? splitRate = freezed,
    Object? splitAmount = freezed,
    Object? rebateRateFlat = freezed,
    Object? rebateRateShare = freezed,
    Object? totalDeposit = freezed,
    Object? totalFlatFee = freezed,
    Object? totalVolumeFlat = freezed,
    Object? totalVolumeShare = freezed,
    Object? totalProfitShare = freezed,
    Object? totalRebateFlat = freezed,
    Object? totalRebateShare = freezed,
  }) {
    return _then(_self.copyWith(
      splitRate: freezed == splitRate
          ? _self.splitRate
          : splitRate // ignore: cast_nullable_to_non_nullable
              as String?,
      splitAmount: freezed == splitAmount
          ? _self.splitAmount
          : splitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateFlat: freezed == rebateRateFlat
          ? _self.rebateRateFlat
          : rebateRateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateShare: freezed == rebateRateShare
          ? _self.rebateRateShare
          : rebateRateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalDeposit: freezed == totalDeposit
          ? _self.totalDeposit
          : totalDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFlatFee: freezed == totalFlatFee
          ? _self.totalFlatFee
          : totalFlatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeFlat: freezed == totalVolumeFlat
          ? _self.totalVolumeFlat
          : totalVolumeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeShare: freezed == totalVolumeShare
          ? _self.totalVolumeShare
          : totalVolumeShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfitShare: freezed == totalProfitShare
          ? _self.totalProfitShare
          : totalProfitShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateFlat: freezed == totalRebateFlat
          ? _self.totalRebateFlat
          : totalRebateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateShare: freezed == totalRebateShare
          ? _self.totalRebateShare
          : totalRebateShare // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReferralData].
extension ReferralDataPatterns on ReferralData {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ReferralData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReferralData() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_ReferralData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralData():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ReferralData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralData() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReferralData() when $default != null:
        return $default(
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralData():
        return $default(
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'split_rate') String? splitRate,
            @JsonKey(name: 'split_amount') String? splitAmount,
            @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
            @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
            @JsonKey(name: 'total_deposit') String? totalDeposit,
            @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
            @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
            @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
            @JsonKey(name: 'total_profit_share') String? totalProfitShare,
            @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
            @JsonKey(name: 'total_rebate_share') String? totalRebateShare)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralData() when $default != null:
        return $default(
            _that.splitRate,
            _that.splitAmount,
            _that.rebateRateFlat,
            _that.rebateRateShare,
            _that.totalDeposit,
            _that.totalFlatFee,
            _that.totalVolumeFlat,
            _that.totalVolumeShare,
            _that.totalProfitShare,
            _that.totalRebateFlat,
            _that.totalRebateShare);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ReferralData implements ReferralData {
  const _ReferralData(
      {@JsonKey(name: 'split_rate') this.splitRate,
      @JsonKey(name: 'split_amount') this.splitAmount,
      @JsonKey(name: 'rebate_rate_flat') this.rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') this.rebateRateShare,
      @JsonKey(name: 'total_deposit') this.totalDeposit,
      @JsonKey(name: 'total_flat_fee') this.totalFlatFee,
      @JsonKey(name: 'total_volume_flat') this.totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') this.totalVolumeShare,
      @JsonKey(name: 'total_profit_share') this.totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') this.totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') this.totalRebateShare});
  factory _ReferralData.fromJson(Map<String, dynamic> json) =>
      _$ReferralDataFromJson(json);

  @override
  @JsonKey(name: 'split_rate')
  final String? splitRate;
  @override
  @JsonKey(name: 'split_amount')
  final String? splitAmount;
  @override
  @JsonKey(name: 'rebate_rate_flat')
  final String? rebateRateFlat;
  @override
  @JsonKey(name: 'rebate_rate_share')
  final String? rebateRateShare;
  @override
  @JsonKey(name: 'total_deposit')
  final String? totalDeposit;
  @override
  @JsonKey(name: 'total_flat_fee')
  final String? totalFlatFee;
  @override
  @JsonKey(name: 'total_volume_flat')
  final String? totalVolumeFlat;
  @override
  @JsonKey(name: 'total_volume_share')
  final String? totalVolumeShare;
  @override
  @JsonKey(name: 'total_profit_share')
  final String? totalProfitShare;
  @override
  @JsonKey(name: 'total_rebate_flat')
  final String? totalRebateFlat;
  @override
  @JsonKey(name: 'total_rebate_share')
  final String? totalRebateShare;

  /// Create a copy of ReferralData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReferralDataCopyWith<_ReferralData> get copyWith =>
      __$ReferralDataCopyWithImpl<_ReferralData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ReferralDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReferralData &&
            (identical(other.splitRate, splitRate) ||
                other.splitRate == splitRate) &&
            (identical(other.splitAmount, splitAmount) ||
                other.splitAmount == splitAmount) &&
            (identical(other.rebateRateFlat, rebateRateFlat) ||
                other.rebateRateFlat == rebateRateFlat) &&
            (identical(other.rebateRateShare, rebateRateShare) ||
                other.rebateRateShare == rebateRateShare) &&
            (identical(other.totalDeposit, totalDeposit) ||
                other.totalDeposit == totalDeposit) &&
            (identical(other.totalFlatFee, totalFlatFee) ||
                other.totalFlatFee == totalFlatFee) &&
            (identical(other.totalVolumeFlat, totalVolumeFlat) ||
                other.totalVolumeFlat == totalVolumeFlat) &&
            (identical(other.totalVolumeShare, totalVolumeShare) ||
                other.totalVolumeShare == totalVolumeShare) &&
            (identical(other.totalProfitShare, totalProfitShare) ||
                other.totalProfitShare == totalProfitShare) &&
            (identical(other.totalRebateFlat, totalRebateFlat) ||
                other.totalRebateFlat == totalRebateFlat) &&
            (identical(other.totalRebateShare, totalRebateShare) ||
                other.totalRebateShare == totalRebateShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      splitRate,
      splitAmount,
      rebateRateFlat,
      rebateRateShare,
      totalDeposit,
      totalFlatFee,
      totalVolumeFlat,
      totalVolumeShare,
      totalProfitShare,
      totalRebateFlat,
      totalRebateShare);

  @override
  String toString() {
    return 'ReferralData(splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare)';
  }
}

/// @nodoc
abstract mixin class _$ReferralDataCopyWith<$Res>
    implements $ReferralDataCopyWith<$Res> {
  factory _$ReferralDataCopyWith(
          _ReferralData value, $Res Function(_ReferralData) _then) =
      __$ReferralDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'split_rate') String? splitRate,
      @JsonKey(name: 'split_amount') String? splitAmount,
      @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
      @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
      @JsonKey(name: 'total_deposit') String? totalDeposit,
      @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
      @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
      @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
      @JsonKey(name: 'total_profit_share') String? totalProfitShare,
      @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
      @JsonKey(name: 'total_rebate_share') String? totalRebateShare});
}

/// @nodoc
class __$ReferralDataCopyWithImpl<$Res>
    implements _$ReferralDataCopyWith<$Res> {
  __$ReferralDataCopyWithImpl(this._self, this._then);

  final _ReferralData _self;
  final $Res Function(_ReferralData) _then;

  /// Create a copy of ReferralData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? splitRate = freezed,
    Object? splitAmount = freezed,
    Object? rebateRateFlat = freezed,
    Object? rebateRateShare = freezed,
    Object? totalDeposit = freezed,
    Object? totalFlatFee = freezed,
    Object? totalVolumeFlat = freezed,
    Object? totalVolumeShare = freezed,
    Object? totalProfitShare = freezed,
    Object? totalRebateFlat = freezed,
    Object? totalRebateShare = freezed,
  }) {
    return _then(_ReferralData(
      splitRate: freezed == splitRate
          ? _self.splitRate
          : splitRate // ignore: cast_nullable_to_non_nullable
              as String?,
      splitAmount: freezed == splitAmount
          ? _self.splitAmount
          : splitAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateFlat: freezed == rebateRateFlat
          ? _self.rebateRateFlat
          : rebateRateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateRateShare: freezed == rebateRateShare
          ? _self.rebateRateShare
          : rebateRateShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalDeposit: freezed == totalDeposit
          ? _self.totalDeposit
          : totalDeposit // ignore: cast_nullable_to_non_nullable
              as String?,
      totalFlatFee: freezed == totalFlatFee
          ? _self.totalFlatFee
          : totalFlatFee // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeFlat: freezed == totalVolumeFlat
          ? _self.totalVolumeFlat
          : totalVolumeFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalVolumeShare: freezed == totalVolumeShare
          ? _self.totalVolumeShare
          : totalVolumeShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalProfitShare: freezed == totalProfitShare
          ? _self.totalProfitShare
          : totalProfitShare // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateFlat: freezed == totalRebateFlat
          ? _self.totalRebateFlat
          : totalRebateFlat // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebateShare: freezed == totalRebateShare
          ? _self.totalRebateShare
          : totalRebateShare // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
