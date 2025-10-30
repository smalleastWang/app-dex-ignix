// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitee_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InviteeListItem {
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'user_name')
  String? get userName;
  @JsonKey(name: 'invitee_nick')
  String? get inviteeNick;
  @JsonKey(name: 'user_logo')
  String? get userLogo;
  @JsonKey(name: 'invitation_time')
  String? get invitationTime;
  @JsonKey(name: 'rebate_agent_level')
  int? get rebateAgentLevel;
  @JsonKey(name: 'rebate_agent_0')
  bool? get rebateAgent0;
  @JsonKey(name: 'personal_teams')
  int? get personalTeams;
  @JsonKey(name: 'personal_referred_count')
  int? get personalReferredCount;
  @JsonKey(name: 'personal_pool_tvl')
  String? get personalPoolTvl;
  @JsonKey(name: 'personal_earning')
  String? get personalEarning;
  @JsonKey(name: 'personal_data')
  PersonalData? get personalData;

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InviteeListItemCopyWith<InviteeListItem> get copyWith =>
      _$InviteeListItemCopyWithImpl<InviteeListItem>(
          this as InviteeListItem, _$identity);

  /// Serializes this InviteeListItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InviteeListItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.inviteeNick, inviteeNick) ||
                other.inviteeNick == inviteeNick) &&
            (identical(other.userLogo, userLogo) ||
                other.userLogo == userLogo) &&
            (identical(other.invitationTime, invitationTime) ||
                other.invitationTime == invitationTime) &&
            (identical(other.rebateAgentLevel, rebateAgentLevel) ||
                other.rebateAgentLevel == rebateAgentLevel) &&
            (identical(other.rebateAgent0, rebateAgent0) ||
                other.rebateAgent0 == rebateAgent0) &&
            (identical(other.personalTeams, personalTeams) ||
                other.personalTeams == personalTeams) &&
            (identical(other.personalReferredCount, personalReferredCount) ||
                other.personalReferredCount == personalReferredCount) &&
            (identical(other.personalPoolTvl, personalPoolTvl) ||
                other.personalPoolTvl == personalPoolTvl) &&
            (identical(other.personalEarning, personalEarning) ||
                other.personalEarning == personalEarning) &&
            (identical(other.personalData, personalData) ||
                other.personalData == personalData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      accountId,
      userName,
      inviteeNick,
      userLogo,
      invitationTime,
      rebateAgentLevel,
      rebateAgent0,
      personalTeams,
      personalReferredCount,
      personalPoolTvl,
      personalEarning,
      personalData);

  @override
  String toString() {
    return 'InviteeListItem(accountId: $accountId, userName: $userName, inviteeNick: $inviteeNick, userLogo: $userLogo, invitationTime: $invitationTime, rebateAgentLevel: $rebateAgentLevel, rebateAgent0: $rebateAgent0, personalTeams: $personalTeams, personalReferredCount: $personalReferredCount, personalPoolTvl: $personalPoolTvl, personalEarning: $personalEarning, personalData: $personalData)';
  }
}

/// @nodoc
abstract mixin class $InviteeListItemCopyWith<$Res> {
  factory $InviteeListItemCopyWith(
          InviteeListItem value, $Res Function(InviteeListItem) _then) =
      _$InviteeListItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'invitee_nick') String? inviteeNick,
      @JsonKey(name: 'user_logo') String? userLogo,
      @JsonKey(name: 'invitation_time') String? invitationTime,
      @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
      @JsonKey(name: 'personal_teams') int? personalTeams,
      @JsonKey(name: 'personal_referred_count') int? personalReferredCount,
      @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
      @JsonKey(name: 'personal_earning') String? personalEarning,
      @JsonKey(name: 'personal_data') PersonalData? personalData});

  $PersonalDataCopyWith<$Res>? get personalData;
}

