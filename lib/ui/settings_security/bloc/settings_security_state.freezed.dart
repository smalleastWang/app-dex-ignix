// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_security_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsSecurityState {
  List<String> get list;

  /// Create a copy of SettingsSecurityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettingsSecurityStateCopyWith<SettingsSecurityState> get copyWith =>
      _$SettingsSecurityStateCopyWithImpl<SettingsSecurityState>(
          this as SettingsSecurityState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingsSecurityState &&
            const DeepCollectionEquality().equals(other.list, list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(list));

  @override
  String toString() {
    return 'SettingsSecurityState(list: $list)';
  }
}

/// @nodoc
abstract mixin class $SettingsSecurityStateCopyWith<$Res> {
  factory $SettingsSecurityStateCopyWith(SettingsSecurityState value,
          $Res Function(SettingsSecurityState) _then) =
      _$SettingsSecurityStateCopyWithImpl;
  @useResult
  $Res call({List<String> list});
}

/// @nodoc
class _$SettingsSecurityStateCopyWithImpl<$Res>
    implements $SettingsSecurityStateCopyWith<$Res> {
  _$SettingsSecurityStateCopyWithImpl(this._self, this._then);

  final SettingsSecurityState _self;
  final $Res Function(SettingsSecurityState) _then;

  /// Create a copy of SettingsSecurityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = null,
  }) {
    return _then(_self.copyWith(
      list: null == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SettingsSecurityState].
extension SettingsSecurityStatePatterns on SettingsSecurityState {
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
    TResult Function(_SettingsSecurityState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState() when $default != null:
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
    TResult Function(_SettingsSecurityState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState():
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
    TResult? Function(_SettingsSecurityState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState() when $default != null:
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
    TResult Function(List<String> list)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState() when $default != null:
        return $default(_that.list);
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
    TResult Function(List<String> list) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState():
        return $default(_that.list);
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
    TResult? Function(List<String> list)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsSecurityState() when $default != null:
        return $default(_that.list);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SettingsSecurityState implements SettingsSecurityState {
  const _SettingsSecurityState(
      {final List<String> list = const ["设备1信息", "设备2信息"]})
      : _list = list;

  final List<String> _list;
  @override
  @JsonKey()
  List<String> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  /// Create a copy of SettingsSecurityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettingsSecurityStateCopyWith<_SettingsSecurityState> get copyWith =>
      __$SettingsSecurityStateCopyWithImpl<_SettingsSecurityState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SettingsSecurityState &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @override
  String toString() {
    return 'SettingsSecurityState(list: $list)';
  }
}

/// @nodoc
abstract mixin class _$SettingsSecurityStateCopyWith<$Res>
    implements $SettingsSecurityStateCopyWith<$Res> {
  factory _$SettingsSecurityStateCopyWith(_SettingsSecurityState value,
          $Res Function(_SettingsSecurityState) _then) =
      __$SettingsSecurityStateCopyWithImpl;
  @override
  @useResult
  $Res call({List<String> list});
}

/// @nodoc
class __$SettingsSecurityStateCopyWithImpl<$Res>
    implements _$SettingsSecurityStateCopyWith<$Res> {
  __$SettingsSecurityStateCopyWithImpl(this._self, this._then);

  final _SettingsSecurityState _self;
  final $Res Function(_SettingsSecurityState) _then;

  /// Create a copy of SettingsSecurityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? list = null,
  }) {
    return _then(_SettingsSecurityState(
      list: null == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

// dart format on
