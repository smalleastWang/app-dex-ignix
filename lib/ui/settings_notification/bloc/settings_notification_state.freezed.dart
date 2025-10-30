// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_notification_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsNotificationState {
  bool get isPositionStatus;
  bool get isNewListing;

  /// Create a copy of SettingsNotificationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettingsNotificationStateCopyWith<SettingsNotificationState> get copyWith =>
      _$SettingsNotificationStateCopyWithImpl<SettingsNotificationState>(
          this as SettingsNotificationState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingsNotificationState &&
            (identical(other.isPositionStatus, isPositionStatus) ||
                other.isPositionStatus == isPositionStatus) &&
            (identical(other.isNewListing, isNewListing) ||
                other.isNewListing == isNewListing));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isPositionStatus, isNewListing);

  @override
  String toString() {
    return 'SettingsNotificationState(isPositionStatus: $isPositionStatus, isNewListing: $isNewListing)';
  }
}

/// @nodoc
abstract mixin class $SettingsNotificationStateCopyWith<$Res> {
  factory $SettingsNotificationStateCopyWith(SettingsNotificationState value,
          $Res Function(SettingsNotificationState) _then) =
      _$SettingsNotificationStateCopyWithImpl;
  @useResult
  $Res call({bool isPositionStatus, bool isNewListing});
}

/// @nodoc
class _$SettingsNotificationStateCopyWithImpl<$Res>
    implements $SettingsNotificationStateCopyWith<$Res> {
  _$SettingsNotificationStateCopyWithImpl(this._self, this._then);

  final SettingsNotificationState _self;
  final $Res Function(SettingsNotificationState) _then;

  /// Create a copy of SettingsNotificationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPositionStatus = null,
    Object? isNewListing = null,
  }) {
    return _then(_self.copyWith(
      isPositionStatus: null == isPositionStatus
          ? _self.isPositionStatus
          : isPositionStatus // ignore: cast_nullable_to_non_nullable
              as bool,
      isNewListing: null == isNewListing
          ? _self.isNewListing
          : isNewListing // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [SettingsNotificationState].
extension SettingsNotificationStatePatterns on SettingsNotificationState {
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
    TResult Function(_SettingsNotificationState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState() when $default != null:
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
    TResult Function(_SettingsNotificationState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState():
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
    TResult? Function(_SettingsNotificationState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState() when $default != null:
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
    TResult Function(bool isPositionStatus, bool isNewListing)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState() when $default != null:
        return $default(_that.isPositionStatus, _that.isNewListing);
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
    TResult Function(bool isPositionStatus, bool isNewListing) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState():
        return $default(_that.isPositionStatus, _that.isNewListing);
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
    TResult? Function(bool isPositionStatus, bool isNewListing)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SettingsNotificationState() when $default != null:
        return $default(_that.isPositionStatus, _that.isNewListing);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SettingsNotificationState implements SettingsNotificationState {
  const _SettingsNotificationState(
      {this.isPositionStatus = false, this.isNewListing = false});

  @override
  @JsonKey()
  final bool isPositionStatus;
  @override
  @JsonKey()
  final bool isNewListing;

  /// Create a copy of SettingsNotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettingsNotificationStateCopyWith<_SettingsNotificationState>
      get copyWith =>
          __$SettingsNotificationStateCopyWithImpl<_SettingsNotificationState>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SettingsNotificationState &&
            (identical(other.isPositionStatus, isPositionStatus) ||
                other.isPositionStatus == isPositionStatus) &&
            (identical(other.isNewListing, isNewListing) ||
                other.isNewListing == isNewListing));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isPositionStatus, isNewListing);

  @override
  String toString() {
    return 'SettingsNotificationState(isPositionStatus: $isPositionStatus, isNewListing: $isNewListing)';
  }
}

/// @nodoc
abstract mixin class _$SettingsNotificationStateCopyWith<$Res>
    implements $SettingsNotificationStateCopyWith<$Res> {
  factory _$SettingsNotificationStateCopyWith(_SettingsNotificationState value,
          $Res Function(_SettingsNotificationState) _then) =
      __$SettingsNotificationStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool isPositionStatus, bool isNewListing});
}

/// @nodoc
class __$SettingsNotificationStateCopyWithImpl<$Res>
    implements _$SettingsNotificationStateCopyWith<$Res> {
  __$SettingsNotificationStateCopyWithImpl(this._self, this._then);

  final _SettingsNotificationState _self;
  final $Res Function(_SettingsNotificationState) _then;

  /// Create a copy of SettingsNotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isPositionStatus = null,
    Object? isNewListing = null,
  }) {
    return _then(_SettingsNotificationState(
      isPositionStatus: null == isPositionStatus
          ? _self.isPositionStatus
          : isPositionStatus // ignore: cast_nullable_to_non_nullable
              as bool,
      isNewListing: null == isNewListing
          ? _self.isNewListing
          : isNewListing // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