/// @nodoc
class _$InviteeListItemCopyWithImpl<$Res>
    implements $InviteeListItemCopyWith<$Res> {
  _$InviteeListItemCopyWithImpl(this._self, this._then);

  final InviteeListItem _self;
  final $Res Function(InviteeListItem) _then;

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? inviteeNick = freezed,
    Object? userLogo = freezed,
    Object? invitationTime = freezed,
    Object? rebateAgentLevel = freezed,
    Object? rebateAgent0 = freezed,
    Object? personalTeams = freezed,
    Object? personalReferredCount = freezed,
    Object? personalPoolTvl = freezed,
    Object? personalEarning = freezed,
    Object? personalData = freezed,
  }) {
    return _then(_self.copyWith(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteeNick: freezed == inviteeNick
          ? _self.inviteeNick
          : inviteeNick // ignore: cast_nullable_to_non_nullable
              as String?,
      userLogo: freezed == userLogo
          ? _self.userLogo
          : userLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      invitationTime: freezed == invitationTime
          ? _self.invitationTime
          : invitationTime // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateAgentLevel: freezed == rebateAgentLevel
          ? _self.rebateAgentLevel
          : rebateAgentLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateAgent0: freezed == rebateAgent0
          ? _self.rebateAgent0
          : rebateAgent0 // ignore: cast_nullable_to_non_nullable
              as bool?,
      personalTeams: freezed == personalTeams
          ? _self.personalTeams
          : personalTeams // ignore: cast_nullable_to_non_nullable
              as int?,
      personalReferredCount: freezed == personalReferredCount
          ? _self.personalReferredCount
          : personalReferredCount // ignore: cast_nullable_to_non_nullable
              as int?,
      personalPoolTvl: freezed == personalPoolTvl
          ? _self.personalPoolTvl
          : personalPoolTvl // ignore: cast_nullable_to_non_nullable
              as String?,
      personalEarning: freezed == personalEarning
          ? _self.personalEarning
          : personalEarning // ignore: cast_nullable_to_non_nullable
              as String?,
      personalData: freezed == personalData
          ? _self.personalData
          : personalData // ignore: cast_nullable_to_non_nullable
              as PersonalData?,
    ));
  }

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PersonalDataCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
      return null;
    }

    return $PersonalDataCopyWith<$Res>(_self.personalData!, (value) {
      return _then(_self.copyWith(personalData: value));
    });
  }
}

/// Adds pattern-matching-related methods to [InviteeListItem].
extension InviteeListItemPatterns on InviteeListItem {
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
    TResult Function(_InviteeListItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem() when $default != null:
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
    TResult Function(_InviteeListItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem():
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
    TResult? Function(_InviteeListItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem() when $default != null:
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'invitee_nick') String? inviteeNick,
            @JsonKey(name: 'user_logo') String? userLogo,
            @JsonKey(name: 'invitation_time') String? invitationTime,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'personal_teams') int? personalTeams,
            @JsonKey(name: 'personal_referred_count')
            int? personalReferredCount,
            @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
            @JsonKey(name: 'personal_earning') String? personalEarning,
            @JsonKey(name: 'personal_data') PersonalData? personalData)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem() when $default != null:
        return $default(
            _that.accountId,
            _that.userName,
            _that.inviteeNick,
            _that.userLogo,
            _that.invitationTime,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.personalTeams,
            _that.personalReferredCount,
            _that.personalPoolTvl,
            _that.personalEarning,
            _that.personalData);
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'invitee_nick') String? inviteeNick,
            @JsonKey(name: 'user_logo') String? userLogo,
            @JsonKey(name: 'invitation_time') String? invitationTime,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'personal_teams') int? personalTeams,
            @JsonKey(name: 'personal_referred_count')
            int? personalReferredCount,
            @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
            @JsonKey(name: 'personal_earning') String? personalEarning,
            @JsonKey(name: 'personal_data') PersonalData? personalData)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem():
        return $default(
            _that.accountId,
            _that.userName,
            _that.inviteeNick,
            _that.userLogo,
            _that.invitationTime,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.personalTeams,
            _that.personalReferredCount,
            _that.personalPoolTvl,
            _that.personalEarning,
            _that.personalData);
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
            @JsonKey(name: 'user_name') String? userName,
            @JsonKey(name: 'invitee_nick') String? inviteeNick,
            @JsonKey(name: 'user_logo') String? userLogo,
            @JsonKey(name: 'invitation_time') String? invitationTime,
            @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
            @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
            @JsonKey(name: 'personal_teams') int? personalTeams,
            @JsonKey(name: 'personal_referred_count')
            int? personalReferredCount,
            @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
            @JsonKey(name: 'personal_earning') String? personalEarning,
            @JsonKey(name: 'personal_data') PersonalData? personalData)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InviteeListItem() when $default != null:
        return $default(
            _that.accountId,
            _that.userName,
            _that.inviteeNick,
            _that.userLogo,
            _that.invitationTime,
            _that.rebateAgentLevel,
            _that.rebateAgent0,
            _that.personalTeams,
            _that.personalReferredCount,
            _that.personalPoolTvl,
            _that.personalEarning,
            _that.personalData);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _InviteeListItem implements InviteeListItem {
  const _InviteeListItem(
      {@JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'user_name') this.userName,
      @JsonKey(name: 'invitee_nick') this.inviteeNick,
      @JsonKey(name: 'user_logo') this.userLogo,
      @JsonKey(name: 'invitation_time') this.invitationTime,
      @JsonKey(name: 'rebate_agent_level') this.rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') this.rebateAgent0,
      @JsonKey(name: 'personal_teams') this.personalTeams,
      @JsonKey(name: 'personal_referred_count') this.personalReferredCount,
      @JsonKey(name: 'personal_pool_tvl') this.personalPoolTvl,
      @JsonKey(name: 'personal_earning') this.personalEarning,
      @JsonKey(name: 'personal_data') this.personalData});
  factory _InviteeListItem.fromJson(Map<String, dynamic> json) =>
      _$InviteeListItemFromJson(json);

  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'invitee_nick')
  final String? inviteeNick;
  @override
  @JsonKey(name: 'user_logo')
  final String? userLogo;
  @override
  @JsonKey(name: 'invitation_time')
  final String? invitationTime;
  @override
  @JsonKey(name: 'rebate_agent_level')
  final int? rebateAgentLevel;
  @override
  @JsonKey(name: 'rebate_agent_0')
  final bool? rebateAgent0;
  @override
  @JsonKey(name: 'personal_teams')
  final int? personalTeams;
  @override
  @JsonKey(name: 'personal_referred_count')
  final int? personalReferredCount;
  @override
  @JsonKey(name: 'personal_pool_tvl')
  final String? personalPoolTvl;
  @override
  @JsonKey(name: 'personal_earning')
  final String? personalEarning;
  @override
  @JsonKey(name: 'personal_data')
  final PersonalData? personalData;

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InviteeListItemCopyWith<_InviteeListItem> get copyWith =>
      __$InviteeListItemCopyWithImpl<_InviteeListItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$InviteeListItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InviteeListItem &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.inviteeNick, inviteeNick) ||
                other.inviteeNick == inviteeNick) &&
            (identical(other.userLogo, userLogo) ||
                other.userLogo == userLogo) &&
            (identical(other.invitationTime, invitationTime) ||
                other.invitationTime == invitationTime) &&
            (identical(other.rebateAgentLevel, rebateAgentLevel) ||
                other.rebateAgentLevel == rebateAgentLevel) &&
            (identical(other.rebateAgent0, rebateAgent0) ||
                other.rebateAgent0 == rebateAgent0) &&
            (identical(other.personalTeams, personalTeams) ||
                other.personalTeams == personalTeams) &&
            (identical(other.personalReferredCount, personalReferredCount) ||
                other.personalReferredCount == personalReferredCount) &&
            (identical(other.personalPoolTvl, personalPoolTvl) ||
                other.personalPoolTvl == personalPoolTvl) &&
            (identical(other.personalEarning, personalEarning) ||
                other.personalEarning == personalEarning) &&
            (identical(other.personalData, personalData) ||
                other.personalData == personalData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      accountId,
      userName,
      inviteeNick,
      userLogo,
      invitationTime,
      rebateAgentLevel,
      rebateAgent0,
      personalTeams,
      personalReferredCount,
      personalPoolTvl,
      personalEarning,
      personalData);

  @override
  String toString() {
    return 'InviteeListItem(accountId: $accountId, userName: $userName, inviteeNick: $inviteeNick, userLogo: $userLogo, invitationTime: $invitationTime, rebateAgentLevel: $rebateAgentLevel, rebateAgent0: $rebateAgent0, personalTeams: $personalTeams, personalReferredCount: $personalReferredCount, personalPoolTvl: $personalPoolTvl, personalEarning: $personalEarning, personalData: $personalData)';
  }
}

