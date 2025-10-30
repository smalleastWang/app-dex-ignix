// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_latency_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NetworkLatencyEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is NetworkLatencyEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLatencyEvent()';
  }
}

/// @nodoc
class $NetworkLatencyEventCopyWith<$Res> {
  $NetworkLatencyEventCopyWith(
      NetworkLatencyEvent _, $Res Function(NetworkLatencyEvent) __);
}

/// Adds pattern-matching-related methods to [NetworkLatencyEvent].
extension NetworkLatencyEventPatterns on NetworkLatencyEvent {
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
    TResult Function(StartMonitoring value)? startMonitoring,
    TResult Function(StopMonitoring value)? stopMonitoring,
    TResult Function(LatencyTooHigh value)? latencyTooHigh,
    TResult Function(UpdateLastCloseDialogTime value)?
        updateLastCloseDialogTime,
    TResult Function(ManualTriggerLatencyTooHigh value)?
        manualTriggerLatencyTooHigh,
    TResult Function(ToggleSwitchReminder value)? toggleSwitchReminder,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring() when startMonitoring != null:
        return startMonitoring(_that);
      case StopMonitoring() when stopMonitoring != null:
        return stopMonitoring(_that);
      case LatencyTooHigh() when latencyTooHigh != null:
        return latencyTooHigh(_that);
      case UpdateLastCloseDialogTime() when updateLastCloseDialogTime != null:
        return updateLastCloseDialogTime(_that);
      case ManualTriggerLatencyTooHigh()
          when manualTriggerLatencyTooHigh != null:
        return manualTriggerLatencyTooHigh(_that);
      case ToggleSwitchReminder() when toggleSwitchReminder != null:
        return toggleSwitchReminder(_that);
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
    required TResult Function(StartMonitoring value) startMonitoring,
    required TResult Function(StopMonitoring value) stopMonitoring,
    required TResult Function(LatencyTooHigh value) latencyTooHigh,
    required TResult Function(UpdateLastCloseDialogTime value)
        updateLastCloseDialogTime,
    required TResult Function(ManualTriggerLatencyTooHigh value)
        manualTriggerLatencyTooHigh,
    required TResult Function(ToggleSwitchReminder value) toggleSwitchReminder,
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring():
        return startMonitoring(_that);
      case StopMonitoring():
        return stopMonitoring(_that);
      case LatencyTooHigh():
        return latencyTooHigh(_that);
      case UpdateLastCloseDialogTime():
        return updateLastCloseDialogTime(_that);
      case ManualTriggerLatencyTooHigh():
        return manualTriggerLatencyTooHigh(_that);
      case ToggleSwitchReminder():
        return toggleSwitchReminder(_that);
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
    TResult? Function(StartMonitoring value)? startMonitoring,
    TResult? Function(StopMonitoring value)? stopMonitoring,
    TResult? Function(LatencyTooHigh value)? latencyTooHigh,
    TResult? Function(UpdateLastCloseDialogTime value)?
        updateLastCloseDialogTime,
    TResult? Function(ManualTriggerLatencyTooHigh value)?
        manualTriggerLatencyTooHigh,
    TResult? Function(ToggleSwitchReminder value)? toggleSwitchReminder,
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring() when startMonitoring != null:
        return startMonitoring(_that);
      case StopMonitoring() when stopMonitoring != null:
        return stopMonitoring(_that);
      case LatencyTooHigh() when latencyTooHigh != null:
        return latencyTooHigh(_that);
      case UpdateLastCloseDialogTime() when updateLastCloseDialogTime != null:
        return updateLastCloseDialogTime(_that);
      case ManualTriggerLatencyTooHigh()
          when manualTriggerLatencyTooHigh != null:
        return manualTriggerLatencyTooHigh(_that);
      case ToggleSwitchReminder() when toggleSwitchReminder != null:
        return toggleSwitchReminder(_that);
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
    TResult Function()? startMonitoring,
    TResult Function()? stopMonitoring,
    TResult Function(Duration latency)? latencyTooHigh,
    TResult Function(DateTime time)? updateLastCloseDialogTime,
    TResult Function(Duration? latency)? manualTriggerLatencyTooHigh,
    TResult Function()? toggleSwitchReminder,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring() when startMonitoring != null:
        return startMonitoring();
      case StopMonitoring() when stopMonitoring != null:
        return stopMonitoring();
      case LatencyTooHigh() when latencyTooHigh != null:
        return latencyTooHigh(_that.latency);
      case UpdateLastCloseDialogTime() when updateLastCloseDialogTime != null:
        return updateLastCloseDialogTime(_that.time);
      case ManualTriggerLatencyTooHigh()
          when manualTriggerLatencyTooHigh != null:
        return manualTriggerLatencyTooHigh(_that.latency);
      case ToggleSwitchReminder() when toggleSwitchReminder != null:
        return toggleSwitchReminder();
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
    required TResult Function() startMonitoring,
    required TResult Function() stopMonitoring,
    required TResult Function(Duration latency) latencyTooHigh,
    required TResult Function(DateTime time) updateLastCloseDialogTime,
    required TResult Function(Duration? latency) manualTriggerLatencyTooHigh,
    required TResult Function() toggleSwitchReminder,
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring():
        return startMonitoring();
      case StopMonitoring():
        return stopMonitoring();
      case LatencyTooHigh():
        return latencyTooHigh(_that.latency);
      case UpdateLastCloseDialogTime():
        return updateLastCloseDialogTime(_that.time);
      case ManualTriggerLatencyTooHigh():
        return manualTriggerLatencyTooHigh(_that.latency);
      case ToggleSwitchReminder():
        return toggleSwitchReminder();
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
    TResult? Function()? startMonitoring,
    TResult? Function()? stopMonitoring,
    TResult? Function(Duration latency)? latencyTooHigh,
    TResult? Function(DateTime time)? updateLastCloseDialogTime,
    TResult? Function(Duration? latency)? manualTriggerLatencyTooHigh,
    TResult? Function()? toggleSwitchReminder,
  }) {
    final _that = this;
    switch (_that) {
      case StartMonitoring() when startMonitoring != null:
        return startMonitoring();
      case StopMonitoring() when stopMonitoring != null:
        return stopMonitoring();
      case LatencyTooHigh() when latencyTooHigh != null:
        return latencyTooHigh(_that.latency);
      case UpdateLastCloseDialogTime() when updateLastCloseDialogTime != null:
        return updateLastCloseDialogTime(_that.time);
      case ManualTriggerLatencyTooHigh()
          when manualTriggerLatencyTooHigh != null:
        return manualTriggerLatencyTooHigh(_that.latency);
      case ToggleSwitchReminder() when toggleSwitchReminder != null:
        return toggleSwitchReminder();
      case _:
        return null;
    }
  }
}

