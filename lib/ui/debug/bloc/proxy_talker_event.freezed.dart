// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proxy_talker_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProxyTalkerEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProxyTalkerEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProxyTalkerEvent()';
  }
}

/// @nodoc
class $ProxyTalkerEventCopyWith<$Res> {
  $ProxyTalkerEventCopyWith(
      ProxyTalkerEvent _, $Res Function(ProxyTalkerEvent) __);
}

/// Adds pattern-matching-related methods to [ProxyTalkerEvent].
extension ProxyTalkerEventPatterns on ProxyTalkerEvent {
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
    TResult Function(Initial value)? initial,
    TResult Function(SetEnable value)? setEnable,
    TResult Function(SetProxy value)? setProxy,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SetEnable() when setEnable != null:
        return setEnable(_that);
      case SetProxy() when setProxy != null:
        return setProxy(_that);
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
    required TResult Function(Initial value) initial,
    required TResult Function(SetEnable value) setEnable,
    required TResult Function(SetProxy value) setProxy,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case SetEnable():
        return setEnable(_that);
      case SetProxy():
        return setProxy(_that);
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
    TResult? Function(Initial value)? initial,
    TResult? Function(SetEnable value)? setEnable,
    TResult? Function(SetProxy value)? setProxy,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SetEnable() when setEnable != null:
        return setEnable(_that);
      case SetProxy() when setProxy != null:
        return setProxy(_that);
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
    TResult Function(bool enabled, String proxy)? setEnable,
    TResult Function(String proxy)? setProxy,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case SetEnable() when setEnable != null:
        return setEnable(_that.enabled, _that.proxy);
      case SetProxy() when setProxy != null:
        return setProxy(_that.proxy);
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
    required TResult Function(bool enabled, String proxy) setEnable,
    required TResult Function(String proxy) setProxy,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case SetEnable():
        return setEnable(_that.enabled, _that.proxy);
      case SetProxy():
        return setProxy(_that.proxy);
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
    TResult? Function(bool enabled, String proxy)? setEnable,
    TResult? Function(String proxy)? setProxy,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case SetEnable() when setEnable != null:
        return setEnable(_that.enabled, _that.proxy);
      case SetProxy() when setProxy != null:
        return setProxy(_that.proxy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements ProxyTalkerEvent {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProxyTalkerEvent.initial()';
  }
}

/// @nodoc

class SetEnable implements ProxyTalkerEvent {
  const SetEnable(this.enabled, this.proxy);

  final bool enabled;
  final String proxy;

  /// Create a copy of ProxyTalkerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetEnableCopyWith<SetEnable> get copyWith =>
      _$SetEnableCopyWithImpl<SetEnable>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetEnable &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.proxy, proxy) || other.proxy == proxy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, enabled, proxy);

  @override
  String toString() {
    return 'ProxyTalkerEvent.setEnable(enabled: $enabled, proxy: $proxy)';
  }
}

/// @nodoc
abstract mixin class $SetEnableCopyWith<$Res>
    implements $ProxyTalkerEventCopyWith<$Res> {
  factory $SetEnableCopyWith(SetEnable value, $Res Function(SetEnable) _then) =
      _$SetEnableCopyWithImpl;
  @useResult
  $Res call({bool enabled, String proxy});
}

/// @nodoc
class _$SetEnableCopyWithImpl<$Res> implements $SetEnableCopyWith<$Res> {
  _$SetEnableCopyWithImpl(this._self, this._then);

  final SetEnable _self;
  final $Res Function(SetEnable) _then;

  /// Create a copy of ProxyTalkerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? enabled = null,
    Object? proxy = null,
  }) {
    return _then(SetEnable(
      null == enabled
          ? _self.enabled
          : enabled // ignore: cast_nullable_to_non_nullable
              as bool,
      null == proxy
          ? _self.proxy
          : proxy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SetProxy implements ProxyTalkerEvent {
  const SetProxy(this.proxy);

  final String proxy;

  /// Create a copy of ProxyTalkerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetProxyCopyWith<SetProxy> get copyWith =>
      _$SetProxyCopyWithImpl<SetProxy>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetProxy &&
            (identical(other.proxy, proxy) || other.proxy == proxy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, proxy);

  @override
  String toString() {
    return 'ProxyTalkerEvent.setProxy(proxy: $proxy)';
  }
}

/// @nodoc
abstract mixin class $SetProxyCopyWith<$Res>
    implements $ProxyTalkerEventCopyWith<$Res> {
  factory $SetProxyCopyWith(SetProxy value, $Res Function(SetProxy) _then) =
      _$SetProxyCopyWithImpl;
  @useResult
  $Res call({String proxy});
}

/// @nodoc
class _$SetProxyCopyWithImpl<$Res> implements $SetProxyCopyWith<$Res> {
  _$SetProxyCopyWithImpl(this._self, this._then);

  final SetProxy _self;
  final $Res Function(SetProxy) _then;

  /// Create a copy of ProxyTalkerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? proxy = null,
  }) {
    return _then(SetProxy(
      null == proxy
          ? _self.proxy
          : proxy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
