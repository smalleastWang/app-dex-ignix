// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LeaderboardEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LeaderboardEvent()';
  }
}

/// @nodoc
class $LeaderboardEventCopyWith<$Res> {
  $LeaderboardEventCopyWith(
      LeaderboardEvent _, $Res Function(LeaderboardEvent) __);
}

/// @nodoc

class StatsInitial implements LeaderboardEvent {
  const StatsInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StatsInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LeaderboardEvent.initial()';
  }
}

/// @nodoc

class GetRankRebate implements LeaderboardEvent {
  const GetRankRebate();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetRankRebate);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LeaderboardEvent.getPublicRankRebate()';
  }
}

/// @nodoc

class GetRankPosition implements LeaderboardEvent {
  const GetRankPosition({required this.params, this.force});

  final RankPositionParams params;
  final bool? force;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetRankPositionCopyWith<GetRankPosition> get copyWith =>
      _$GetRankPositionCopyWithImpl<GetRankPosition>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetRankPosition &&
            (identical(other.params, params) || other.params == params) &&
            (identical(other.force, force) || other.force == force));
  }

  @override
  int get hashCode => Object.hash(runtimeType, params, force);

  @override
  String toString() {
    return 'LeaderboardEvent.getPublicRankPosition(params: $params, force: $force)';
  }
}

/// @nodoc
abstract mixin class $GetRankPositionCopyWith<$Res>
    implements $LeaderboardEventCopyWith<$Res> {
  factory $GetRankPositionCopyWith(
          GetRankPosition value, $Res Function(GetRankPosition) _then) =
      _$GetRankPositionCopyWithImpl;
  @useResult
  $Res call({RankPositionParams params, bool? force});
}

/// @nodoc
class _$GetRankPositionCopyWithImpl<$Res>
    implements $GetRankPositionCopyWith<$Res> {
  _$GetRankPositionCopyWithImpl(this._self, this._then);

  final GetRankPosition _self;
  final $Res Function(GetRankPosition) _then;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? params = null,
    Object? force = freezed,
  }) {
    return _then(GetRankPosition(
      params: null == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as RankPositionParams,
      force: freezed == force
          ? _self.force
          : force // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class GetRankAccount implements LeaderboardEvent {
  const GetRankAccount({required this.params, this.force});

  final RankAccountParams params;
  final bool? force;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetRankAccountCopyWith<GetRankAccount> get copyWith =>
      _$GetRankAccountCopyWithImpl<GetRankAccount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetRankAccount &&
            (identical(other.params, params) || other.params == params) &&
            (identical(other.force, force) || other.force == force));
  }

  @override
  int get hashCode => Object.hash(runtimeType, params, force);

  @override
  String toString() {
    return 'LeaderboardEvent.getPublicRankAccount(params: $params, force: $force)';
  }
}

/// @nodoc
abstract mixin class $GetRankAccountCopyWith<$Res>
    implements $LeaderboardEventCopyWith<$Res> {
  factory $GetRankAccountCopyWith(
          GetRankAccount value, $Res Function(GetRankAccount) _then) =
      _$GetRankAccountCopyWithImpl;
  @useResult
  $Res call({RankAccountParams params, bool? force});
}

/// @nodoc
class _$GetRankAccountCopyWithImpl<$Res>
    implements $GetRankAccountCopyWith<$Res> {
  _$GetRankAccountCopyWithImpl(this._self, this._then);

  final GetRankAccount _self;
  final $Res Function(GetRankAccount) _then;

  /// Create a copy of LeaderboardEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? params = null,
    Object? force = freezed,
  }) {
    return _then(GetRankAccount(
      params: null == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as RankAccountParams,
      force: freezed == force
          ? _self.force
          : force // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class GetRankContest implements LeaderboardEvent {
  const GetRankContest();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetRankContest);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LeaderboardEvent.getPublicRankContest()';
  }
}

// dart format on