/// @nodoc

class StartMonitoring implements NetworkLatencyEvent {
  const StartMonitoring();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StartMonitoring);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLatencyEvent.startMonitoring()';
  }
}

/// @nodoc

class StopMonitoring implements NetworkLatencyEvent {
  const StopMonitoring();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopMonitoring);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLatencyEvent.stopMonitoring()';
  }
}

/// @nodoc

class LatencyTooHigh implements NetworkLatencyEvent {
  const LatencyTooHigh(this.latency);

  final Duration latency;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LatencyTooHighCopyWith<LatencyTooHigh> get copyWith =>
      _$LatencyTooHighCopyWithImpl<LatencyTooHigh>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LatencyTooHigh &&
            (identical(other.latency, latency) || other.latency == latency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, latency);

  @override
  String toString() {
    return 'NetworkLatencyEvent.latencyTooHigh(latency: $latency)';
  }
}

/// @nodoc
abstract mixin class $LatencyTooHighCopyWith<$Res>
    implements $NetworkLatencyEventCopyWith<$Res> {
  factory $LatencyTooHighCopyWith(
          LatencyTooHigh value, $Res Function(LatencyTooHigh) _then) =
      _$LatencyTooHighCopyWithImpl;
  @useResult
  $Res call({Duration latency});
}

