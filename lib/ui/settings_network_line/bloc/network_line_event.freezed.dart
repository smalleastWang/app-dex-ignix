// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
