// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
      const DeepCollectionEquality().hash(pairProfitPublicList),
      const DeepCollectionEquality().hash(pairProfitAccountList),
      hasLoadingPairsProfitPublic,
      hasLoadingPairsProfitAccount,
      myTotalFeeSaved,
      platformTotalFeeSaved);

  @override
  String toString() {
    return 'StatsState(dailyStatus: $dailyStatus, pairProfitPublicList: $pairProfitPublicList, pairProfitAccountList: $pairProfitAccountList, hasLoadingPairsProfitPublic: $hasLoadingPairsProfitPublic, hasLoadingPairsProfitAccount: $hasLoadingPairsProfitAccount, myTotalFeeSaved: $myTotalFeeSaved, platformTotalFeeSaved: $platformTotalFeeSaved)';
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
      List<PairProfitItem> pairProfitPublicList,
      List<PairProfitItem> pairProfitAccountList,
      bool hasLoadingPairsProfitPublic,
      bool hasLoadingPairsProfitAccount,
      String myTotalFeeSaved,
      String platformTotalFeeSaved});

  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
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
}

/// @nodoc

class _StatsState implements StatsState {
  const _StatsState(
      {this.dailyStatus = const PublicDailyStatus(),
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
      const DeepCollectionEquality().hash(_pairProfitPublicList),
      const DeepCollectionEquality().hash(_pairProfitAccountList),
      hasLoadingPairsProfitPublic,
      hasLoadingPairsProfitAccount,
      myTotalFeeSaved,
      platformTotalFeeSaved);

  @override
  String toString() {
    return 'StatsState(dailyStatus: $dailyStatus, pairProfitPublicList: $pairProfitPublicList, pairProfitAccountList: $pairProfitAccountList, hasLoadingPairsProfitPublic: $hasLoadingPairsProfitPublic, hasLoadingPairsProfitAccount: $hasLoadingPairsProfitAccount, myTotalFeeSaved: $myTotalFeeSaved, platformTotalFeeSaved: $platformTotalFeeSaved)';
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
      List<PairProfitItem> pairProfitPublicList,
      List<PairProfitItem> pairProfitAccountList,
      bool hasLoadingPairsProfitPublic,
      bool hasLoadingPairsProfitAccount,
      String myTotalFeeSaved,
      String platformTotalFeeSaved});

  @override
  $PublicDailyStatusCopyWith<$Res> get dailyStatus;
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
}

// dart format on
