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
// {
//   "user_id": 134,
//   "nickname": "IGNIX_134",
//   "invite_code": "",
//   "inviter_id": "",
//   "total_rebate": 0,
//   "today_rebate": 0,
//   "interval_invited": 0,
//   "invited_traders": 0,
//   "profit_sharing": 30,
//   "fixed_rebate_rate": 30,
//   "total_profit": 0,
//   "total_fee": 0,
//   "rebate_level": "V1",
//   "invite_url": "",
//   "invite_qr_code": "",
//   "total_income": 200,
//   "withdrawable_amount": 200,
//   "total_points": 200,
//   "point_balance": 200,
//   "today_points": 0
// }
  @JsonKey(name: 'user_id')
  int? get userId;
  @JsonKey(name: 'nickname')
  String? get nickname;
  @JsonKey(name: 'invite_code')
  String? get inviteCode;
  @JsonKey(name: 'inviter_id')
  String? get inviterId;
  @JsonKey(name: 'total_rebate')
  num? get totalRebate;
  @JsonKey(name: 'today_rebate')
  num? get todayRebate;
  @JsonKey(name: 'interval_invited')
  num? get intervalInvited;
  @JsonKey(name: 'invited_traders')
  num? get invitedTraders;
  @JsonKey(name: 'profit_sharing')
  num? get profitSharing;
  @JsonKey(name: 'fixed_rebate_rate')
  num? get fixedRebateRate;
  @JsonKey(name: 'total_profit')
  num? get totalProfit;
  @JsonKey(name: 'total_fee')
  num? get totalFee;
  @JsonKey(name: 'rebate_level')
  String? get rebateLevel;
  @JsonKey(name: 'invite_url')
  String? get inviteUrl;
  @JsonKey(name: 'invite_qr_code')
  String? get inviteQrCode;
  @JsonKey(name: 'total_income')
  num? get totalIncome;
  @JsonKey(name: 'withdrawable_amount')
  num? get withdrawableAmount;
  @JsonKey(name: 'total_points')
  num? get totalPoints;
  @JsonKey(name: 'point_balance')
  num? get pointBalance;
  @JsonKey(name: 'today_points')
  num? get todayPoints;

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
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.inviteCode, inviteCode) ||
                other.inviteCode == inviteCode) &&
            (identical(other.inviterId, inviterId) ||
                other.inviterId == inviterId) &&
            (identical(other.totalRebate, totalRebate) ||
                other.totalRebate == totalRebate) &&
            (identical(other.todayRebate, todayRebate) ||
                other.todayRebate == todayRebate) &&
            (identical(other.intervalInvited, intervalInvited) ||
                other.intervalInvited == intervalInvited) &&
            (identical(other.invitedTraders, invitedTraders) ||
                other.invitedTraders == invitedTraders) &&
            (identical(other.profitSharing, profitSharing) ||
                other.profitSharing == profitSharing) &&
            (identical(other.fixedRebateRate, fixedRebateRate) ||
                other.fixedRebateRate == fixedRebateRate) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.rebateLevel, rebateLevel) ||
                other.rebateLevel == rebateLevel) &&
            (identical(other.inviteUrl, inviteUrl) ||
                other.inviteUrl == inviteUrl) &&
            (identical(other.inviteQrCode, inviteQrCode) ||
                other.inviteQrCode == inviteQrCode) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.withdrawableAmount, withdrawableAmount) ||
                other.withdrawableAmount == withdrawableAmount) &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            (identical(other.pointBalance, pointBalance) ||
                other.pointBalance == pointBalance) &&
            (identical(other.todayPoints, todayPoints) ||
                other.todayPoints == todayPoints));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        nickname,
        inviteCode,
        inviterId,
        totalRebate,
        todayRebate,
        intervalInvited,
        invitedTraders,
        profitSharing,
        fixedRebateRate,
        totalProfit,
        totalFee,
        rebateLevel,
        inviteUrl,
        inviteQrCode,
        totalIncome,
        withdrawableAmount,
        totalPoints,
        pointBalance,
        todayPoints
      ]);

  @override
  String toString() {
    return 'RebateInfoItem(userId: $userId, nickname: $nickname, inviteCode: $inviteCode, inviterId: $inviterId, totalRebate: $totalRebate, todayRebate: $todayRebate, intervalInvited: $intervalInvited, invitedTraders: $invitedTraders, profitSharing: $profitSharing, fixedRebateRate: $fixedRebateRate, totalProfit: $totalProfit, totalFee: $totalFee, rebateLevel: $rebateLevel, inviteUrl: $inviteUrl, inviteQrCode: $inviteQrCode, totalIncome: $totalIncome, withdrawableAmount: $withdrawableAmount, totalPoints: $totalPoints, pointBalance: $pointBalance, todayPoints: $todayPoints)';
  }
}

