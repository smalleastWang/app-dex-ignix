// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardState {
  PublicDailyStatus get dailyStatus;
  List<PublicRankRebateItem> get rankRebateList;
  List<PublicRankAccountItem> get rankAccountList;
  List<PublicRankAccountItem> get rankAccountListWith1D;
  List<PublicRankAccountItem> get rankAccountListWith7D;
  List<PublicRankAccountItem> get rankAccountListWith1M;
  List<PublicRankPositionItem> get rankPositionList;
  List<PublicRankPositionItem> get rankPositionListWith1D;
  List<PublicRankPositionItem> get rankPositionListWith7D;
  List<PublicRankPositionItem> get rankPositionListWith1M;
  List<PublicRankContestItem> get rankContestList;
  bool get hasLoadingRankRebateList;
  bool get hasLoadingRankAccount;
  bool get hasLoadingRankAccountWith1D;
  bool get hasLoadingRankAccountWith7D;
  bool get hasLoadingRankAccountWith1M;
  bool get hasLoadingRankPositionList;
  bool get hasLoadingRankPositionListWith1D;
  bool get hasLoadingRankPositionListWith7D;
  bool get hasLoadingRankPositionListWith1M;
  bool get hasLoadingRankContestList;

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LeaderboardStateCopyWith<LeaderboardState> get copyWith =>
      _$LeaderboardStateCopyWithImpl<LeaderboardState>(
          this as LeaderboardState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LeaderboardState &&
            (identical(other.dailyStatus, dailyStatus) ||
                other.dailyStatus == dailyStatus) &&
            const DeepCollectionEquality()
                .equals(other.rankRebateList, rankRebateList) &&
            const DeepCollectionEquality()
                .equals(other.rankAccountList, rankAccountList) &&
            const DeepCollectionEquality()
                .equals(other.rankAccountListWith1D, rankAccountListWith1D) &&
            const DeepCollectionEquality()
                .equals(other.rankAccountListWith7D, rankAccountListWith7D) &&
            const DeepCollectionEquality()
                .equals(other.rankAccountListWith1M, rankAccountListWith1M) &&
            const DeepCollectionEquality()
                .equals(other.rankPositionList, rankPositionList) &&
            const DeepCollectionEquality()
                .equals(other.rankPositionListWith1D, rankPositionListWith1D) &&
            const DeepCollectionEquality()
                .equals(other.rankPositionListWith7D, rankPositionListWith7D) &&
            const DeepCollectionEquality()
                .equals(other.rankPositionListWith1M, rankPositionListWith1M) &&
            const DeepCollectionEquality()
                .equals(other.rankContestList, rankContestList) &&
            (identical(other.hasLoadingRankRebateList, hasLoadingRankRebateList) ||
                other.hasLoadingRankRebateList == hasLoadingRankRebateList) &&
            (identical(other.hasLoadingRankAccount, hasLoadingRankAccount) ||
                other.hasLoadingRankAccount == hasLoadingRankAccount) &&
            (identical(other.hasLoadingRankAccountWith1D, hasLoadingRankAccountWith1D) ||
                other.hasLoadingRankAccountWith1D ==
                    hasLoadingRankAccountWith1D) &&
            (identical(other.hasLoadingRankAccountWith7D, hasLoadingRankAccountWith7D) ||
                other.hasLoadingRankAccountWith7D ==
                    hasLoadingRankAccountWith7D) &&
            (identical(other.hasLoadingRankAccountWith1M, hasLoadingRankAccountWith1M) ||
                other.hasLoadingRankAccountWith1M ==
                    hasLoadingRankAccountWith1M) &&
            (identical(other.hasLoadingRankPositionList, hasLoadingRankPositionList) ||
                other.hasLoadingRankPositionList ==
                    hasLoadingRankPositionList) &&
            (identical(other.hasLoadingRankPositionListWith1D, hasLoadingRankPositionListWith1D) ||
                other.hasLoadingRankPositionListWith1D ==
                    hasLoadingRankPositionListWith1D) &&
            (identical(other.hasLoadingRankPositionListWith7D, hasLoadingRankPositionListWith7D) ||
                other.hasLoadingRankPositionListWith7D ==
                    hasLoadingRankPositionListWith7D) &&
            (identical(other.hasLoadingRankPositionListWith1M,
                    hasLoadingRankPositionListWith1M) ||
                other.hasLoadingRankPositionListWith1M ==
                    hasLoadingRankPositionListWith1M) &&
            (identical(
                    other.hasLoadingRankContestList, hasLoadingRankContestList) ||
                other.hasLoadingRankContestList == hasLoadingRankContestList));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        dailyStatus,
        const DeepCollectionEquality().hash(rankRebateList),
        const DeepCollectionEquality().hash(rankAccountList),
        const DeepCollectionEquality().hash(rankAccountListWith1D),
        const DeepCollectionEquality().hash(rankAccountListWith7D),
        const DeepCollectionEquality().hash(rankAccountListWith1M),
        const DeepCollectionEquality().hash(rankPositionList),
        const DeepCollectionEquality().hash(rankPositionListWith1D),
        const DeepCollectionEquality().hash(rankPositionListWith7D),
        const DeepCollectionEquality().hash(rankPositionListWith1M),
        const DeepCollectionEquality().hash(rankContestList),
        hasLoadingRankRebateList,
        hasLoadingRankAccount,
        hasLoadingRankAccountWith1D,
        hasLoadingRankAccountWith7D,
        hasLoadingRankAccountWith1M,
        hasLoadingRankPositionList,
        hasLoadingRankPositionListWith1D,
        hasLoadingRankPositionListWith7D,
        hasLoadingRankPositionListWith1M,
        hasLoadingRankContestList
      ]);

  @override
  String toString() {
    return 'LeaderboardState(dailyStatus: $dailyStatus, rankRebateList: $rankRebateList, rankAccountList: $rankAccountList, rankAccountListWith1D: $rankAccountListWith1D, rankAccountListWith7D: $rankAccountListWith7D, rankAccountListWith1M: $rankAccountListWith1M, rankPositionList: $rankPositionList, rankPositionListWith1D: $rankPositionListWith1D, rankPositionListWith7D: $rankPositionListWith7D, rankPositionListWith1M: $rankPositionListWith1M, rankContestList: $rankContestList, hasLoadingRankRebateList: $hasLoadingRankRebateList, hasLoadingRankAccount: $hasLoadingRankAccount, hasLoadingRankAccountWith1D: $hasLoadingRankAccountWith1D, hasLoadingRankAccountWith7D: $hasLoadingRankAccountWith7D, hasLoadingRankAccountWith1M: $hasLoadingRankAccountWith1M, hasLoadingRankPositionList: $hasLoadingRankPositionList, hasLoadingRankPositionListWith1D: $hasLoadingRankPositionListWith1D, hasLoadingRankPositionListWith7D: $hasLoadingRankPositionListWith7D, hasLoadingRankPositionListWith1M: $hasLoadingRankPositionListWith1M, hasLoadingRankContestList: $hasLoadingRankContestList)';
  }
}

