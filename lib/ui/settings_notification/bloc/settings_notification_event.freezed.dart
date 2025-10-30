// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_notification_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsNotificationEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingsNotificationEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsNotificationEvent()';
  }
}

/// @nodoc
class $SettingsNotificationEventCopyWith<$Res> {
  $SettingsNotificationEventCopyWith(
      SettingsNotificationEvent _, $Res Function(SettingsNotificationEvent) __);
}

/// Adds pattern-matching-related methods to [SettingsNotificationEvent].
extension SettingsNotificationEventPatterns on SettingsNotificationEvent {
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
    TResult Function(SettingsNotificationInitial value)? initial,
    TResult Function(SetPositionStatus value)? setPositionStatus,
    TResult Function(SetNewListing value)? setNewListing,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial() when initial != null:
        return initial(_that);
      case SetPositionStatus() when setPositionStatus != null:
        return setPositionStatus(_that);
      case SetNewListing() when setNewListing != null:
        return setNewListing(_that);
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
    required TResult Function(SettingsNotificationInitial value) initial,
    required TResult Function(SetPositionStatus value) setPositionStatus,
    required TResult Function(SetNewListing value) setNewListing,
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial():
        return initial(_that);
      case SetPositionStatus():
        return setPositionStatus(_that);
      case SetNewListing():
        return setNewListing(_that);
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
    TResult? Function(SettingsNotificationInitial value)? initial,
    TResult? Function(SetPositionStatus value)? setPositionStatus,
    TResult? Function(SetNewListing value)? setNewListing,
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial() when initial != null:
        return initial(_that);
      case SetPositionStatus() when setPositionStatus != null:
        return setPositionStatus(_that);
      case SetNewListing() when setNewListing != null:
        return setNewListing(_that);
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
    TResult Function(bool isPositionStatus)? setPositionStatus,
    TResult Function(bool isNewListing)? setNewListing,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial() when initial != null:
        return initial();
      case SetPositionStatus() when setPositionStatus != null:
        return setPositionStatus(_that.isPositionStatus);
      case SetNewListing() when setNewListing != null:
        return setNewListing(_that.isNewListing);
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
    required TResult Function(bool isPositionStatus) setPositionStatus,
    required TResult Function(bool isNewListing) setNewListing,
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial():
        return initial();
      case SetPositionStatus():
        return setPositionStatus(_that.isPositionStatus);
      case SetNewListing():
        return setNewListing(_that.isNewListing);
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
    TResult? Function(bool isPositionStatus)? setPositionStatus,
    TResult? Function(bool isNewListing)? setNewListing,
  }) {
    final _that = this;
    switch (_that) {
      case SettingsNotificationInitial() when initial != null:
        return initial();
      case SetPositionStatus() when setPositionStatus != null:
        return setPositionStatus(_that.isPositionStatus);
      case SetNewListing() when setNewListing != null:
        return setNewListing(_that.isNewListing);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SettingsNotificationInitial implements SettingsNotificationEvent {
  const SettingsNotificationInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SettingsNotificationInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsNotificationEvent.initial()';
  }
}

/// @nodoc

class SetPositionStatus implements SettingsNotificationEvent {
  const SetPositionStatus({required this.isPositionStatus});

  final bool isPositionStatus;

  /// Create a copy of SettingsNotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetPositionStatusCopyWith<SetPositionStatus> get copyWith =>
      _$SetPositionStatusCopyWithImpl<SetPositionStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetPositionStatus &&
            (identical(other.isPositionStatus, isPositionStatus) ||
                other.isPositionStatus == isPositionStatus));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isPositionStatus);

  @override
  String toString() {
    return 'SettingsNotificationEvent.setPositionStatus(isPositionStatus: $isPositionStatus)';
  }
}

/// @nodoc
abstract mixin class $SetPositionStatusCopyWith<$Res>
    implements $SettingsNotificationEventCopyWith<$Res> {
  factory $SetPositionStatusCopyWith(
          SetPositionStatus value, $Res Function(SetPositionStatus) _then) =
      _$SetPositionStatusCopyWithImpl;
  @useResult
  $Res call({bool isPositionStatus});
}

/// @nodoc
class _$SetPositionStatusCopyWithImpl<$Res>
    implements $SetPositionStatusCopyWith<$Res> {
  _$SetPositionStatusCopyWithImpl(this._self, this._then);

  final SetPositionStatus _self;
  final $Res Function(SetPositionStatus) _then;

  /// Create a copy of SettingsNotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isPositionStatus = null,
  }) {
    return _then(SetPositionStatus(
      isPositionStatus: null == isPositionStatus
          ? _self.isPositionStatus
          : isPositionStatus // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class SetNewListing implements SettingsNotificationEvent {
  const SetNewListing({required this.isNewListing});

  final bool isNewListing;

  /// Create a copy of SettingsNotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetNewListingCopyWith<SetNewListing> get copyWith =>
      _$SetNewListingCopyWithImpl<SetNewListing>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetNewListing &&
            (identical(other.isNewListing, isNewListing) ||
                other.isNewListing == isNewListing));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isNewListing);

  @override
  String toString() {
    return 'SettingsNotificationEvent.setNewListing(isNewListing: $isNewListing)';
  }
}

/// @nodoc
abstract mixin class $SetNewListingCopyWith<$Res>
    implements $SettingsNotificationEventCopyWith<$Res> {
  factory $SetNewListingCopyWith(
          SetNewListing value, $Res Function(SetNewListing) _then) =
      _$SetNewListingCopyWithImpl;
  @useResult
  $Res call({bool isNewListing});
}

/// @nodoc
class _$SetNewListingCopyWithImpl<$Res>
    implements $SetNewListingCopyWith<$Res> {
  _$SetNewListingCopyWithImpl(this._self, this._then);

  final SetNewListing _self;
  final $Res Function(SetNewListing) _then;

  /// Create a copy of SettingsNotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isNewListing = null,
  }) {
    return _then(SetNewListing(
      isNewListing: null == isNewListing
          ? _self.isNewListing
          : isNewListing // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
