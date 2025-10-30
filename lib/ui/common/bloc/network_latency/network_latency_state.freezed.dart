// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [NetworkLatencyState].
extension NetworkLatencyStatePatterns on NetworkLatencyState {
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
    TResult Function(_NetworkLatencyState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState() when $default != null:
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
    TResult Function(_NetworkLatencyState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState():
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
    TResult? Function(_NetworkLatencyState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState() when $default != null:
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
    TResult Function(Duration? lastLatency, bool shouldShowDialog,
            bool isStartMonitoring, bool switchReminder)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState() when $default != null:
        return $default(_that.lastLatency, _that.shouldShowDialog,
            _that.isStartMonitoring, _that.switchReminder);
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
    TResult Function(Duration? lastLatency, bool shouldShowDialog,
            bool isStartMonitoring, bool switchReminder)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState():
        return $default(_that.lastLatency, _that.shouldShowDialog,
            _that.isStartMonitoring, _that.switchReminder);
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
    TResult? Function(Duration? lastLatency, bool shouldShowDialog,
            bool isStartMonitoring, bool switchReminder)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkLatencyState() when $default != null:
        return $default(_that.lastLatency, _that.shouldShowDialog,
            _that.isStartMonitoring, _that.switchReminder);
      case _:
        return null;
    }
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
