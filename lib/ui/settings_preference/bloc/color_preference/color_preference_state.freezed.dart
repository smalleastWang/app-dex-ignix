// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'color_preference_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ColorPreferenceState {
  KLineColorModel get color;

  /// Create a copy of ColorPreferenceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ColorPreferenceStateCopyWith<ColorPreferenceState> get copyWith =>
      _$ColorPreferenceStateCopyWithImpl<ColorPreferenceState>(
          this as ColorPreferenceState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ColorPreferenceState &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode => Object.hash(runtimeType, color);

  @override
  String toString() {
    return 'ColorPreferenceState(color: $color)';
  }
}

/// @nodoc
abstract mixin class $ColorPreferenceStateCopyWith<$Res> {
  factory $ColorPreferenceStateCopyWith(ColorPreferenceState value,
          $Res Function(ColorPreferenceState) _then) =
      _$ColorPreferenceStateCopyWithImpl;
  @useResult
  $Res call({KLineColorModel color});
}

/// @nodoc
class _$ColorPreferenceStateCopyWithImpl<$Res>
    implements $ColorPreferenceStateCopyWith<$Res> {
  _$ColorPreferenceStateCopyWithImpl(this._self, this._then);

  final ColorPreferenceState _self;
  final $Res Function(ColorPreferenceState) _then;

  /// Create a copy of ColorPreferenceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? color = null,
  }) {
    return _then(_self.copyWith(
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as KLineColorModel,
    ));
  }
}

/// Adds pattern-matching-related methods to [ColorPreferenceState].
extension ColorPreferenceStatePatterns on ColorPreferenceState {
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
    TResult Function(_ColorPreferenceState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState() when $default != null:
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
    TResult Function(_ColorPreferenceState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState():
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
    TResult? Function(_ColorPreferenceState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState() when $default != null:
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
    TResult Function(KLineColorModel color)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState() when $default != null:
        return $default(_that.color);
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
    TResult Function(KLineColorModel color) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState():
        return $default(_that.color);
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
    TResult? Function(KLineColorModel color)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ColorPreferenceState() when $default != null:
        return $default(_that.color);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ColorPreferenceState implements ColorPreferenceState {
  const _ColorPreferenceState({this.color = KLineColorModel.greenUp});

  @override
  @JsonKey()
  final KLineColorModel color;

  /// Create a copy of ColorPreferenceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ColorPreferenceStateCopyWith<_ColorPreferenceState> get copyWith =>
      __$ColorPreferenceStateCopyWithImpl<_ColorPreferenceState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ColorPreferenceState &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode => Object.hash(runtimeType, color);

  @override
  String toString() {
    return 'ColorPreferenceState(color: $color)';
  }
}

/// @nodoc
abstract mixin class _$ColorPreferenceStateCopyWith<$Res>
    implements $ColorPreferenceStateCopyWith<$Res> {
  factory _$ColorPreferenceStateCopyWith(_ColorPreferenceState value,
          $Res Function(_ColorPreferenceState) _then) =
      __$ColorPreferenceStateCopyWithImpl;
  @override
  @useResult
  $Res call({KLineColorModel color});
}

/// @nodoc
class __$ColorPreferenceStateCopyWithImpl<$Res>
    implements _$ColorPreferenceStateCopyWith<$Res> {
  __$ColorPreferenceStateCopyWithImpl(this._self, this._then);

  final _ColorPreferenceState _self;
  final $Res Function(_ColorPreferenceState) _then;

  /// Create a copy of ColorPreferenceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? color = null,
  }) {
    return _then(_ColorPreferenceState(
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as KLineColorModel,
    ));
  }
}

// dart format on