/// @nodoc
abstract mixin class $LeaderboardStateCopyWith<$Res> {
  factory $LeaderboardStateCopyWith(
          LeaderboardState value, $Res Function(LeaderboardState) _then) =
      _$LeaderboardStateCopyWithImpl;
  @useResult
  $Res call(
      {PublicDailyStatus dailyStatus,
      List<PublicRankRebateItem> rankRebateList,
      List<PublicRankAccountItem> rankAccountList,
      List<PublicRankAccountItem> rankAccountListWith1D,
      List<PublicRankAccountItem> rankAccountListWith7D,
      List<PublicRankAccountItem> rankAccountListWith1M,
      List<PublicRankPositionItem> rankPositionList,
      List<PublicRankPositionItem> rankPositionListWith1D,
      List<PublicRankPositionItem> rankPositionListWith7D,
      List<PublicRankPositionItem> rankPositionListWith1M,
      List<PublicRankContestItem> rankContestList,
      bool hasLoadingRankRebateList,
      bool hasLoadingRankAccount,
      bool hasLoadingRankAccountWith1D,
      bool hasLoadingRankAccountWith7D,
      bool hasLoadingRankAccountWith1M,
      bool hasLoadingRankPositionList,
      bool hasLoadingRankPositionListWith1D,
      bool hasLoadingRankPositionListWith7D,
      bool hasLoadingRankPositionListWith1M,
      bool hasLoadingRankContestList});

  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
}

