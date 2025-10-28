// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