/// @nodoc
class _$LatencyTooHighCopyWithImpl<$Res>
    implements $LatencyTooHighCopyWith<$Res> {
  _$LatencyTooHighCopyWithImpl(this._self, this._then);

  final LatencyTooHigh _self;
  final $Res Function(LatencyTooHigh) _then;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? latency = null,
  }) {
    return _then(LatencyTooHigh(
      null == latency
          ? _self.latency
          : latency // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class UpdateLastCloseDialogTime implements NetworkLatencyEvent {
  const UpdateLastCloseDialogTime(this.time);

  final DateTime time;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateLastCloseDialogTimeCopyWith<UpdateLastCloseDialogTime> get copyWith =>
      _$UpdateLastCloseDialogTimeCopyWithImpl<UpdateLastCloseDialogTime>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateLastCloseDialogTime &&
            (identical(other.time, time) || other.time == time));
  }

  @override
  int get hashCode => Object.hash(runtimeType, time);

  @override
  String toString() {
    return 'NetworkLatencyEvent.updateLastCloseDialogTime(time: $time)';
  }
}

/// @nodoc
abstract mixin class $UpdateLastCloseDialogTimeCopyWith<$Res>
    implements $NetworkLatencyEventCopyWith<$Res> {
  factory $UpdateLastCloseDialogTimeCopyWith(UpdateLastCloseDialogTime value,
          $Res Function(UpdateLastCloseDialogTime) _then) =
      _$UpdateLastCloseDialogTimeCopyWithImpl;
  @useResult
  $Res call({DateTime time});
}

/// @nodoc
class _$UpdateLastCloseDialogTimeCopyWithImpl<$Res>
    implements $UpdateLastCloseDialogTimeCopyWith<$Res> {
  _$UpdateLastCloseDialogTimeCopyWithImpl(this._self, this._then);

  final UpdateLastCloseDialogTime _self;
  final $Res Function(UpdateLastCloseDialogTime) _then;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? time = null,
  }) {
    return _then(UpdateLastCloseDialogTime(
      null == time
          ? _self.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class ManualTriggerLatencyTooHigh implements NetworkLatencyEvent {
  const ManualTriggerLatencyTooHigh({this.latency});

  final Duration? latency;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ManualTriggerLatencyTooHighCopyWith<ManualTriggerLatencyTooHigh>
      get copyWith => _$ManualTriggerLatencyTooHighCopyWithImpl<
          ManualTriggerLatencyTooHigh>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ManualTriggerLatencyTooHigh &&
            (identical(other.latency, latency) || other.latency == latency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, latency);

  @override
  String toString() {
    return 'NetworkLatencyEvent.manualTriggerLatencyTooHigh(latency: $latency)';
  }
}

/// @nodoc
abstract mixin class $ManualTriggerLatencyTooHighCopyWith<$Res>
    implements $NetworkLatencyEventCopyWith<$Res> {
  factory $ManualTriggerLatencyTooHighCopyWith(
          ManualTriggerLatencyTooHigh value,
          $Res Function(ManualTriggerLatencyTooHigh) _then) =
      _$ManualTriggerLatencyTooHighCopyWithImpl;
  @useResult
  $Res call({Duration? latency});
}

/// @nodoc
class _$ManualTriggerLatencyTooHighCopyWithImpl<$Res>
    implements $ManualTriggerLatencyTooHighCopyWith<$Res> {
  _$ManualTriggerLatencyTooHighCopyWithImpl(this._self, this._then);

  final ManualTriggerLatencyTooHigh _self;
  final $Res Function(ManualTriggerLatencyTooHigh) _then;

  /// Create a copy of NetworkLatencyEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? latency = freezed,
  }) {
    return _then(ManualTriggerLatencyTooHigh(
      latency: freezed == latency
          ? _self.latency
          : latency // ignore: cast_nullable_to_non_nullable
              as Duration?,
    ));
  }
}

/// @nodoc

class ToggleSwitchReminder implements NetworkLatencyEvent {
  const ToggleSwitchReminder();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ToggleSwitchReminder);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLatencyEvent.toggleSwitchReminder()';
  }
}

// dart format on
