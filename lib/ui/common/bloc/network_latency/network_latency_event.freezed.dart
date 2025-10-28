// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