/// @nodoc
abstract mixin class _$InviteeListItemCopyWith<$Res>
    implements $InviteeListItemCopyWith<$Res> {
  factory _$InviteeListItemCopyWith(
          _InviteeListItem value, $Res Function(_InviteeListItem) _then) =
      __$InviteeListItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'user_name') String? userName,
      @JsonKey(name: 'invitee_nick') String? inviteeNick,
      @JsonKey(name: 'user_logo') String? userLogo,
      @JsonKey(name: 'invitation_time') String? invitationTime,
      @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
      @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
      @JsonKey(name: 'personal_teams') int? personalTeams,
      @JsonKey(name: 'personal_referred_count') int? personalReferredCount,
      @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
      @JsonKey(name: 'personal_earning') String? personalEarning,
      @JsonKey(name: 'personal_data') PersonalData? personalData});

  @override
  $PersonalDataCopyWith<$Res>? get personalData;
}

/// @nodoc
class __$InviteeListItemCopyWithImpl<$Res>
    implements _$InviteeListItemCopyWith<$Res> {
  __$InviteeListItemCopyWithImpl(this._self, this._then);

  final _InviteeListItem _self;
  final $Res Function(_InviteeListItem) _then;

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accountId = freezed,
    Object? userName = freezed,
    Object? inviteeNick = freezed,
    Object? userLogo = freezed,
    Object? invitationTime = freezed,
    Object? rebateAgentLevel = freezed,
    Object? rebateAgent0 = freezed,
    Object? personalTeams = freezed,
    Object? personalReferredCount = freezed,
    Object? personalPoolTvl = freezed,
    Object? personalEarning = freezed,
    Object? personalData = freezed,
  }) {
    return _then(_InviteeListItem(
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      inviteeNick: freezed == inviteeNick
          ? _self.inviteeNick
          : inviteeNick // ignore: cast_nullable_to_non_nullable
              as String?,
      userLogo: freezed == userLogo
          ? _self.userLogo
          : userLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      invitationTime: freezed == invitationTime
          ? _self.invitationTime
          : invitationTime // ignore: cast_nullable_to_non_nullable
              as String?,
      rebateAgentLevel: freezed == rebateAgentLevel
          ? _self.rebateAgentLevel
          : rebateAgentLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      rebateAgent0: freezed == rebateAgent0
          ? _self.rebateAgent0
          : rebateAgent0 // ignore: cast_nullable_to_non_nullable
              as bool?,
      personalTeams: freezed == personalTeams
          ? _self.personalTeams
          : personalTeams // ignore: cast_nullable_to_non_nullable
              as int?,
      personalReferredCount: freezed == personalReferredCount
          ? _self.personalReferredCount
          : personalReferredCount // ignore: cast_nullable_to_non_nullable
              as int?,
      personalPoolTvl: freezed == personalPoolTvl
          ? _self.personalPoolTvl
          : personalPoolTvl // ignore: cast_nullable_to_non_nullable
              as String?,
      personalEarning: freezed == personalEarning
          ? _self.personalEarning
          : personalEarning // ignore: cast_nullable_to_non_nullable
              as String?,
      personalData: freezed == personalData
          ? _self.personalData
          : personalData // ignore: cast_nullable_to_non_nullable
              as PersonalData?,
    ));
  }

  /// Create a copy of InviteeListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PersonalDataCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
      return null;
    }

    return $PersonalDataCopyWith<$Res>(_self.personalData!, (value) {
      return _then(_self.copyWith(personalData: value));
    });
  }
}