/// @nodoc
class _$LeaderboardStateCopyWithImpl<$Res>
    implements $LeaderboardStateCopyWith<$Res> {
  _$LeaderboardStateCopyWithImpl(this._self, this._then);

  final LeaderboardState _self;
  final $Res Function(LeaderboardState) _then;

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyStatus = null,
    Object? rankRebateList = null,
    Object? rankAccountList = null,
    Object? rankAccountListWith1D = null,
    Object? rankAccountListWith7D = null,
    Object? rankAccountListWith1M = null,
    Object? rankPositionList = null,
    Object? rankPositionListWith1D = null,
    Object? rankPositionListWith7D = null,
    Object? rankPositionListWith1M = null,
    Object? rankContestList = null,
    Object? hasLoadingRankRebateList = null,
    Object? hasLoadingRankAccount = null,
    Object? hasLoadingRankAccountWith1D = null,
    Object? hasLoadingRankAccountWith7D = null,
    Object? hasLoadingRankAccountWith1M = null,
    Object? hasLoadingRankPositionList = null,
    Object? hasLoadingRankPositionListWith1D = null,
    Object? hasLoadingRankPositionListWith7D = null,
    Object? hasLoadingRankPositionListWith1M = null,
    Object? hasLoadingRankContestList = null,
  }) {
    return _then(_self.copyWith(
      dailyStatus: null == dailyStatus
          ? _self.dailyStatus
          : dailyStatus // ignore: cast_nullable_to_non_nullable
              as PublicDailyStatus,
      rankRebateList: null == rankRebateList
          ? _self.rankRebateList
          : rankRebateList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankRebateItem>,
      rankAccountList: null == rankAccountList
          ? _self.rankAccountList
          : rankAccountList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith1D: null == rankAccountListWith1D
          ? _self.rankAccountListWith1D
          : rankAccountListWith1D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith7D: null == rankAccountListWith7D
          ? _self.rankAccountListWith7D
          : rankAccountListWith7D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith1M: null == rankAccountListWith1M
          ? _self.rankAccountListWith1M
          : rankAccountListWith1M // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankPositionList: null == rankPositionList
          ? _self.rankPositionList
          : rankPositionList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith1D: null == rankPositionListWith1D
          ? _self.rankPositionListWith1D
          : rankPositionListWith1D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith7D: null == rankPositionListWith7D
          ? _self.rankPositionListWith7D
          : rankPositionListWith7D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith1M: null == rankPositionListWith1M
          ? _self.rankPositionListWith1M
          : rankPositionListWith1M // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankContestList: null == rankContestList
          ? _self.rankContestList
          : rankContestList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankContestItem>,
      hasLoadingRankRebateList: null == hasLoadingRankRebateList
          ? _self.hasLoadingRankRebateList
          : hasLoadingRankRebateList // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccount: null == hasLoadingRankAccount
          ? _self.hasLoadingRankAccount
          : hasLoadingRankAccount // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith1D: null == hasLoadingRankAccountWith1D
          ? _self.hasLoadingRankAccountWith1D
          : hasLoadingRankAccountWith1D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith7D: null == hasLoadingRankAccountWith7D
          ? _self.hasLoadingRankAccountWith7D
          : hasLoadingRankAccountWith7D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith1M: null == hasLoadingRankAccountWith1M
          ? _self.hasLoadingRankAccountWith1M
          : hasLoadingRankAccountWith1M // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionList: null == hasLoadingRankPositionList
          ? _self.hasLoadingRankPositionList
          : hasLoadingRankPositionList // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith1D: null == hasLoadingRankPositionListWith1D
          ? _self.hasLoadingRankPositionListWith1D
          : hasLoadingRankPositionListWith1D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith7D: null == hasLoadingRankPositionListWith7D
          ? _self.hasLoadingRankPositionListWith7D
          : hasLoadingRankPositionListWith7D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith1M: null == hasLoadingRankPositionListWith1M
          ? _self.hasLoadingRankPositionListWith1M
          : hasLoadingRankPositionListWith1M // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankContestList: null == hasLoadingRankContestList
          ? _self.hasLoadingRankContestList
          : hasLoadingRankContestList // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicDailyStatusCopyWith<$Res> get dailyStatus {
    return $PublicDailyStatusCopyWith<$Res>(_self.dailyStatus, (value) {
      return _then(_self.copyWith(dailyStatus: value));
    });
  }
}

/// Adds pattern-matching-related methods to [LeaderboardState].
extension LeaderboardStatePatterns on LeaderboardState {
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
    TResult Function(_LeaderboardState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState() when $default != null:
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
    TResult Function(_LeaderboardState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState():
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
    TResult? Function(_LeaderboardState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState() when $default != null:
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
            PublicDailyStatus dailyStatus,
            List<PublicRankRebateItem> rankRebateList,
            List<PublicRankAccountItem> rankAccountList,
            List<PublicRankAccountItem> rankAccountListWith1D,
            List<PublicRankAccountItem> rankAccountListWith7D,
            List<PublicRankAccountItem> rankAccountListWith1M,
            List<PublicRankPositionItem> rankPositionList,
            List<PublicRankPositionItem> rankPositionListWith1D,
            List<PublicRankPositionItem> rankPositionListWith7D,
            List<PublicRankPositionItem> rankPositionListWith1M,
            List<PublicRankContestItem> rankContestList,
            bool hasLoadingRankRebateList,
            bool hasLoadingRankAccount,
            bool hasLoadingRankAccountWith1D,
            bool hasLoadingRankAccountWith7D,
            bool hasLoadingRankAccountWith1M,
            bool hasLoadingRankPositionList,
            bool hasLoadingRankPositionListWith1D,
            bool hasLoadingRankPositionListWith7D,
            bool hasLoadingRankPositionListWith1M,
            bool hasLoadingRankContestList)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState() when $default != null:
        return $default(
            _that.dailyStatus,
            _that.rankRebateList,
            _that.rankAccountList,
            _that.rankAccountListWith1D,
            _that.rankAccountListWith7D,
            _that.rankAccountListWith1M,
            _that.rankPositionList,
            _that.rankPositionListWith1D,
            _that.rankPositionListWith7D,
            _that.rankPositionListWith1M,
            _that.rankContestList,
            _that.hasLoadingRankRebateList,
            _that.hasLoadingRankAccount,
            _that.hasLoadingRankAccountWith1D,
            _that.hasLoadingRankAccountWith7D,
            _that.hasLoadingRankAccountWith1M,
            _that.hasLoadingRankPositionList,
            _that.hasLoadingRankPositionListWith1D,
            _that.hasLoadingRankPositionListWith7D,
            _that.hasLoadingRankPositionListWith1M,
            _that.hasLoadingRankContestList);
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
            PublicDailyStatus dailyStatus,
            List<PublicRankRebateItem> rankRebateList,
            List<PublicRankAccountItem> rankAccountList,
            List<PublicRankAccountItem> rankAccountListWith1D,
            List<PublicRankAccountItem> rankAccountListWith7D,
            List<PublicRankAccountItem> rankAccountListWith1M,
            List<PublicRankPositionItem> rankPositionList,
            List<PublicRankPositionItem> rankPositionListWith1D,
            List<PublicRankPositionItem> rankPositionListWith7D,
            List<PublicRankPositionItem> rankPositionListWith1M,
            List<PublicRankContestItem> rankContestList,
            bool hasLoadingRankRebateList,
            bool hasLoadingRankAccount,
            bool hasLoadingRankAccountWith1D,
            bool hasLoadingRankAccountWith7D,
            bool hasLoadingRankAccountWith1M,
            bool hasLoadingRankPositionList,
            bool hasLoadingRankPositionListWith1D,
            bool hasLoadingRankPositionListWith7D,
            bool hasLoadingRankPositionListWith1M,
            bool hasLoadingRankContestList)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState():
        return $default(
            _that.dailyStatus,
            _that.rankRebateList,
            _that.rankAccountList,
            _that.rankAccountListWith1D,
            _that.rankAccountListWith7D,
            _that.rankAccountListWith1M,
            _that.rankPositionList,
            _that.rankPositionListWith1D,
            _that.rankPositionListWith7D,
            _that.rankPositionListWith1M,
            _that.rankContestList,
            _that.hasLoadingRankRebateList,
            _that.hasLoadingRankAccount,
            _that.hasLoadingRankAccountWith1D,
            _that.hasLoadingRankAccountWith7D,
            _that.hasLoadingRankAccountWith1M,
            _that.hasLoadingRankPositionList,
            _that.hasLoadingRankPositionListWith1D,
            _that.hasLoadingRankPositionListWith7D,
            _that.hasLoadingRankPositionListWith1M,
            _that.hasLoadingRankContestList);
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
            PublicDailyStatus dailyStatus,
            List<PublicRankRebateItem> rankRebateList,
            List<PublicRankAccountItem> rankAccountList,
            List<PublicRankAccountItem> rankAccountListWith1D,
            List<PublicRankAccountItem> rankAccountListWith7D,
            List<PublicRankAccountItem> rankAccountListWith1M,
            List<PublicRankPositionItem> rankPositionList,
            List<PublicRankPositionItem> rankPositionListWith1D,
            List<PublicRankPositionItem> rankPositionListWith7D,
            List<PublicRankPositionItem> rankPositionListWith1M,
            List<PublicRankContestItem> rankContestList,
            bool hasLoadingRankRebateList,
            bool hasLoadingRankAccount,
            bool hasLoadingRankAccountWith1D,
            bool hasLoadingRankAccountWith7D,
            bool hasLoadingRankAccountWith1M,
            bool hasLoadingRankPositionList,
            bool hasLoadingRankPositionListWith1D,
            bool hasLoadingRankPositionListWith7D,
            bool hasLoadingRankPositionListWith1M,
            bool hasLoadingRankContestList)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeaderboardState() when $default != null:
        return $default(
            _that.dailyStatus,
            _that.rankRebateList,
            _that.rankAccountList,
            _that.rankAccountListWith1D,
            _that.rankAccountListWith7D,
            _that.rankAccountListWith1M,
            _that.rankPositionList,
            _that.rankPositionListWith1D,
            _that.rankPositionListWith7D,
            _that.rankPositionListWith1M,
            _that.rankContestList,
            _that.hasLoadingRankRebateList,
            _that.hasLoadingRankAccount,
            _that.hasLoadingRankAccountWith1D,
            _that.hasLoadingRankAccountWith7D,
            _that.hasLoadingRankAccountWith1M,
            _that.hasLoadingRankPositionList,
            _that.hasLoadingRankPositionListWith1D,
            _that.hasLoadingRankPositionListWith7D,
            _that.hasLoadingRankPositionListWith1M,
            _that.hasLoadingRankContestList);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LeaderboardState implements LeaderboardState {
  const _LeaderboardState(
      {this.dailyStatus = const PublicDailyStatus(),
      final List<PublicRankRebateItem> rankRebateList = const [],
      final List<PublicRankAccountItem> rankAccountList = const [],
      final List<PublicRankAccountItem> rankAccountListWith1D = const [],
      final List<PublicRankAccountItem> rankAccountListWith7D = const [],
      final List<PublicRankAccountItem> rankAccountListWith1M = const [],
      final List<PublicRankPositionItem> rankPositionList = const [],
      final List<PublicRankPositionItem> rankPositionListWith1D = const [],
      final List<PublicRankPositionItem> rankPositionListWith7D = const [],
      final List<PublicRankPositionItem> rankPositionListWith1M = const [],
      final List<PublicRankContestItem> rankContestList = const [],
      this.hasLoadingRankRebateList = true,
      this.hasLoadingRankAccount = true,
      this.hasLoadingRankAccountWith1D = true,
      this.hasLoadingRankAccountWith7D = true,
      this.hasLoadingRankAccountWith1M = true,
      this.hasLoadingRankPositionList = true,
      this.hasLoadingRankPositionListWith1D = true,
      this.hasLoadingRankPositionListWith7D = true,
      this.hasLoadingRankPositionListWith1M = true,
      this.hasLoadingRankContestList = true})
      : _rankRebateList = rankRebateList,
        _rankAccountList = rankAccountList,
        _rankAccountListWith1D = rankAccountListWith1D,
        _rankAccountListWith7D = rankAccountListWith7D,
        _rankAccountListWith1M = rankAccountListWith1M,
        _rankPositionList = rankPositionList,
        _rankPositionListWith1D = rankPositionListWith1D,
        _rankPositionListWith7D = rankPositionListWith7D,
        _rankPositionListWith1M = rankPositionListWith1M,
        _rankContestList = rankContestList;

  @override
  @JsonKey()
  final PublicDailyStatus dailyStatus;
  final List<PublicRankRebateItem> _rankRebateList;
  @override
  @JsonKey()
  List<PublicRankRebateItem> get rankRebateList {
    if (_rankRebateList is EqualUnmodifiableListView) return _rankRebateList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankRebateList);
  }

  final List<PublicRankAccountItem> _rankAccountList;
  @override
  @JsonKey()
  List<PublicRankAccountItem> get rankAccountList {
    if (_rankAccountList is EqualUnmodifiableListView) return _rankAccountList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankAccountList);
  }

  final List<PublicRankAccountItem> _rankAccountListWith1D;
  @override
  @JsonKey()
  List<PublicRankAccountItem> get rankAccountListWith1D {
    if (_rankAccountListWith1D is EqualUnmodifiableListView)
      return _rankAccountListWith1D;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankAccountListWith1D);
  }

  final List<PublicRankAccountItem> _rankAccountListWith7D;
  @override
  @JsonKey()
  List<PublicRankAccountItem> get rankAccountListWith7D {
    if (_rankAccountListWith7D is EqualUnmodifiableListView)
      return _rankAccountListWith7D;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankAccountListWith7D);
  }

  final List<PublicRankAccountItem> _rankAccountListWith1M;
  @override
  @JsonKey()
  List<PublicRankAccountItem> get rankAccountListWith1M {
    if (_rankAccountListWith1M is EqualUnmodifiableListView)
      return _rankAccountListWith1M;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankAccountListWith1M);
  }

  final List<PublicRankPositionItem> _rankPositionList;
  @override
  @JsonKey()
  List<PublicRankPositionItem> get rankPositionList {
    if (_rankPositionList is EqualUnmodifiableListView)
      return _rankPositionList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankPositionList);
  }

  final List<PublicRankPositionItem> _rankPositionListWith1D;
  @override
  @JsonKey()
  List<PublicRankPositionItem> get rankPositionListWith1D {
    if (_rankPositionListWith1D is EqualUnmodifiableListView)
      return _rankPositionListWith1D;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankPositionListWith1D);
  }

  final List<PublicRankPositionItem> _rankPositionListWith7D;
  @override
  @JsonKey()
  List<PublicRankPositionItem> get rankPositionListWith7D {
    if (_rankPositionListWith7D is EqualUnmodifiableListView)
      return _rankPositionListWith7D;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankPositionListWith7D);
  }

  final List<PublicRankPositionItem> _rankPositionListWith1M;
  @override
  @JsonKey()
  List<PublicRankPositionItem> get rankPositionListWith1M {
    if (_rankPositionListWith1M is EqualUnmodifiableListView)
      return _rankPositionListWith1M;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankPositionListWith1M);
  }

  final List<PublicRankContestItem> _rankContestList;
  @override
  @JsonKey()
  List<PublicRankContestItem> get rankContestList {
    if (_rankContestList is EqualUnmodifiableListView) return _rankContestList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rankContestList);
  }

  @override
  @JsonKey()
  final bool hasLoadingRankRebateList;
  @override
  @JsonKey()
  final bool hasLoadingRankAccount;
  @override
  @JsonKey()
  final bool hasLoadingRankAccountWith1D;
  @override
  @JsonKey()
  final bool hasLoadingRankAccountWith7D;
  @override
  @JsonKey()
  final bool hasLoadingRankAccountWith1M;
  @override
  @JsonKey()
  final bool hasLoadingRankPositionList;
  @override
  @JsonKey()
  final bool hasLoadingRankPositionListWith1D;
  @override
  @JsonKey()
  final bool hasLoadingRankPositionListWith7D;
  @override
  @JsonKey()
  final bool hasLoadingRankPositionListWith1M;
  @override
  @JsonKey()
  final bool hasLoadingRankContestList;

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LeaderboardStateCopyWith<_LeaderboardState> get copyWith =>
      __$LeaderboardStateCopyWithImpl<_LeaderboardState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LeaderboardState &&
            (identical(other.dailyStatus, dailyStatus) ||
                other.dailyStatus == dailyStatus) &&
            const DeepCollectionEquality()
                .equals(other._rankRebateList, _rankRebateList) &&
            const DeepCollectionEquality()
                .equals(other._rankAccountList, _rankAccountList) &&
            const DeepCollectionEquality()
                .equals(other._rankAccountListWith1D, _rankAccountListWith1D) &&
            const DeepCollectionEquality()
                .equals(other._rankAccountListWith7D, _rankAccountListWith7D) &&
            const DeepCollectionEquality()
                .equals(other._rankAccountListWith1M, _rankAccountListWith1M) &&
            const DeepCollectionEquality()
                .equals(other._rankPositionList, _rankPositionList) &&
            const DeepCollectionEquality().equals(
                other._rankPositionListWith1D, _rankPositionListWith1D) &&
            const DeepCollectionEquality().equals(
                other._rankPositionListWith7D, _rankPositionListWith7D) &&
            const DeepCollectionEquality().equals(
                other._rankPositionListWith1M, _rankPositionListWith1M) &&
            const DeepCollectionEquality()
                .equals(other._rankContestList, _rankContestList) &&
            (identical(other.hasLoadingRankRebateList, hasLoadingRankRebateList) ||
                other.hasLoadingRankRebateList == hasLoadingRankRebateList) &&
            (identical(other.hasLoadingRankAccount, hasLoadingRankAccount) ||
                other.hasLoadingRankAccount == hasLoadingRankAccount) &&
            (identical(other.hasLoadingRankAccountWith1D, hasLoadingRankAccountWith1D) ||
                other.hasLoadingRankAccountWith1D ==
                    hasLoadingRankAccountWith1D) &&
            (identical(other.hasLoadingRankAccountWith7D, hasLoadingRankAccountWith7D) ||
                other.hasLoadingRankAccountWith7D ==
                    hasLoadingRankAccountWith7D) &&
            (identical(other.hasLoadingRankAccountWith1M, hasLoadingRankAccountWith1M) ||
                other.hasLoadingRankAccountWith1M ==
                    hasLoadingRankAccountWith1M) &&
            (identical(other.hasLoadingRankPositionList, hasLoadingRankPositionList) ||
                other.hasLoadingRankPositionList ==
                    hasLoadingRankPositionList) &&
            (identical(other.hasLoadingRankPositionListWith1D, hasLoadingRankPositionListWith1D) ||
                other.hasLoadingRankPositionListWith1D ==
                    hasLoadingRankPositionListWith1D) &&
            (identical(other.hasLoadingRankPositionListWith7D, hasLoadingRankPositionListWith7D) ||
                other.hasLoadingRankPositionListWith7D ==
                    hasLoadingRankPositionListWith7D) &&
            (identical(other.hasLoadingRankPositionListWith1M,
                    hasLoadingRankPositionListWith1M) ||
                other.hasLoadingRankPositionListWith1M ==
                    hasLoadingRankPositionListWith1M) &&
            (identical(
                    other.hasLoadingRankContestList, hasLoadingRankContestList) ||
                other.hasLoadingRankContestList == hasLoadingRankContestList));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        dailyStatus,
        const DeepCollectionEquality().hash(_rankRebateList),
        const DeepCollectionEquality().hash(_rankAccountList),
        const DeepCollectionEquality().hash(_rankAccountListWith1D),
        const DeepCollectionEquality().hash(_rankAccountListWith7D),
        const DeepCollectionEquality().hash(_rankAccountListWith1M),
        const DeepCollectionEquality().hash(_rankPositionList),
        const DeepCollectionEquality().hash(_rankPositionListWith1D),
        const DeepCollectionEquality().hash(_rankPositionListWith7D),
        const DeepCollectionEquality().hash(_rankPositionListWith1M),
        const DeepCollectionEquality().hash(_rankContestList),
        hasLoadingRankRebateList,
        hasLoadingRankAccount,
        hasLoadingRankAccountWith1D,
        hasLoadingRankAccountWith7D,
        hasLoadingRankAccountWith1M,
        hasLoadingRankPositionList,
        hasLoadingRankPositionListWith1D,
        hasLoadingRankPositionListWith7D,
        hasLoadingRankPositionListWith1M,
        hasLoadingRankContestList
      ]);

  @override
  String toString() {
    return 'LeaderboardState(dailyStatus: $dailyStatus, rankRebateList: $rankRebateList, rankAccountList: $rankAccountList, rankAccountListWith1D: $rankAccountListWith1D, rankAccountListWith7D: $rankAccountListWith7D, rankAccountListWith1M: $rankAccountListWith1M, rankPositionList: $rankPositionList, rankPositionListWith1D: $rankPositionListWith1D, rankPositionListWith7D: $rankPositionListWith7D, rankPositionListWith1M: $rankPositionListWith1M, rankContestList: $rankContestList, hasLoadingRankRebateList: $hasLoadingRankRebateList, hasLoadingRankAccount: $hasLoadingRankAccount, hasLoadingRankAccountWith1D: $hasLoadingRankAccountWith1D, hasLoadingRankAccountWith7D: $hasLoadingRankAccountWith7D, hasLoadingRankAccountWith1M: $hasLoadingRankAccountWith1M, hasLoadingRankPositionList: $hasLoadingRankPositionList, hasLoadingRankPositionListWith1D: $hasLoadingRankPositionListWith1D, hasLoadingRankPositionListWith7D: $hasLoadingRankPositionListWith7D, hasLoadingRankPositionListWith1M: $hasLoadingRankPositionListWith1M, hasLoadingRankContestList: $hasLoadingRankContestList)';
  }
}

