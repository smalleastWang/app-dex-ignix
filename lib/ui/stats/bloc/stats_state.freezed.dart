// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatsState {
  PublicDailyStatus get dailyStatus;
  PublicPlatformStatus get platformStatus;
  List<PairProfitItem> get pairProfitPublicList;
  List<PairProfitItem> get pairProfitAccountList;
  bool get hasLoadingPairsProfitPublic;
  bool get hasLoadingPairsProfitAccount;
  String get myTotalFeeSaved;
  String get platformTotalFeeSaved;

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatsStateCopyWith<StatsState> get copyWith =>
      _$StatsStateCopyWithImpl<StatsState>(this as StatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatsState &&
            (identical(other.dailyStatus, dailyStatus) ||
                other.dailyStatus == dailyStatus) &&
            (identical(other.platformStatus, platformStatus) ||
                other.platformStatus == platformStatus) &&
            const DeepCollectionEquality()
                .equals(other.pairProfitPublicList, pairProfitPublicList) &&
            const DeepCollectionEquality()
                .equals(other.pairProfitAccountList, pairProfitAccountList) &&
            (identical(other.hasLoadingPairsProfitPublic,
                    hasLoadingPairsProfitPublic) ||
                other.hasLoadingPairsProfitPublic ==
                    hasLoadingPairsProfitPublic) &&
            (identical(other.hasLoadingPairsProfitAccount,
                    hasLoadingPairsProfitAccount) ||
                other.hasLoadingPairsProfitAccount ==
                    hasLoadingPairsProfitAccount) &&
            (identical(other.myTotalFeeSaved, myTotalFeeSaved) ||
                other.myTotalFeeSaved == myTotalFeeSaved) &&
            (identical(other.platformTotalFeeSaved, platformTotalFeeSaved) ||
                other.platformTotalFeeSaved == platformTotalFeeSaved));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      dailyStatus,
      platformStatus,
      const DeepCollectionEquality().hash(pairProfitPublicList),
      const DeepCollectionEquality().hash(pairProfitAccountList),
      hasLoadingPairsProfitPublic,
      hasLoadingPairsProfitAccount,
      myTotalFeeSaved,
      platformTotalFeeSaved);

  @override
  String toString() {
    return 'StatsState(dailyStatus: $dailyStatus, platformStatus: $platformStatus, pairProfitPublicList: $pairProfitPublicList, pairProfitAccountList: $pairProfitAccountList, hasLoadingPairsProfitPublic: $hasLoadingPairsProfitPublic, hasLoadingPairsProfitAccount: $hasLoadingPairsProfitAccount, myTotalFeeSaved: $myTotalFeeSaved, platformTotalFeeSaved: $platformTotalFeeSaved)';
  }
}

/// @nodoc
abstract mixin class $StatsStateCopyWith<$Res> {
  factory $StatsStateCopyWith(
          StatsState value, $Res Function(StatsState) _then) =
      _$StatsStateCopyWithImpl;
  @useResult
  $Res call(
      {PublicDailyStatus dailyStatus,
      PublicPlatformStatus platformStatus,
      List<PairProfitItem> pairProfitPublicList,
      List<PairProfitItem> pairProfitAccountList,
      bool hasLoadingPairsProfitPublic,
      bool hasLoadingPairsProfitAccount,
      String myTotalFeeSaved,
      String platformTotalFeeSaved});

  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
  $PublicPlatformStatusCopyWith<$Res> get platformStatus;
}

/// @nodoc
class _$StatsStateCopyWithImpl<$Res> implements $StatsStateCopyWith<$Res> {
  _$StatsStateCopyWithImpl(this._self, this._then);

