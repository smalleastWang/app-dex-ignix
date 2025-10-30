// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent()';
  }
}

/// @nodoc
class $ProfileEventCopyWith<$Res> {
  $ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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
    TResult Function(Initialize value)? initialize,
    TResult Function(ReloadAccountPositions value)? reloadAccountPositions,
    TResult Function(UpdateAccountPositions value)? updateAccountPositions,
    TResult Function(AuthSwitchAmount value)? authSwitchAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ReloadAccountPositions() when reloadAccountPositions != null:
        return reloadAccountPositions(_that);
      case UpdateAccountPositions() when updateAccountPositions != null:
        return updateAccountPositions(_that);
      case AuthSwitchAmount() when authSwitchAmount != null:
        return authSwitchAmount(_that);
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
    required TResult Function(Initialize value) initialize,
    required TResult Function(ReloadAccountPositions value)
        reloadAccountPositions,
    required TResult Function(UpdateAccountPositions value)
        updateAccountPositions,
    required TResult Function(AuthSwitchAmount value) authSwitchAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case ReloadAccountPositions():
        return reloadAccountPositions(_that);
      case UpdateAccountPositions():
        return updateAccountPositions(_that);
      case AuthSwitchAmount():
        return authSwitchAmount(_that);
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
    TResult? Function(Initialize value)? initialize,
    TResult? Function(ReloadAccountPositions value)? reloadAccountPositions,
    TResult? Function(UpdateAccountPositions value)? updateAccountPositions,
    TResult? Function(AuthSwitchAmount value)? authSwitchAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ReloadAccountPositions() when reloadAccountPositions != null:
        return reloadAccountPositions(_that);
      case UpdateAccountPositions() when updateAccountPositions != null:
        return updateAccountPositions(_that);
      case AuthSwitchAmount() when authSwitchAmount != null:
        return authSwitchAmount(_that);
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
    TResult Function()? initialize,
    TResult Function()? reloadAccountPositions,
    TResult Function(List<PositionItemWrap> items)? updateAccountPositions,
    TResult Function()? authSwitchAmount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case ReloadAccountPositions() when reloadAccountPositions != null:
        return reloadAccountPositions();
      case UpdateAccountPositions() when updateAccountPositions != null:
        return updateAccountPositions(_that.items);
      case AuthSwitchAmount() when authSwitchAmount != null:
        return authSwitchAmount();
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
    required TResult Function() initialize,
    required TResult Function() reloadAccountPositions,
    required TResult Function(List<PositionItemWrap> items)
        updateAccountPositions,
    required TResult Function() authSwitchAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize();
      case ReloadAccountPositions():
        return reloadAccountPositions();
      case UpdateAccountPositions():
        return updateAccountPositions(_that.items);
      case AuthSwitchAmount():
        return authSwitchAmount();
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
    TResult? Function()? initialize,
    TResult? Function()? reloadAccountPositions,
    TResult? Function(List<PositionItemWrap> items)? updateAccountPositions,
    TResult? Function()? authSwitchAmount,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case ReloadAccountPositions() when reloadAccountPositions != null:
        return reloadAccountPositions();
      case UpdateAccountPositions() when updateAccountPositions != null:
        return updateAccountPositions(_that.items);
      case AuthSwitchAmount() when authSwitchAmount != null:
        return authSwitchAmount();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements ProfileEvent {
  const Initialize();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialize);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent.initialize()';
  }
}

/// @nodoc

class ReloadAccountPositions implements ProfileEvent {
  const ReloadAccountPositions();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadAccountPositions);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent.reloadAccountPositions()';
  }
}

/// @nodoc

class UpdateAccountPositions implements ProfileEvent {
  const UpdateAccountPositions({required final List<PositionItemWrap> items})
      : _items = items;

  final List<PositionItemWrap> _items;
  List<PositionItemWrap> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateAccountPositionsCopyWith<UpdateAccountPositions> get copyWith =>
      _$UpdateAccountPositionsCopyWithImpl<UpdateAccountPositions>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateAccountPositions &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'ProfileEvent.updateAccountPositions(items: $items)';
  }
}

/// @nodoc
abstract mixin class $UpdateAccountPositionsCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory $UpdateAccountPositionsCopyWith(UpdateAccountPositions value,
          $Res Function(UpdateAccountPositions) _then) =
      _$UpdateAccountPositionsCopyWithImpl;
  @useResult
  $Res call({List<PositionItemWrap> items});
}

/// @nodoc
class _$UpdateAccountPositionsCopyWithImpl<$Res>
    implements $UpdateAccountPositionsCopyWith<$Res> {
  _$UpdateAccountPositionsCopyWithImpl(this._self, this._then);

  final UpdateAccountPositions _self;
  final $Res Function(UpdateAccountPositions) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(UpdateAccountPositions(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PositionItemWrap>,
    ));
  }
}

/// @nodoc

class AuthSwitchAmount implements ProfileEvent {
  const AuthSwitchAmount();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AuthSwitchAmount);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileEvent.authSwitchAmount()';
  }
}

// dart format on