/// @nodoc
abstract mixin class _$LeaderboardStateCopyWith<$Res>
    implements $LeaderboardStateCopyWith<$Res> {
  factory _$LeaderboardStateCopyWith(
          _LeaderboardState value, $Res Function(_LeaderboardState) _then) =
      __$LeaderboardStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PublicDailyStatus dailyStatus,
      List<PublicRankRebateItem> rankRebateList,
      List<PublicRankAccountItem> rankAccountList,
      List<PublicRankAccountItem> rankAccountListWith1D,
      List<PublicRankAccountItem> rankAccountListWith7D,
      List<PublicRankAccountItem> rankAccountListWith1M,
      List<PublicRankPositionItem> rankPositionList,
      List<PublicRankPositionItem> rankPositionListWith1D,
      List<PublicRankPositionItem> rankPositionListWith7D,
      List<PublicRankPositionItem> rankPositionListWith1M,
      List<PublicRankContestItem> rankContestList,
      bool hasLoadingRankRebateList,
      bool hasLoadingRankAccount,
      bool hasLoadingRankAccountWith1D,
      bool hasLoadingRankAccountWith7D,
      bool hasLoadingRankAccountWith1M,
      bool hasLoadingRankPositionList,
      bool hasLoadingRankPositionListWith1D,
      bool hasLoadingRankPositionListWith7D,
      bool hasLoadingRankPositionListWith1M,
      bool hasLoadingRankContestList});

  @override
  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
}

