// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referrals_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReferralsState {
  RebateInfoItem get rebateInfo;
  List<RebateListItemV3> get rebateList;
  List<InviteeListItemV3> get inviteeList;
  bool get hasLoadingRebate;
  bool get hasLoadingInvitee;
  bool get hasLoadingSetReferralCode;
  bool get isFormValid;
  String? get invalidetReferralCodeMessage;

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReferralsStateCopyWith<ReferralsState> get copyWith =>
      _$ReferralsStateCopyWithImpl<ReferralsState>(
          this as ReferralsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReferralsState &&
            (identical(other.rebateInfo, rebateInfo) ||
                other.rebateInfo == rebateInfo) &&
            const DeepCollectionEquality()
                .equals(other.rebateList, rebateList) &&
            const DeepCollectionEquality()
                .equals(other.inviteeList, inviteeList) &&
            (identical(other.hasLoadingRebate, hasLoadingRebate) ||
                other.hasLoadingRebate == hasLoadingRebate) &&
            (identical(other.hasLoadingInvitee, hasLoadingInvitee) ||
                other.hasLoadingInvitee == hasLoadingInvitee) &&
            (identical(other.hasLoadingSetReferralCode,
                    hasLoadingSetReferralCode) ||
                other.hasLoadingSetReferralCode == hasLoadingSetReferralCode) &&
            (identical(other.isFormValid, isFormValid) ||
                other.isFormValid == isFormValid) &&
            (identical(other.invalidetReferralCodeMessage,
                    invalidetReferralCodeMessage) ||
                other.invalidetReferralCodeMessage ==
                    invalidetReferralCodeMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      rebateInfo,
      const DeepCollectionEquality().hash(rebateList),
      const DeepCollectionEquality().hash(inviteeList),
      hasLoadingRebate,
      hasLoadingInvitee,
      hasLoadingSetReferralCode,
      isFormValid,
      invalidetReferralCodeMessage);

  @override
  String toString() {
    return 'ReferralsState(rebateInfo: $rebateInfo, rebateList: $rebateList, inviteeList: $inviteeList, hasLoadingRebate: $hasLoadingRebate, hasLoadingInvitee: $hasLoadingInvitee, hasLoadingSetReferralCode: $hasLoadingSetReferralCode, isFormValid: $isFormValid, invalidetReferralCodeMessage: $invalidetReferralCodeMessage)';
  }
}

/// @nodoc
abstract mixin class $ReferralsStateCopyWith<$Res> {
  factory $ReferralsStateCopyWith(
          ReferralsState value, $Res Function(ReferralsState) _then) =
      _$ReferralsStateCopyWithImpl;
  @useResult
  $Res call(
      {RebateInfoItem rebateInfo,
      List<RebateListItemV3> rebateList,
      List<InviteeListItemV3> inviteeList,
      bool hasLoadingRebate,
      bool hasLoadingInvitee,
      bool hasLoadingSetReferralCode,
      bool isFormValid,
      String? invalidetReferralCodeMessage});

  $RebateInfoItemCopyWith<$Res> get rebateInfo;
}

