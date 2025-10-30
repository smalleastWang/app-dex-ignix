// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_line_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NetworkLineEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is NetworkLineEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLineEvent()';
  }
}

/// @nodoc
class $NetworkLineEventCopyWith<$Res> {
  $NetworkLineEventCopyWith(
      NetworkLineEvent _, $Res Function(NetworkLineEvent) __);
}

/// Adds pattern-matching-related methods to [NetworkLineEvent].
extension NetworkLineEventPatterns on NetworkLineEvent {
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
    TResult Function(NetworkLineInitial value)? initial,
    TResult Function(NetworkLine value)? setNetworkLine,
    TResult Function(PingNetworkLine value)? pingNetworkLine,
    TResult Function(AutoSwitchToFastest value)? autoSwitchToFastest,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial() when initial != null:
        return initial(_that);
      case NetworkLine() when setNetworkLine != null:
        return setNetworkLine(_that);
      case PingNetworkLine() when pingNetworkLine != null:
        return pingNetworkLine(_that);
      case AutoSwitchToFastest() when autoSwitchToFastest != null:
        return autoSwitchToFastest(_that);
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
    required TResult Function(NetworkLineInitial value) initial,
    required TResult Function(NetworkLine value) setNetworkLine,
    required TResult Function(PingNetworkLine value) pingNetworkLine,
    required TResult Function(AutoSwitchToFastest value) autoSwitchToFastest,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial():
        return initial(_that);
      case NetworkLine():
        return setNetworkLine(_that);
      case PingNetworkLine():
        return pingNetworkLine(_that);
      case AutoSwitchToFastest():
        return autoSwitchToFastest(_that);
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
    TResult? Function(NetworkLineInitial value)? initial,
    TResult? Function(NetworkLine value)? setNetworkLine,
    TResult? Function(PingNetworkLine value)? pingNetworkLine,
    TResult? Function(AutoSwitchToFastest value)? autoSwitchToFastest,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial() when initial != null:
        return initial(_that);
      case NetworkLine() when setNetworkLine != null:
        return setNetworkLine(_that);
      case PingNetworkLine() when pingNetworkLine != null:
        return pingNetworkLine(_that);
      case AutoSwitchToFastest() when autoSwitchToFastest != null:
        return autoSwitchToFastest(_that);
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
    TResult Function(String url)? setNetworkLine,
    TResult Function(List<String> ping)? pingNetworkLine,
    TResult Function()? autoSwitchToFastest,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial() when initial != null:
        return initial();
      case NetworkLine() when setNetworkLine != null:
        return setNetworkLine(_that.url);
      case PingNetworkLine() when pingNetworkLine != null:
        return pingNetworkLine(_that.ping);
      case AutoSwitchToFastest() when autoSwitchToFastest != null:
        return autoSwitchToFastest();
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
    required TResult Function(String url) setNetworkLine,
    required TResult Function(List<String> ping) pingNetworkLine,
    required TResult Function() autoSwitchToFastest,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial():
        return initial();
      case NetworkLine():
        return setNetworkLine(_that.url);
      case PingNetworkLine():
        return pingNetworkLine(_that.ping);
      case AutoSwitchToFastest():
        return autoSwitchToFastest();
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
    TResult? Function(String url)? setNetworkLine,
    TResult? Function(List<String> ping)? pingNetworkLine,
    TResult? Function()? autoSwitchToFastest,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkLineInitial() when initial != null:
        return initial();
      case NetworkLine() when setNetworkLine != null:
        return setNetworkLine(_that.url);
      case PingNetworkLine() when pingNetworkLine != null:
        return pingNetworkLine(_that.ping);
      case AutoSwitchToFastest() when autoSwitchToFastest != null:
        return autoSwitchToFastest();
      case _:
        return null;
    }
  }
}

/// @nodoc

class NetworkLineInitial implements NetworkLineEvent {
  const NetworkLineInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is NetworkLineInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLineEvent.initial()';
  }
}

/// @nodoc

class NetworkLine implements NetworkLineEvent {
  const NetworkLine({required this.url});

  final String url;

  /// Create a copy of NetworkLineEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkLineCopyWith<NetworkLine> get copyWith =>
      _$NetworkLineCopyWithImpl<NetworkLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkLine &&
            (identical(other.url, url) || other.url == url));
  }

  @override
  int get hashCode => Object.hash(runtimeType, url);

  @override
  String toString() {
    return 'NetworkLineEvent.setNetworkLine(url: $url)';
  }
}

/// @nodoc
abstract mixin class $NetworkLineCopyWith<$Res>
    implements $NetworkLineEventCopyWith<$Res> {
  factory $NetworkLineCopyWith(
          NetworkLine value, $Res Function(NetworkLine) _then) =
      _$NetworkLineCopyWithImpl;
  @useResult
  $Res call({String url});
}

/// @nodoc
class _$NetworkLineCopyWithImpl<$Res> implements $NetworkLineCopyWith<$Res> {
  _$NetworkLineCopyWithImpl(this._self, this._then);

  final NetworkLine _self;
  final $Res Function(NetworkLine) _then;

  /// Create a copy of NetworkLineEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? url = null,
  }) {
    return _then(NetworkLine(
      url: null == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class PingNetworkLine implements NetworkLineEvent {
  const PingNetworkLine({required final List<String> ping}) : _ping = ping;

  final List<String> _ping;
  List<String> get ping {
    if (_ping is EqualUnmodifiableListView) return _ping;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ping);
  }

  /// Create a copy of NetworkLineEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PingNetworkLineCopyWith<PingNetworkLine> get copyWith =>
      _$PingNetworkLineCopyWithImpl<PingNetworkLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PingNetworkLine &&
            const DeepCollectionEquality().equals(other._ping, _ping));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ping));

  @override
  String toString() {
    return 'NetworkLineEvent.pingNetworkLine(ping: $ping)';
  }
}

/// @nodoc
abstract mixin class $PingNetworkLineCopyWith<$Res>
    implements $NetworkLineEventCopyWith<$Res> {
  factory $PingNetworkLineCopyWith(
          PingNetworkLine value, $Res Function(PingNetworkLine) _then) =
      _$PingNetworkLineCopyWithImpl;
  @useResult
  $Res call({List<String> ping});
}

/// @nodoc
class _$PingNetworkLineCopyWithImpl<$Res>
    implements $PingNetworkLineCopyWith<$Res> {
  _$PingNetworkLineCopyWithImpl(this._self, this._then);

  final PingNetworkLine _self;
  final $Res Function(PingNetworkLine) _then;

  /// Create a copy of NetworkLineEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? ping = null,
  }) {
    return _then(PingNetworkLine(
      ping: null == ping
          ? _self._ping
          : ping // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class AutoSwitchToFastest implements NetworkLineEvent {
  const AutoSwitchToFastest();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AutoSwitchToFastest);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'NetworkLineEvent.autoSwitchToFastest()';
  }
}

// dart format on