  final StatsState _self;
  final $Res Function(StatsState) _then;

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyStatus = null,
    Object? platformStatus = null,
    Object? pairProfitPublicList = null,
    Object? pairProfitAccountList = null,
    Object? hasLoadingPairsProfitPublic = null,
    Object? hasLoadingPairsProfitAccount = null,
    Object? myTotalFeeSaved = null,
    Object? platformTotalFeeSaved = null,
  }) {
    return _then(_self.copyWith(
      dailyStatus: null == dailyStatus
          ? _self.dailyStatus
          : dailyStatus // ignore: cast_nullable_to_non_nullable
              as PublicDailyStatus,
      platformStatus: null == platformStatus
          ? _self.platformStatus
          : platformStatus // ignore: cast_nullable_to_non_nullable
              as PublicPlatformStatus,
      pairProfitPublicList: null == pairProfitPublicList
          ? _self.pairProfitPublicList
          : pairProfitPublicList // ignore: cast_nullable_to_non_nullable
              as List<PairProfitItem>,
      pairProfitAccountList: null == pairProfitAccountList
          ? _self.pairProfitAccountList
          : pairProfitAccountList // ignore: cast_nullable_to_non_nullable
              as List<PairProfitItem>,
      hasLoadingPairsProfitPublic: null == hasLoadingPairsProfitPublic
          ? _self.hasLoadingPairsProfitPublic
          : hasLoadingPairsProfitPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingPairsProfitAccount: null == hasLoadingPairsProfitAccount
          ? _self.hasLoadingPairsProfitAccount
          : hasLoadingPairsProfitAccount // ignore: cast_nullable_to_non_nullable
              as bool,
      myTotalFeeSaved: null == myTotalFeeSaved
          ? _self.myTotalFeeSaved
          : myTotalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String,
      platformTotalFeeSaved: null == platformTotalFeeSaved
          ? _self.platformTotalFeeSaved
          : platformTotalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicDailyStatusCopyWith<$Res> get dailyStatus {
    return $PublicDailyStatusCopyWith<$Res>(_self.dailyStatus, (value) {
      return _then(_self.copyWith(dailyStatus: value));
    });
  }

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicPlatformStatusCopyWith<$Res> get platformStatus {
    return $PublicPlatformStatusCopyWith<$Res>(_self.platformStatus, (value) {
      return _then(_self.copyWith(platformStatus: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StatsState].
extension StatsStatePatterns on StatsState {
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
    TResult Function(_StatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatsState() when $default != null:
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
    TResult Function(_StatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatsState():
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
    TResult? Function(_StatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatsState() when $default != null:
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
            PublicPlatformStatus platformStatus,
            List<PairProfitItem> pairProfitPublicList,
            List<PairProfitItem> pairProfitAccountList,
            bool hasLoadingPairsProfitPublic,
            bool hasLoadingPairsProfitAccount,
            String myTotalFeeSaved,
            String platformTotalFeeSaved)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatsState() when $default != null:
        return $default(
            _that.dailyStatus,
            _that.platformStatus,
            _that.pairProfitPublicList,
            _that.pairProfitAccountList,
            _that.hasLoadingPairsProfitPublic,
            _that.hasLoadingPairsProfitAccount,
            _that.myTotalFeeSaved,
            _that.platformTotalFeeSaved);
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
            PublicPlatformStatus platformStatus,
            List<PairProfitItem> pairProfitPublicList,
            List<PairProfitItem> pairProfitAccountList,
            bool hasLoadingPairsProfitPublic,
            bool hasLoadingPairsProfitAccount,
            String myTotalFeeSaved,
            String platformTotalFeeSaved)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatsState():
        return $default(
            _that.dailyStatus,
            _that.platformStatus,
            _that.pairProfitPublicList,
            _that.pairProfitAccountList,
            _that.hasLoadingPairsProfitPublic,
            _that.hasLoadingPairsProfitAccount,
            _that.myTotalFeeSaved,
            _that.platformTotalFeeSaved);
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
            PublicPlatformStatus platformStatus,
            List<PairProfitItem> pairProfitPublicList,
            List<PairProfitItem> pairProfitAccountList,
            bool hasLoadingPairsProfitPublic,
            bool hasLoadingPairsProfitAccount,
            String myTotalFeeSaved,
            String platformTotalFeeSaved)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatsState() when $default != null:
        return $default(
            _that.dailyStatus,
            _that.platformStatus,
            _that.pairProfitPublicList,
            _that.pairProfitAccountList,
            _that.hasLoadingPairsProfitPublic,
            _that.hasLoadingPairsProfitAccount,
            _that.myTotalFeeSaved,
            _that.platformTotalFeeSaved);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StatsState implements StatsState {
  const _StatsState(
      {this.dailyStatus = const PublicDailyStatus(),
      this.platformStatus = const PublicPlatformStatus(),
      final List<PairProfitItem> pairProfitPublicList = const [],
      final List<PairProfitItem> pairProfitAccountList = const [],
      this.hasLoadingPairsProfitPublic = true,
      this.hasLoadingPairsProfitAccount = true,
      this.myTotalFeeSaved = "",
      this.platformTotalFeeSaved = ""})
      : _pairProfitPublicList = pairProfitPublicList,
        _pairProfitAccountList = pairProfitAccountList;

  @override
  @JsonKey()
  final PublicDailyStatus dailyStatus;
  @override
  @JsonKey()
  final PublicPlatformStatus platformStatus;
  final List<PairProfitItem> _pairProfitPublicList;
  @override
  @JsonKey()
  List<PairProfitItem> get pairProfitPublicList {
    if (_pairProfitPublicList is EqualUnmodifiableListView)
      return _pairProfitPublicList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairProfitPublicList);
  }

  final List<PairProfitItem> _pairProfitAccountList;
  @override
  @JsonKey()
  List<PairProfitItem> get pairProfitAccountList {
    if (_pairProfitAccountList is EqualUnmodifiableListView)
      return _pairProfitAccountList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairProfitAccountList);
  }

  @override
  @JsonKey()
  final bool hasLoadingPairsProfitPublic;
  @override
  @JsonKey()
  final bool hasLoadingPairsProfitAccount;
  @override
  @JsonKey()
  final String myTotalFeeSaved;
  @override
  @JsonKey()
  final String platformTotalFeeSaved;

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatsStateCopyWith<_StatsState> get copyWith =>
      __$StatsStateCopyWithImpl<_StatsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatsState &&
            (identical(other.dailyStatus, dailyStatus) ||
                other.dailyStatus == dailyStatus) &&
            (identical(other.platformStatus, platformStatus) ||
                other.platformStatus == platformStatus) &&
            const DeepCollectionEquality()
                .equals(other._pairProfitPublicList, _pairProfitPublicList) &&
            const DeepCollectionEquality()
                .equals(other._pairProfitAccountList, _pairProfitAccountList) &&
            (identical(other.hasLoadingPairsProfitPublic,
                    hasLoadingPairsProfitPublic) ||
                other.hasLoadingPairsProfitPublic ==
                    hasLoadingPairsProfitPublic) &&
            (identical(other.hasLoadingPairsProfitAccount,
                    hasLoadingPairsProfitAccount) ||
                other.hasLoadingPairsProfitAccount ==
                    hasLoadingPairsProfitAccount) &&
            (identical(other.myTotalFeeSaved, myTotalFeeSaved) ||
                other.myTotalFeeSaved == myTotalFeeSaved) &&
            (identical(other.platformTotalFeeSaved, platformTotalFeeSaved) ||
                other.platformTotalFeeSaved == platformTotalFeeSaved));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      dailyStatus,
      platformStatus,
      const DeepCollectionEquality().hash(_pairProfitPublicList),
      const DeepCollectionEquality().hash(_pairProfitAccountList),
      hasLoadingPairsProfitPublic,
      hasLoadingPairsProfitAccount,
      myTotalFeeSaved,
      platformTotalFeeSaved);

  @override
  String toString() {
    return 'StatsState(dailyStatus: $dailyStatus, platformStatus: $platformStatus, pairProfitPublicList: $pairProfitPublicList, pairProfitAccountList: $pairProfitAccountList, hasLoadingPairsProfitPublic: $hasLoadingPairsProfitPublic, hasLoadingPairsProfitAccount: $hasLoadingPairsProfitAccount, myTotalFeeSaved: $myTotalFeeSaved, platformTotalFeeSaved: $platformTotalFeeSaved)';
  }
}

/// @nodoc
abstract mixin class _$StatsStateCopyWith<$Res>
    implements $StatsStateCopyWith<$Res> {
  factory _$StatsStateCopyWith(
          _StatsState value, $Res Function(_StatsState) _then) =
      __$StatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PublicDailyStatus dailyStatus,
      PublicPlatformStatus platformStatus,
      List<PairProfitItem> pairProfitPublicList,
      List<PairProfitItem> pairProfitAccountList,
      bool hasLoadingPairsProfitPublic,
      bool hasLoadingPairsProfitAccount,
      String myTotalFeeSaved,
      String platformTotalFeeSaved});

  @override
  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
  @override
  $PublicPlatformStatusCopyWith<$Res> get platformStatus;
}

/// @nodoc
class __$StatsStateCopyWithImpl<$Res> implements _$StatsStateCopyWith<$Res> {
  __$StatsStateCopyWithImpl(this._self, this._then);

  final _StatsState _self;
  final $Res Function(_StatsState) _then;

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dailyStatus = null,
    Object? platformStatus = null,
    Object? pairProfitPublicList = null,
    Object? pairProfitAccountList = null,
    Object? hasLoadingPairsProfitPublic = null,
    Object? hasLoadingPairsProfitAccount = null,
    Object? myTotalFeeSaved = null,
    Object? platformTotalFeeSaved = null,
  }) {
    return _then(_StatsState(
      dailyStatus: null == dailyStatus
          ? _self.dailyStatus
          : dailyStatus // ignore: cast_nullable_to_non_nullable
              as PublicDailyStatus,
      platformStatus: null == platformStatus
          ? _self.platformStatus
          : platformStatus // ignore: cast_nullable_to_non_nullable
              as PublicPlatformStatus,
      pairProfitPublicList: null == pairProfitPublicList
          ? _self._pairProfitPublicList
          : pairProfitPublicList // ignore: cast_nullable_to_non_nullable
              as List<PairProfitItem>,
      pairProfitAccountList: null == pairProfitAccountList
          ? _self._pairProfitAccountList
          : pairProfitAccountList // ignore: cast_nullable_to_non_nullable
              as List<PairProfitItem>,
      hasLoadingPairsProfitPublic: null == hasLoadingPairsProfitPublic
          ? _self.hasLoadingPairsProfitPublic
          : hasLoadingPairsProfitPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingPairsProfitAccount: null == hasLoadingPairsProfitAccount
          ? _self.hasLoadingPairsProfitAccount
          : hasLoadingPairsProfitAccount // ignore: cast_nullable_to_non_nullable
              as bool,
      myTotalFeeSaved: null == myTotalFeeSaved
          ? _self.myTotalFeeSaved
          : myTotalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String,
      platformTotalFeeSaved: null == platformTotalFeeSaved
          ? _self.platformTotalFeeSaved
          : platformTotalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicDailyStatusCopyWith<$Res> get dailyStatus {
    return $PublicDailyStatusCopyWith<$Res>(_self.dailyStatus, (value) {
      return _then(_self.copyWith(dailyStatus: value));
    });
  }

  /// Create a copy of StatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicPlatformStatusCopyWith<$Res> get platformStatus {
    return $PublicPlatformStatusCopyWith<$Res>(_self.platformStatus, (value) {
      return _then(_self.copyWith(platformStatus: value));
    });
  }
}

// dart format on
