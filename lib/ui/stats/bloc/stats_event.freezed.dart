// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StatsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StatsEvent()';
  }
}

/// @nodoc
class $StatsEventCopyWith<$Res> {
  $StatsEventCopyWith(StatsEvent _, $Res Function(StatsEvent) __);
}

/// @nodoc

class StatsInitial implements StatsEvent {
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
    return 'StatsEvent.initial()';
  }
}

/// @nodoc

class GetDailyStatus implements StatsEvent {
  const GetDailyStatus();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetDailyStatus);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StatsEvent.getPublicDailyStatus()';
  }
}

/// @nodoc

class GetPublicPairProfitStats implements StatsEvent {
  const GetPublicPairProfitStats();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetPublicPairProfitStats);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StatsEvent.getPublicPairProfitStats()';
  }
}

/// @nodoc

class GetAccountPairProfitStats implements StatsEvent {
  const GetAccountPairProfitStats();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAccountPairProfitStats);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StatsEvent.getAccountPairProfitStats()';
  }
}

// dart format on
