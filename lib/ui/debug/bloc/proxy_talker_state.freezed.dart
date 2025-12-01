// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proxy_talker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProxyTalkerState {
  bool get isEnabled;
  String get proxy;

  /// Create a copy of ProxyTalkerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProxyTalkerStateCopyWith<ProxyTalkerState> get copyWith =>
      _$ProxyTalkerStateCopyWithImpl<ProxyTalkerState>(
          this as ProxyTalkerState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProxyTalkerState &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.proxy, proxy) || other.proxy == proxy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isEnabled, proxy);

  @override
  String toString() {
    return 'ProxyTalkerState(isEnabled: $isEnabled, proxy: $proxy)';
  }
}

/// @nodoc
abstract mixin class $ProxyTalkerStateCopyWith<$Res> {
  factory $ProxyTalkerStateCopyWith(
          ProxyTalkerState value, $Res Function(ProxyTalkerState) _then) =
      _$ProxyTalkerStateCopyWithImpl;
  @useResult
  $Res call({bool isEnabled, String proxy});
}

/// @nodoc
class _$ProxyTalkerStateCopyWithImpl<$Res>
    implements $ProxyTalkerStateCopyWith<$Res> {
  _$ProxyTalkerStateCopyWithImpl(this._self, this._then);

  final ProxyTalkerState _self;
  final $Res Function(ProxyTalkerState) _then;

  /// Create a copy of ProxyTalkerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isEnabled = null,
    Object? proxy = null,
  }) {
    return _then(_self.copyWith(
      isEnabled: null == isEnabled
          ? _self.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      proxy: null == proxy
          ? _self.proxy
          : proxy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProxyTalkerState].
extension ProxyTalkerStatePatterns on ProxyTalkerState {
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
    TResult Function(_ProxyTalkerState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState() when $default != null:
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
    TResult Function(_ProxyTalkerState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState():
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
    TResult? Function(_ProxyTalkerState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState() when $default != null:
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
    TResult Function(bool isEnabled, String proxy)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState() when $default != null:
        return $default(_that.isEnabled, _that.proxy);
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
    TResult Function(bool isEnabled, String proxy) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState():
        return $default(_that.isEnabled, _that.proxy);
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
    TResult? Function(bool isEnabled, String proxy)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProxyTalkerState() when $default != null:
        return $default(_that.isEnabled, _that.proxy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProxyTalkerState implements ProxyTalkerState {
  const _ProxyTalkerState({this.isEnabled = false, this.proxy = ''});

  @override
  @JsonKey()
  final bool isEnabled;
  @override
  @JsonKey()
  final String proxy;

  /// Create a copy of ProxyTalkerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProxyTalkerStateCopyWith<_ProxyTalkerState> get copyWith =>
      __$ProxyTalkerStateCopyWithImpl<_ProxyTalkerState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProxyTalkerState &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.proxy, proxy) || other.proxy == proxy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isEnabled, proxy);

  @override
  String toString() {
    return 'ProxyTalkerState(isEnabled: $isEnabled, proxy: $proxy)';
  }
}

/// @nodoc
abstract mixin class _$ProxyTalkerStateCopyWith<$Res>
    implements $ProxyTalkerStateCopyWith<$Res> {
  factory _$ProxyTalkerStateCopyWith(
          _ProxyTalkerState value, $Res Function(_ProxyTalkerState) _then) =
      __$ProxyTalkerStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool isEnabled, String proxy});
}

/// @nodoc
class __$ProxyTalkerStateCopyWithImpl<$Res>
    implements _$ProxyTalkerStateCopyWith<$Res> {
  __$ProxyTalkerStateCopyWithImpl(this._self, this._then);

  final _ProxyTalkerState _self;
  final $Res Function(_ProxyTalkerState) _then;

  /// Create a copy of ProxyTalkerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isEnabled = null,
    Object? proxy = null,
  }) {
    return _then(_ProxyTalkerState(
      isEnabled: null == isEnabled
          ? _self.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      proxy: null == proxy
          ? _self.proxy
          : proxy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