/// @nodoc
class _$ReferralsStateCopyWithImpl<$Res>
    implements $ReferralsStateCopyWith<$Res> {
  _$ReferralsStateCopyWithImpl(this._self, this._then);

  final ReferralsState _self;
  final $Res Function(ReferralsState) _then;

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rebateInfo = null,
    Object? rebateList = null,
    Object? inviteeList = null,
    Object? hasLoadingRebate = null,
    Object? hasLoadingInvitee = null,
    Object? hasLoadingSetReferralCode = null,
    Object? isFormValid = null,
    Object? invalidetReferralCodeMessage = freezed,
  }) {
    return _then(_self.copyWith(
      rebateInfo: null == rebateInfo
          ? _self.rebateInfo
          : rebateInfo // ignore: cast_nullable_to_non_nullable
              as RebateInfoItem,
      rebateList: null == rebateList
          ? _self.rebateList
          : rebateList // ignore: cast_nullable_to_non_nullable
              as List<RebateListItemV3>,
      inviteeList: null == inviteeList
          ? _self.inviteeList
          : inviteeList // ignore: cast_nullable_to_non_nullable
              as List<InviteeListItemV3>,
      hasLoadingRebate: null == hasLoadingRebate
          ? _self.hasLoadingRebate
          : hasLoadingRebate // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInvitee: null == hasLoadingInvitee
          ? _self.hasLoadingInvitee
          : hasLoadingInvitee // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingSetReferralCode: null == hasLoadingSetReferralCode
          ? _self.hasLoadingSetReferralCode
          : hasLoadingSetReferralCode // ignore: cast_nullable_to_non_nullable
              as bool,
      isFormValid: null == isFormValid
          ? _self.isFormValid
          : isFormValid // ignore: cast_nullable_to_non_nullable
              as bool,
      invalidetReferralCodeMessage: freezed == invalidetReferralCodeMessage
          ? _self.invalidetReferralCodeMessage
          : invalidetReferralCodeMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RebateInfoItemCopyWith<$Res> get rebateInfo {
    return $RebateInfoItemCopyWith<$Res>(_self.rebateInfo, (value) {
      return _then(_self.copyWith(rebateInfo: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ReferralsState].
extension ReferralsStatePatterns on ReferralsState {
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
    TResult Function(_ReferralsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReferralsState() when $default != null:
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
    TResult Function(_ReferralsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralsState():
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
    TResult? Function(_ReferralsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralsState() when $default != null:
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
            RebateInfoItem rebateInfo,
            List<RebateListItemV3> rebateList,
            List<InviteeListItemV3> inviteeList,
            bool hasLoadingRebate,
            bool hasLoadingInvitee,
            bool hasLoadingSetReferralCode,
            bool isFormValid,
            String? invalidetReferralCodeMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReferralsState() when $default != null:
        return $default(
            _that.rebateInfo,
            _that.rebateList,
            _that.inviteeList,
            _that.hasLoadingRebate,
            _that.hasLoadingInvitee,
            _that.hasLoadingSetReferralCode,
            _that.isFormValid,
            _that.invalidetReferralCodeMessage);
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
            RebateInfoItem rebateInfo,
            List<RebateListItemV3> rebateList,
            List<InviteeListItemV3> inviteeList,
            bool hasLoadingRebate,
            bool hasLoadingInvitee,
            bool hasLoadingSetReferralCode,
            bool isFormValid,
            String? invalidetReferralCodeMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralsState():
        return $default(
            _that.rebateInfo,
            _that.rebateList,
            _that.inviteeList,
            _that.hasLoadingRebate,
            _that.hasLoadingInvitee,
            _that.hasLoadingSetReferralCode,
            _that.isFormValid,
            _that.invalidetReferralCodeMessage);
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
            RebateInfoItem rebateInfo,
            List<RebateListItemV3> rebateList,
            List<InviteeListItemV3> inviteeList,
            bool hasLoadingRebate,
            bool hasLoadingInvitee,
            bool hasLoadingSetReferralCode,
            bool isFormValid,
            String? invalidetReferralCodeMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReferralsState() when $default != null:
        return $default(
            _that.rebateInfo,
            _that.rebateList,
            _that.inviteeList,
            _that.hasLoadingRebate,
            _that.hasLoadingInvitee,
            _that.hasLoadingSetReferralCode,
            _that.isFormValid,
            _that.invalidetReferralCodeMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReferralsState implements ReferralsState {
  const _ReferralsState(
      {this.rebateInfo = const RebateInfoItem(),
      final List<RebateListItemV3> rebateList = const [],
      final List<InviteeListItemV3> inviteeList = const [],
      this.hasLoadingRebate = true,
      this.hasLoadingInvitee = true,
      this.hasLoadingSetReferralCode = false,
      this.isFormValid = false,
      this.invalidetReferralCodeMessage})
      : _rebateList = rebateList,
        _inviteeList = inviteeList;

  @override
  @JsonKey()
  final RebateInfoItem rebateInfo;
  final List<RebateListItemV3> _rebateList;
  @override
  @JsonKey()
  List<RebateListItemV3> get rebateList {
    if (_rebateList is EqualUnmodifiableListView) return _rebateList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rebateList);
  }

  final List<InviteeListItemV3> _inviteeList;
  @override
  @JsonKey()
  List<InviteeListItemV3> get inviteeList {
    if (_inviteeList is EqualUnmodifiableListView) return _inviteeList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inviteeList);
  }

  @override
  @JsonKey()
  final bool hasLoadingRebate;
  @override
  @JsonKey()
  final bool hasLoadingInvitee;
  @override
  @JsonKey()
  final bool hasLoadingSetReferralCode;
  @override
  @JsonKey()
  final bool isFormValid;
  @override
  final String? invalidetReferralCodeMessage;

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReferralsStateCopyWith<_ReferralsState> get copyWith =>
      __$ReferralsStateCopyWithImpl<_ReferralsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReferralsState &&
            (identical(other.rebateInfo, rebateInfo) ||
                other.rebateInfo == rebateInfo) &&
            const DeepCollectionEquality()
                .equals(other._rebateList, _rebateList) &&
            const DeepCollectionEquality()
                .equals(other._inviteeList, _inviteeList) &&
            (identical(other.hasLoadingRebate, hasLoadingRebate) ||
                other.hasLoadingRebate == hasLoadingRebate) &&
            (identical(other.hasLoadingInvitee, hasLoadingInvitee) ||
                other.hasLoadingInvitee == hasLoadingInvitee) &&
            (identical(other.hasLoadingSetReferralCode,
                    hasLoadingSetReferralCode) ||
                other.hasLoadingSetReferralCode == hasLoadingSetReferralCode) &&
            (identical(other.isFormValid, isFormValid) ||
                other.isFormValid == isFormValid) &&
            (identical(other.invalidetReferralCodeMessage,
                    invalidetReferralCodeMessage) ||
                other.invalidetReferralCodeMessage ==
                    invalidetReferralCodeMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      rebateInfo,
      const DeepCollectionEquality().hash(_rebateList),
      const DeepCollectionEquality().hash(_inviteeList),
      hasLoadingRebate,
      hasLoadingInvitee,
      hasLoadingSetReferralCode,
      isFormValid,
      invalidetReferralCodeMessage);

  @override
  String toString() {
    return 'ReferralsState(rebateInfo: $rebateInfo, rebateList: $rebateList, inviteeList: $inviteeList, hasLoadingRebate: $hasLoadingRebate, hasLoadingInvitee: $hasLoadingInvitee, hasLoadingSetReferralCode: $hasLoadingSetReferralCode, isFormValid: $isFormValid, invalidetReferralCodeMessage: $invalidetReferralCodeMessage)';
  }
}

/// @nodoc
abstract mixin class _$ReferralsStateCopyWith<$Res>
    implements $ReferralsStateCopyWith<$Res> {
  factory _$ReferralsStateCopyWith(
          _ReferralsState value, $Res Function(_ReferralsState) _then) =
      __$ReferralsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {RebateInfoItem rebateInfo,
      List<RebateListItemV3> rebateList,
      List<InviteeListItemV3> inviteeList,
      bool hasLoadingRebate,
      bool hasLoadingInvitee,
      bool hasLoadingSetReferralCode,
      bool isFormValid,
      String? invalidetReferralCodeMessage});

  @override
  $RebateInfoItemCopyWith<$Res> get rebateInfo;
}

/// @nodoc
class __$ReferralsStateCopyWithImpl<$Res>
    implements _$ReferralsStateCopyWith<$Res> {
  __$ReferralsStateCopyWithImpl(this._self, this._then);

  final _ReferralsState _self;
  final $Res Function(_ReferralsState) _then;

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? rebateInfo = null,
    Object? rebateList = null,
    Object? inviteeList = null,
    Object? hasLoadingRebate = null,
    Object? hasLoadingInvitee = null,
    Object? hasLoadingSetReferralCode = null,
    Object? isFormValid = null,
    Object? invalidetReferralCodeMessage = freezed,
  }) {
    return _then(_ReferralsState(
      rebateInfo: null == rebateInfo
          ? _self.rebateInfo
          : rebateInfo // ignore: cast_nullable_to_non_nullable
              as RebateInfoItem,
      rebateList: null == rebateList
          ? _self._rebateList
          : rebateList // ignore: cast_nullable_to_non_nullable
              as List<RebateListItemV3>,
      inviteeList: null == inviteeList
          ? _self._inviteeList
          : inviteeList // ignore: cast_nullable_to_non_nullable
              as List<InviteeListItemV3>,
      hasLoadingRebate: null == hasLoadingRebate
          ? _self.hasLoadingRebate
          : hasLoadingRebate // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInvitee: null == hasLoadingInvitee
          ? _self.hasLoadingInvitee
          : hasLoadingInvitee // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingSetReferralCode: null == hasLoadingSetReferralCode
          ? _self.hasLoadingSetReferralCode
          : hasLoadingSetReferralCode // ignore: cast_nullable_to_non_nullable
              as bool,
      isFormValid: null == isFormValid
          ? _self.isFormValid
          : isFormValid // ignore: cast_nullable_to_non_nullable
              as bool,
      invalidetReferralCodeMessage: freezed == invalidetReferralCodeMessage
          ? _self.invalidetReferralCodeMessage
          : invalidetReferralCodeMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of ReferralsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RebateInfoItemCopyWith<$Res> get rebateInfo {
    return $RebateInfoItemCopyWith<$Res>(_self.rebateInfo, (value) {
      return _then(_self.copyWith(rebateInfo: value));
    });
  }
}

// dart format on
