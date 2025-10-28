// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_latency_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NetworkLatencyState {
  Duration? get lastLatency;
  bool get shouldShowDialog;
  bool get isStartMonitoring;
  bool get switchReminder;

  /// Create a copy of NetworkLatencyState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkLatencyStateCopyWith<NetworkLatencyState> get copyWith =>
      _$NetworkLatencyStateCopyWithImpl<NetworkLatencyState>(
          this as NetworkLatencyState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkLatencyState &&
            (identical(other.lastLatency, lastLatency) ||
                other.lastLatency == lastLatency) &&
            (identical(other.shouldShowDialog, shouldShowDialog) ||
                other.shouldShowDialog == shouldShowDialog) &&
            (identical(other.isStartMonitoring, isStartMonitoring) ||
                other.isStartMonitoring == isStartMonitoring) &&
            (identical(other.switchReminder, switchReminder) ||
                other.switchReminder == switchReminder));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastLatency, shouldShowDialog,
      isStartMonitoring, switchReminder);

  @override
  String toString() {
    return 'NetworkLatencyState(lastLatency: $lastLatency, shouldShowDialog: $shouldShowDialog, isStartMonitoring: $isStartMonitoring, switchReminder: $switchReminder)';
  }
}

/// @nodoc
abstract mixin class $NetworkLatencyStateCopyWith<$Res> {
  factory $NetworkLatencyStateCopyWith(
          NetworkLatencyState value, $Res Function(NetworkLatencyState) _then) =
      _$NetworkLatencyStateCopyWithImpl;
  @useResult
  $Res call(
      {Duration? lastLatency,
      bool shouldShowDialog,
      bool isStartMonitoring,
      bool switchReminder});
}

/// @nodoc
class _$NetworkLatencyStateCopyWithImpl<$Res>
    implements $NetworkLatencyStateCopyWith<$Res> {
  _$NetworkLatencyStateCopyWithImpl(this._self, this._then);

  final NetworkLatencyState _self;
  final $Res Function(NetworkLatencyState) _then;

  /// Create a copy of NetworkLatencyState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastLatency = freezed,
    Object? shouldShowDialog = null,
    Object? isStartMonitoring = null,
    Object? switchReminder = null,
  }) {
    return _then(_self.copyWith(
      lastLatency: freezed == lastLatency
          ? _self.lastLatency
          : lastLatency // ignore: cast_nullable_to_non_nullable
              as Duration?,
      shouldShowDialog: null == shouldShowDialog
          ? _self.shouldShowDialog
          : shouldShowDialog // ignore: cast_nullable_to_non_nullable
              as bool,
      isStartMonitoring: null == isStartMonitoring
          ? _self.isStartMonitoring
          : isStartMonitoring // ignore: cast_nullable_to_non_nullable
              as bool,
      switchReminder: null == switchReminder
          ? _self.switchReminder
          : switchReminder // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _NetworkLatencyState implements NetworkLatencyState {
  const _NetworkLatencyState(
      {this.lastLatency,
      this.shouldShowDialog = false,
      this.isStartMonitoring = false,
      this.switchReminder = true});

  @override
  final Duration? lastLatency;
  @override
  @JsonKey()
  final bool shouldShowDialog;
  @override
  @JsonKey()
  final bool isStartMonitoring;
  @override
  @JsonKey()
  final bool switchReminder;

  /// Create a copy of NetworkLatencyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetworkLatencyStateCopyWith<_NetworkLatencyState> get copyWith =>
      __$NetworkLatencyStateCopyWithImpl<_NetworkLatencyState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetworkLatencyState &&
            (identical(other.lastLatency, lastLatency) ||
                other.lastLatency == lastLatency) &&
            (identical(other.shouldShowDialog, shouldShowDialog) ||
                other.shouldShowDialog == shouldShowDialog) &&
            (identical(other.isStartMonitoring, isStartMonitoring) ||
                other.isStartMonitoring == isStartMonitoring) &&
            (identical(other.switchReminder, switchReminder) ||
                other.switchReminder == switchReminder));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastLatency, shouldShowDialog,
      isStartMonitoring, switchReminder);

  @override
  String toString() {
    return 'NetworkLatencyState(lastLatency: $lastLatency, shouldShowDialog: $shouldShowDialog, isStartMonitoring: $isStartMonitoring, switchReminder: $switchReminder)';
  }
}

/// @nodoc
abstract mixin class _$NetworkLatencyStateCopyWith<$Res>
    implements $NetworkLatencyStateCopyWith<$Res> {
  factory _$NetworkLatencyStateCopyWith(_NetworkLatencyState value,
          $Res Function(_NetworkLatencyState) _then) =
      __$NetworkLatencyStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Duration? lastLatency,
      bool shouldShowDialog,
      bool isStartMonitoring,
      bool switchReminder});
}

/// @nodoc
class __$NetworkLatencyStateCopyWithImpl<$Res>
    implements _$NetworkLatencyStateCopyWith<$Res> {
  __$NetworkLatencyStateCopyWithImpl(this._self, this._then);

  final _NetworkLatencyState _self;
  final $Res Function(_NetworkLatencyState) _then;

  /// Create a copy of NetworkLatencyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastLatency = freezed,
    Object? shouldShowDialog = null,
    Object? isStartMonitoring = null,
    Object? switchReminder = null,
  }) {
    return _then(_NetworkLatencyState(
      lastLatency: freezed == lastLatency
          ? _self.lastLatency
          : lastLatency // ignore: cast_nullable_to_non_nullable
              as Duration?,
      shouldShowDialog: null == shouldShowDialog
          ? _self.shouldShowDialog
          : shouldShowDialog // ignore: cast_nullable_to_non_nullable
              as bool,
      isStartMonitoring: null == isStartMonitoring
          ? _self.isStartMonitoring
          : isStartMonitoring // ignore: cast_nullable_to_non_nullable
              as bool,
      switchReminder: null == switchReminder
          ? _self.switchReminder
          : switchReminder // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