/// @nodoc
mixin _$PersonalData {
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

  /// Create a copy of PersonalData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PersonalDataCopyWith<PersonalData> get copyWith =>
      _$PersonalDataCopyWithImpl<PersonalData>(
          this as PersonalData, _$identity);

  /// Serializes this PersonalData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PersonalData &&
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
    return 'PersonalData(splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare)';
  }
}

/// @nodoc
abstract mixin class $PersonalDataCopyWith<$Res> {
  factory $PersonalDataCopyWith(
          PersonalData value, $Res Function(PersonalData) _then) =
      _$PersonalDataCopyWithImpl;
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
class _$PersonalDataCopyWithImpl<$Res> implements $PersonalDataCopyWith<$Res> {
  _$PersonalDataCopyWithImpl(this._self, this._then);

  final PersonalData _self;
  final $Res Function(PersonalData) _then;

  /// Create a copy of PersonalData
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

/// Adds pattern-matching-related methods to [PersonalData].
extension PersonalDataPatterns on PersonalData {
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
    TResult Function(_PersonalData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PersonalData() when $default != null:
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
    TResult Function(_PersonalData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PersonalData():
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
    TResult? Function(_PersonalData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PersonalData() when $default != null:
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
      case _PersonalData() when $default != null:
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
      case _PersonalData():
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
      case _PersonalData() when $default != null:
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
class _PersonalData implements PersonalData {
  const _PersonalData(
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
  factory _PersonalData.fromJson(Map<String, dynamic> json) =>
      _$PersonalDataFromJson(json);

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

  /// Create a copy of PersonalData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PersonalDataCopyWith<_PersonalData> get copyWith =>
      __$PersonalDataCopyWithImpl<_PersonalData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PersonalDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PersonalData &&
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
    return 'PersonalData(splitRate: $splitRate, splitAmount: $splitAmount, rebateRateFlat: $rebateRateFlat, rebateRateShare: $rebateRateShare, totalDeposit: $totalDeposit, totalFlatFee: $totalFlatFee, totalVolumeFlat: $totalVolumeFlat, totalVolumeShare: $totalVolumeShare, totalProfitShare: $totalProfitShare, totalRebateFlat: $totalRebateFlat, totalRebateShare: $totalRebateShare)';
  }
}

/// @nodoc
abstract mixin class _$PersonalDataCopyWith<$Res>
    implements $PersonalDataCopyWith<$Res> {
  factory _$PersonalDataCopyWith(
          _PersonalData value, $Res Function(_PersonalData) _then) =
      __$PersonalDataCopyWithImpl;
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
class __$PersonalDataCopyWithImpl<$Res>
    implements _$PersonalDataCopyWith<$Res> {
  __$PersonalDataCopyWithImpl(this._self, this._then);

  final _PersonalData _self;
  final $Res Function(_PersonalData) _then;

  /// Create a copy of PersonalData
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
    return _then(_PersonalData(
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