/// @nodoc
class __$LeaderboardStateCopyWithImpl<$Res>
    implements _$LeaderboardStateCopyWith<$Res> {
  __$LeaderboardStateCopyWithImpl(this._self, this._then);

  final _LeaderboardState _self;
  final $Res Function(_LeaderboardState) _then;

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dailyStatus = null,
    Object? rankRebateList = null,
    Object? rankAccountList = null,
    Object? rankAccountListWith1D = null,
    Object? rankAccountListWith7D = null,
    Object? rankAccountListWith1M = null,
    Object? rankPositionList = null,
    Object? rankPositionListWith1D = null,
    Object? rankPositionListWith7D = null,
    Object? rankPositionListWith1M = null,
    Object? rankContestList = null,
    Object? hasLoadingRankRebateList = null,
    Object? hasLoadingRankAccount = null,
    Object? hasLoadingRankAccountWith1D = null,
    Object? hasLoadingRankAccountWith7D = null,
    Object? hasLoadingRankAccountWith1M = null,
    Object? hasLoadingRankPositionList = null,
    Object? hasLoadingRankPositionListWith1D = null,
    Object? hasLoadingRankPositionListWith7D = null,
    Object? hasLoadingRankPositionListWith1M = null,
    Object? hasLoadingRankContestList = null,
  }) {
    return _then(_LeaderboardState(
      dailyStatus: null == dailyStatus
          ? _self.dailyStatus
          : dailyStatus // ignore: cast_nullable_to_non_nullable
              as PublicDailyStatus,
      rankRebateList: null == rankRebateList
          ? _self._rankRebateList
          : rankRebateList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankRebateItem>,
      rankAccountList: null == rankAccountList
          ? _self._rankAccountList
          : rankAccountList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith1D: null == rankAccountListWith1D
          ? _self._rankAccountListWith1D
          : rankAccountListWith1D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith7D: null == rankAccountListWith7D
          ? _self._rankAccountListWith7D
          : rankAccountListWith7D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankAccountListWith1M: null == rankAccountListWith1M
          ? _self._rankAccountListWith1M
          : rankAccountListWith1M // ignore: cast_nullable_to_non_nullable
              as List<PublicRankAccountItem>,
      rankPositionList: null == rankPositionList
          ? _self._rankPositionList
          : rankPositionList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith1D: null == rankPositionListWith1D
          ? _self._rankPositionListWith1D
          : rankPositionListWith1D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith7D: null == rankPositionListWith7D
          ? _self._rankPositionListWith7D
          : rankPositionListWith7D // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankPositionListWith1M: null == rankPositionListWith1M
          ? _self._rankPositionListWith1M
          : rankPositionListWith1M // ignore: cast_nullable_to_non_nullable
              as List<PublicRankPositionItem>,
      rankContestList: null == rankContestList
          ? _self._rankContestList
          : rankContestList // ignore: cast_nullable_to_non_nullable
              as List<PublicRankContestItem>,
      hasLoadingRankRebateList: null == hasLoadingRankRebateList
          ? _self.hasLoadingRankRebateList
          : hasLoadingRankRebateList // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccount: null == hasLoadingRankAccount
          ? _self.hasLoadingRankAccount
          : hasLoadingRankAccount // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith1D: null == hasLoadingRankAccountWith1D
          ? _self.hasLoadingRankAccountWith1D
          : hasLoadingRankAccountWith1D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith7D: null == hasLoadingRankAccountWith7D
          ? _self.hasLoadingRankAccountWith7D
          : hasLoadingRankAccountWith7D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankAccountWith1M: null == hasLoadingRankAccountWith1M
          ? _self.hasLoadingRankAccountWith1M
          : hasLoadingRankAccountWith1M // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionList: null == hasLoadingRankPositionList
          ? _self.hasLoadingRankPositionList
          : hasLoadingRankPositionList // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith1D: null == hasLoadingRankPositionListWith1D
          ? _self.hasLoadingRankPositionListWith1D
          : hasLoadingRankPositionListWith1D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith7D: null == hasLoadingRankPositionListWith7D
          ? _self.hasLoadingRankPositionListWith7D
          : hasLoadingRankPositionListWith7D // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankPositionListWith1M: null == hasLoadingRankPositionListWith1M
          ? _self.hasLoadingRankPositionListWith1M
          : hasLoadingRankPositionListWith1M // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingRankContestList: null == hasLoadingRankContestList
          ? _self.hasLoadingRankContestList
          : hasLoadingRankContestList // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of LeaderboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicDailyStatusCopyWith<$Res> get dailyStatus {
    return $PublicDailyStatusCopyWith<$Res>(_self.dailyStatus, (value) {
      return _then(_self.copyWith(dailyStatus: value));
    });
  }
}

// dart format on