/// @nodoc
abstract mixin class $RebateInfoItemCopyWith<$Res> {
  factory $RebateInfoItemCopyWith(
          RebateInfoItem value, $Res Function(RebateInfoItem) _then) =
      _$RebateInfoItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') int? userId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'invite_code') String? inviteCode,
      @JsonKey(name: 'inviter_id') String? inviterId,
      @JsonKey(name: 'total_rebate') num? totalRebate,
      @JsonKey(name: 'today_rebate') num? todayRebate,
      @JsonKey(name: 'interval_invited') num? intervalInvited,
      @JsonKey(name: 'invited_traders') num? invitedTraders,
      @JsonKey(name: 'profit_sharing') num? profitSharing,
      @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
      @JsonKey(name: 'total_profit') num? totalProfit,
      @JsonKey(name: 'total_fee') num? totalFee,
      @JsonKey(name: 'rebate_level') String? rebateLevel,
      @JsonKey(name: 'invite_url') String? inviteUrl,
      @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
      @JsonKey(name: 'total_income') num? totalIncome,
      @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
      @JsonKey(name: 'total_points') num? totalPoints,
      @JsonKey(name: 'point_balance') num? pointBalance,
      @JsonKey(name: 'today_points') num? todayPoints});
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
    Object? userId = freezed,
    Object? nickname = freezed,
    Object? inviteCode = freezed,
    Object? inviterId = freezed,
    Object? totalRebate = freezed,
    Object? todayRebate = freezed,
    Object? intervalInvited = freezed,
    Object? invitedTraders = freezed,
    Object? profitSharing = freezed,
    Object? fixedRebateRate = freezed,
    Object? totalProfit = freezed,
    Object? totalFee = freezed,
    Object? rebateLevel = freezed,
    Object? inviteUrl = freezed,
    Object? inviteQrCode = freezed,
    Object? totalIncome = freezed,
    Object? withdrawableAmount = freezed,
    Object? totalPoints = freezed,
    Object? pointBalance = freezed,
    Object? todayPoints = freezed,
  }) {
    return _then(_self.copyWith(
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteCode: freezed == inviteCode
          ? _self.inviteCode
          : inviteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      inviterId: freezed == inviterId
          ? _self.inviterId
          : inviterId // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebate: freezed == totalRebate
          ? _self.totalRebate
          : totalRebate // ignore: cast_nullable_to_non_nullable
              as num?,
      todayRebate: freezed == todayRebate
          ? _self.todayRebate
          : todayRebate // ignore: cast_nullable_to_non_nullable
              as num?,
      intervalInvited: freezed == intervalInvited
          ? _self.intervalInvited
          : intervalInvited // ignore: cast_nullable_to_non_nullable
              as num?,
      invitedTraders: freezed == invitedTraders
          ? _self.invitedTraders
          : invitedTraders // ignore: cast_nullable_to_non_nullable
              as num?,
      profitSharing: freezed == profitSharing
          ? _self.profitSharing
          : profitSharing // ignore: cast_nullable_to_non_nullable
              as num?,
      fixedRebateRate: freezed == fixedRebateRate
          ? _self.fixedRebateRate
          : fixedRebateRate // ignore: cast_nullable_to_non_nullable
              as num?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as num?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateLevel: freezed == rebateLevel
          ? _self.rebateLevel
          : rebateLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteUrl: freezed == inviteUrl
          ? _self.inviteUrl
          : inviteUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteQrCode: freezed == inviteQrCode
          ? _self.inviteQrCode
          : inviteQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      totalIncome: freezed == totalIncome
          ? _self.totalIncome
          : totalIncome // ignore: cast_nullable_to_non_nullable
              as num?,
      withdrawableAmount: freezed == withdrawableAmount
          ? _self.withdrawableAmount
          : withdrawableAmount // ignore: cast_nullable_to_non_nullable
              as num?,
      totalPoints: freezed == totalPoints
          ? _self.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as num?,
      pointBalance: freezed == pointBalance
          ? _self.pointBalance
          : pointBalance // ignore: cast_nullable_to_non_nullable
              as num?,
      todayPoints: freezed == todayPoints
          ? _self.todayPoints
          : todayPoints // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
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
            @JsonKey(name: 'user_id') int? userId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'inviter_id') String? inviterId,
            @JsonKey(name: 'total_rebate') num? totalRebate,
            @JsonKey(name: 'today_rebate') num? todayRebate,
            @JsonKey(name: 'interval_invited') num? intervalInvited,
            @JsonKey(name: 'invited_traders') num? invitedTraders,
            @JsonKey(name: 'profit_sharing') num? profitSharing,
            @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'rebate_level') String? rebateLevel,
            @JsonKey(name: 'invite_url') String? inviteUrl,
            @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
            @JsonKey(name: 'total_income') num? totalIncome,
            @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
            @JsonKey(name: 'total_points') num? totalPoints,
            @JsonKey(name: 'point_balance') num? pointBalance,
            @JsonKey(name: 'today_points') num? todayPoints)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(
            _that.userId,
            _that.nickname,
            _that.inviteCode,
            _that.inviterId,
            _that.totalRebate,
            _that.todayRebate,
            _that.intervalInvited,
            _that.invitedTraders,
            _that.profitSharing,
            _that.fixedRebateRate,
            _that.totalProfit,
            _that.totalFee,
            _that.rebateLevel,
            _that.inviteUrl,
            _that.inviteQrCode,
            _that.totalIncome,
            _that.withdrawableAmount,
            _that.totalPoints,
            _that.pointBalance,
            _that.todayPoints);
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
            @JsonKey(name: 'user_id') int? userId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'inviter_id') String? inviterId,
            @JsonKey(name: 'total_rebate') num? totalRebate,
            @JsonKey(name: 'today_rebate') num? todayRebate,
            @JsonKey(name: 'interval_invited') num? intervalInvited,
            @JsonKey(name: 'invited_traders') num? invitedTraders,
            @JsonKey(name: 'profit_sharing') num? profitSharing,
            @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'rebate_level') String? rebateLevel,
            @JsonKey(name: 'invite_url') String? inviteUrl,
            @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
            @JsonKey(name: 'total_income') num? totalIncome,
            @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
            @JsonKey(name: 'total_points') num? totalPoints,
            @JsonKey(name: 'point_balance') num? pointBalance,
            @JsonKey(name: 'today_points') num? todayPoints)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem():
        return $default(
            _that.userId,
            _that.nickname,
            _that.inviteCode,
            _that.inviterId,
            _that.totalRebate,
            _that.todayRebate,
            _that.intervalInvited,
            _that.invitedTraders,
            _that.profitSharing,
            _that.fixedRebateRate,
            _that.totalProfit,
            _that.totalFee,
            _that.rebateLevel,
            _that.inviteUrl,
            _that.inviteQrCode,
            _that.totalIncome,
            _that.withdrawableAmount,
            _that.totalPoints,
            _that.pointBalance,
            _that.todayPoints);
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
            @JsonKey(name: 'user_id') int? userId,
            @JsonKey(name: 'nickname') String? nickname,
            @JsonKey(name: 'invite_code') String? inviteCode,
            @JsonKey(name: 'inviter_id') String? inviterId,
            @JsonKey(name: 'total_rebate') num? totalRebate,
            @JsonKey(name: 'today_rebate') num? todayRebate,
            @JsonKey(name: 'interval_invited') num? intervalInvited,
            @JsonKey(name: 'invited_traders') num? invitedTraders,
            @JsonKey(name: 'profit_sharing') num? profitSharing,
            @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
            @JsonKey(name: 'total_profit') num? totalProfit,
            @JsonKey(name: 'total_fee') num? totalFee,
            @JsonKey(name: 'rebate_level') String? rebateLevel,
            @JsonKey(name: 'invite_url') String? inviteUrl,
            @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
            @JsonKey(name: 'total_income') num? totalIncome,
            @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
            @JsonKey(name: 'total_points') num? totalPoints,
            @JsonKey(name: 'point_balance') num? pointBalance,
            @JsonKey(name: 'today_points') num? todayPoints)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RebateInfoItem() when $default != null:
        return $default(
            _that.userId,
            _that.nickname,
            _that.inviteCode,
            _that.inviterId,
            _that.totalRebate,
            _that.todayRebate,
            _that.intervalInvited,
            _that.invitedTraders,
            _that.profitSharing,
            _that.fixedRebateRate,
            _that.totalProfit,
            _that.totalFee,
            _that.rebateLevel,
            _that.inviteUrl,
            _that.inviteQrCode,
            _that.totalIncome,
            _that.withdrawableAmount,
            _that.totalPoints,
            _that.pointBalance,
            _that.todayPoints);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RebateInfoItem implements RebateInfoItem {
  const _RebateInfoItem(
      {@JsonKey(name: 'user_id') this.userId,
      @JsonKey(name: 'nickname') this.nickname,
      @JsonKey(name: 'invite_code') this.inviteCode,
      @JsonKey(name: 'inviter_id') this.inviterId,
      @JsonKey(name: 'total_rebate') this.totalRebate,
      @JsonKey(name: 'today_rebate') this.todayRebate,
      @JsonKey(name: 'interval_invited') this.intervalInvited,
      @JsonKey(name: 'invited_traders') this.invitedTraders,
      @JsonKey(name: 'profit_sharing') this.profitSharing,
      @JsonKey(name: 'fixed_rebate_rate') this.fixedRebateRate,
      @JsonKey(name: 'total_profit') this.totalProfit,
      @JsonKey(name: 'total_fee') this.totalFee,
      @JsonKey(name: 'rebate_level') this.rebateLevel,
      @JsonKey(name: 'invite_url') this.inviteUrl,
      @JsonKey(name: 'invite_qr_code') this.inviteQrCode,
      @JsonKey(name: 'total_income') this.totalIncome,
      @JsonKey(name: 'withdrawable_amount') this.withdrawableAmount,
      @JsonKey(name: 'total_points') this.totalPoints,
      @JsonKey(name: 'point_balance') this.pointBalance,
      @JsonKey(name: 'today_points') this.todayPoints});
  factory _RebateInfoItem.fromJson(Map<String, dynamic> json) =>
      _$RebateInfoItemFromJson(json);

// {
//   "user_id": 134,
//   "nickname": "IGNIX_134",
//   "invite_code": "",
//   "inviter_id": "",
//   "total_rebate": 0,
//   "today_rebate": 0,
//   "interval_invited": 0,
//   "invited_traders": 0,
//   "profit_sharing": 30,
//   "fixed_rebate_rate": 30,
//   "total_profit": 0,
//   "total_fee": 0,
//   "rebate_level": "V1",
//   "invite_url": "",
//   "invite_qr_code": "",
//   "total_income": 200,
//   "withdrawable_amount": 200,
//   "total_points": 200,
//   "point_balance": 200,
//   "today_points": 0
// }
  @override
  @JsonKey(name: 'user_id')
  final int? userId;
  @override
  @JsonKey(name: 'nickname')
  final String? nickname;
  @override
  @JsonKey(name: 'invite_code')
  final String? inviteCode;
  @override
  @JsonKey(name: 'inviter_id')
  final String? inviterId;
  @override
  @JsonKey(name: 'total_rebate')
  final num? totalRebate;
  @override
  @JsonKey(name: 'today_rebate')
  final num? todayRebate;
  @override
  @JsonKey(name: 'interval_invited')
  final num? intervalInvited;
  @override
  @JsonKey(name: 'invited_traders')
  final num? invitedTraders;
  @override
  @JsonKey(name: 'profit_sharing')
  final num? profitSharing;
  @override
  @JsonKey(name: 'fixed_rebate_rate')
  final num? fixedRebateRate;
  @override
  @JsonKey(name: 'total_profit')
  final num? totalProfit;
  @override
  @JsonKey(name: 'total_fee')
  final num? totalFee;
  @override
  @JsonKey(name: 'rebate_level')
  final String? rebateLevel;
  @override
  @JsonKey(name: 'invite_url')
  final String? inviteUrl;
  @override
  @JsonKey(name: 'invite_qr_code')
  final String? inviteQrCode;
  @override
  @JsonKey(name: 'total_income')
  final num? totalIncome;
  @override
  @JsonKey(name: 'withdrawable_amount')
  final num? withdrawableAmount;
  @override
  @JsonKey(name: 'total_points')
  final num? totalPoints;
  @override
  @JsonKey(name: 'point_balance')
  final num? pointBalance;
  @override
  @JsonKey(name: 'today_points')
  final num? todayPoints;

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
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.inviteCode, inviteCode) ||
                other.inviteCode == inviteCode) &&
            (identical(other.inviterId, inviterId) ||
                other.inviterId == inviterId) &&
            (identical(other.totalRebate, totalRebate) ||
                other.totalRebate == totalRebate) &&
            (identical(other.todayRebate, todayRebate) ||
                other.todayRebate == todayRebate) &&
            (identical(other.intervalInvited, intervalInvited) ||
                other.intervalInvited == intervalInvited) &&
            (identical(other.invitedTraders, invitedTraders) ||
                other.invitedTraders == invitedTraders) &&
            (identical(other.profitSharing, profitSharing) ||
                other.profitSharing == profitSharing) &&
            (identical(other.fixedRebateRate, fixedRebateRate) ||
                other.fixedRebateRate == fixedRebateRate) &&
            (identical(other.totalProfit, totalProfit) ||
                other.totalProfit == totalProfit) &&
            (identical(other.totalFee, totalFee) ||
                other.totalFee == totalFee) &&
            (identical(other.rebateLevel, rebateLevel) ||
                other.rebateLevel == rebateLevel) &&
            (identical(other.inviteUrl, inviteUrl) ||
                other.inviteUrl == inviteUrl) &&
            (identical(other.inviteQrCode, inviteQrCode) ||
                other.inviteQrCode == inviteQrCode) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.withdrawableAmount, withdrawableAmount) ||
                other.withdrawableAmount == withdrawableAmount) &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            (identical(other.pointBalance, pointBalance) ||
                other.pointBalance == pointBalance) &&
            (identical(other.todayPoints, todayPoints) ||
                other.todayPoints == todayPoints));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        nickname,
        inviteCode,
        inviterId,
        totalRebate,
        todayRebate,
        intervalInvited,
        invitedTraders,
        profitSharing,
        fixedRebateRate,
        totalProfit,
        totalFee,
        rebateLevel,
        inviteUrl,
        inviteQrCode,
        totalIncome,
        withdrawableAmount,
        totalPoints,
        pointBalance,
        todayPoints
      ]);

  @override
  String toString() {
    return 'RebateInfoItem(userId: $userId, nickname: $nickname, inviteCode: $inviteCode, inviterId: $inviterId, totalRebate: $totalRebate, todayRebate: $todayRebate, intervalInvited: $intervalInvited, invitedTraders: $invitedTraders, profitSharing: $profitSharing, fixedRebateRate: $fixedRebateRate, totalProfit: $totalProfit, totalFee: $totalFee, rebateLevel: $rebateLevel, inviteUrl: $inviteUrl, inviteQrCode: $inviteQrCode, totalIncome: $totalIncome, withdrawableAmount: $withdrawableAmount, totalPoints: $totalPoints, pointBalance: $pointBalance, todayPoints: $todayPoints)';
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
      {@JsonKey(name: 'user_id') int? userId,
      @JsonKey(name: 'nickname') String? nickname,
      @JsonKey(name: 'invite_code') String? inviteCode,
      @JsonKey(name: 'inviter_id') String? inviterId,
      @JsonKey(name: 'total_rebate') num? totalRebate,
      @JsonKey(name: 'today_rebate') num? todayRebate,
      @JsonKey(name: 'interval_invited') num? intervalInvited,
      @JsonKey(name: 'invited_traders') num? invitedTraders,
      @JsonKey(name: 'profit_sharing') num? profitSharing,
      @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
      @JsonKey(name: 'total_profit') num? totalProfit,
      @JsonKey(name: 'total_fee') num? totalFee,
      @JsonKey(name: 'rebate_level') String? rebateLevel,
      @JsonKey(name: 'invite_url') String? inviteUrl,
      @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
      @JsonKey(name: 'total_income') num? totalIncome,
      @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
      @JsonKey(name: 'total_points') num? totalPoints,
      @JsonKey(name: 'point_balance') num? pointBalance,
      @JsonKey(name: 'today_points') num? todayPoints});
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
    Object? userId = freezed,
    Object? nickname = freezed,
    Object? inviteCode = freezed,
    Object? inviterId = freezed,
    Object? totalRebate = freezed,
    Object? todayRebate = freezed,
    Object? intervalInvited = freezed,
    Object? invitedTraders = freezed,
    Object? profitSharing = freezed,
    Object? fixedRebateRate = freezed,
    Object? totalProfit = freezed,
    Object? totalFee = freezed,
    Object? rebateLevel = freezed,
    Object? inviteUrl = freezed,
    Object? inviteQrCode = freezed,
    Object? totalIncome = freezed,
    Object? withdrawableAmount = freezed,
    Object? totalPoints = freezed,
    Object? pointBalance = freezed,
    Object? todayPoints = freezed,
  }) {
    return _then(_RebateInfoItem(
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      nickname: freezed == nickname
          ? _self.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteCode: freezed == inviteCode
          ? _self.inviteCode
          : inviteCode // ignore: cast_nullable_to_non_nullable
              as String?,
      inviterId: freezed == inviterId
          ? _self.inviterId
          : inviterId // ignore: cast_nullable_to_non_nullable
              as String?,
      totalRebate: freezed == totalRebate
          ? _self.totalRebate
          : totalRebate // ignore: cast_nullable_to_non_nullable
              as num?,
      todayRebate: freezed == todayRebate
          ? _self.todayRebate
          : todayRebate // ignore: cast_nullable_to_non_nullable
              as num?,
      intervalInvited: freezed == intervalInvited
          ? _self.intervalInvited
          : intervalInvited // ignore: cast_nullable_to_non_nullable
              as num?,
      invitedTraders: freezed == invitedTraders
          ? _self.invitedTraders
          : invitedTraders // ignore: cast_nullable_to_non_nullable
              as num?,
      profitSharing: freezed == profitSharing
          ? _self.profitSharing
          : profitSharing // ignore: cast_nullable_to_non_nullable
              as num?,
      fixedRebateRate: freezed == fixedRebateRate
          ? _self.fixedRebateRate
          : fixedRebateRate // ignore: cast_nullable_to_non_nullable
              as num?,
      totalProfit: freezed == totalProfit
          ? _self.totalProfit
          : totalProfit // ignore: cast_nullable_to_non_nullable
              as num?,
      totalFee: freezed == totalFee
          ? _self.totalFee
          : totalFee // ignore: cast_nullable_to_non_nullable
              as num?,
      rebateLevel: freezed == rebateLevel
          ? _self.rebateLevel
          : rebateLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteUrl: freezed == inviteUrl
          ? _self.inviteUrl
          : inviteUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteQrCode: freezed == inviteQrCode
          ? _self.inviteQrCode
          : inviteQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      totalIncome: freezed == totalIncome
          ? _self.totalIncome
          : totalIncome // ignore: cast_nullable_to_non_nullable
              as num?,
      withdrawableAmount: freezed == withdrawableAmount
          ? _self.withdrawableAmount
          : withdrawableAmount // ignore: cast_nullable_to_non_nullable
              as num?,
      totalPoints: freezed == totalPoints
          ? _self.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as num?,
      pointBalance: freezed == pointBalance
          ? _self.pointBalance
          : pointBalance // ignore: cast_nullable_to_non_nullable
              as num?,
      todayPoints: freezed == todayPoints
          ? _self.todayPoints
          : todayPoints // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
  }
}

// dart format on
