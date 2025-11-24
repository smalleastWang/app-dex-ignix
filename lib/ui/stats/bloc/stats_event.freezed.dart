// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [StatsEvent].
extension StatsEventPatterns on StatsEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StatsInitial value)? initial,
    TResult Function(GetDailyStatus value)? getPublicDailyStatus,
    TResult Function(GetPlatformStatus value)? getPlatformStatus,
    TResult Function(GetPublicPairProfitStats value)? getPublicPairProfitStats,
    TResult Function(GetAccountPairProfitStats value)?
        getAccountPairProfitStats,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial() when initial != null:
        return initial(_that);
      case GetDailyStatus() when getPublicDailyStatus != null:
        return getPublicDailyStatus(_that);
      case GetPlatformStatus() when getPlatformStatus != null:
        return getPlatformStatus(_that);
      case GetPublicPairProfitStats() when getPublicPairProfitStats != null:
        return getPublicPairProfitStats(_that);
      case GetAccountPairProfitStats() when getAccountPairProfitStats != null:
        return getAccountPairProfitStats(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(StatsInitial value) initial,
    required TResult Function(GetDailyStatus value) getPublicDailyStatus,
    required TResult Function(GetPlatformStatus value) getPlatformStatus,
    required TResult Function(GetPublicPairProfitStats value)
        getPublicPairProfitStats,
    required TResult Function(GetAccountPairProfitStats value)
        getAccountPairProfitStats,
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial():
        return initial(_that);
      case GetDailyStatus():
        return getPublicDailyStatus(_that);
      case GetPlatformStatus():
        return getPlatformStatus(_that);
      case GetPublicPairProfitStats():
        return getPublicPairProfitStats(_that);
      case GetAccountPairProfitStats():
        return getAccountPairProfitStats(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StatsInitial value)? initial,
    TResult? Function(GetDailyStatus value)? getPublicDailyStatus,
    TResult? Function(GetPlatformStatus value)? getPlatformStatus,
    TResult? Function(GetPublicPairProfitStats value)? getPublicPairProfitStats,
    TResult? Function(GetAccountPairProfitStats value)?
        getAccountPairProfitStats,
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial() when initial != null:
        return initial(_that);
      case GetDailyStatus() when getPublicDailyStatus != null:
        return getPublicDailyStatus(_that);
      case GetPlatformStatus() when getPlatformStatus != null:
        return getPlatformStatus(_that);
      case GetPublicPairProfitStats() when getPublicPairProfitStats != null:
        return getPublicPairProfitStats(_that);
      case GetAccountPairProfitStats() when getAccountPairProfitStats != null:
        return getAccountPairProfitStats(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getPublicDailyStatus,
    TResult Function()? getPlatformStatus,
    TResult Function()? getPublicPairProfitStats,
    TResult Function()? getAccountPairProfitStats,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial() when initial != null:
        return initial();
      case GetDailyStatus() when getPublicDailyStatus != null:
        return getPublicDailyStatus();
      case GetPlatformStatus() when getPlatformStatus != null:
        return getPlatformStatus();
      case GetPublicPairProfitStats() when getPublicPairProfitStats != null:
        return getPublicPairProfitStats();
      case GetAccountPairProfitStats() when getAccountPairProfitStats != null:
        return getAccountPairProfitStats();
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
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getPublicDailyStatus,
    required TResult Function() getPlatformStatus,
    required TResult Function() getPublicPairProfitStats,
    required TResult Function() getAccountPairProfitStats,
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial():
        return initial();
      case GetDailyStatus():
        return getPublicDailyStatus();
      case GetPlatformStatus():
        return getPlatformStatus();
      case GetPublicPairProfitStats():
        return getPublicPairProfitStats();
      case GetAccountPairProfitStats():
        return getAccountPairProfitStats();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getPublicDailyStatus,
    TResult? Function()? getPlatformStatus,
    TResult? Function()? getPublicPairProfitStats,
    TResult? Function()? getAccountPairProfitStats,
  }) {
    final _that = this;
    switch (_that) {
      case StatsInitial() when initial != null:
        return initial();
      case GetDailyStatus() when getPublicDailyStatus != null:
        return getPublicDailyStatus();
      case GetPlatformStatus() when getPlatformStatus != null:
        return getPlatformStatus();
      case GetPublicPairProfitStats() when getPublicPairProfitStats != null:
        return getPublicPairProfitStats();
      case GetAccountPairProfitStats() when getAccountPairProfitStats != null:
        return getAccountPairProfitStats();
      case _:
        return null;
    }
  }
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

class GetPlatformStatus implements StatsEvent {
  const GetPlatformStatus();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetPlatformStatus);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StatsEvent.getPlatformStatus()';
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
