// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'innovation_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InnovationEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InnovationEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent()';
  }
}

/// @nodoc
class $InnovationEventCopyWith<$Res> {
  $InnovationEventCopyWith(
      InnovationEvent _, $Res Function(InnovationEvent) __);
}

/// Adds pattern-matching-related methods to [InnovationEvent].
extension InnovationEventPatterns on InnovationEvent {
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
    TResult Function(ToggleDontShowAgainAlert value)? toggleDontShowAgainAlert,
    TResult Function(ColseDontShowAgainAlert value)? closeDontShowAgainAlert,
    TResult Function(ConfirmDontShowAgainAlert value)?
        confirmDontShowAgainAlert,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ToggleDontShowAgainAlert() when toggleDontShowAgainAlert != null:
        return toggleDontShowAgainAlert(_that);
      case ColseDontShowAgainAlert() when closeDontShowAgainAlert != null:
        return closeDontShowAgainAlert(_that);
      case ConfirmDontShowAgainAlert() when confirmDontShowAgainAlert != null:
        return confirmDontShowAgainAlert(_that);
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
    required TResult Function(ToggleDontShowAgainAlert value)
        toggleDontShowAgainAlert,
    required TResult Function(ColseDontShowAgainAlert value)
        closeDontShowAgainAlert,
    required TResult Function(ConfirmDontShowAgainAlert value)
        confirmDontShowAgainAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case ToggleDontShowAgainAlert():
        return toggleDontShowAgainAlert(_that);
      case ColseDontShowAgainAlert():
        return closeDontShowAgainAlert(_that);
      case ConfirmDontShowAgainAlert():
        return confirmDontShowAgainAlert(_that);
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
    TResult? Function(ToggleDontShowAgainAlert value)? toggleDontShowAgainAlert,
    TResult? Function(ColseDontShowAgainAlert value)? closeDontShowAgainAlert,
    TResult? Function(ConfirmDontShowAgainAlert value)?
        confirmDontShowAgainAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case ToggleDontShowAgainAlert() when toggleDontShowAgainAlert != null:
        return toggleDontShowAgainAlert(_that);
      case ColseDontShowAgainAlert() when closeDontShowAgainAlert != null:
        return closeDontShowAgainAlert(_that);
      case ConfirmDontShowAgainAlert() when confirmDontShowAgainAlert != null:
        return confirmDontShowAgainAlert(_that);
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
    TResult Function(String? pairId, BuildContext? context, bool? isSheet)?
        initialize,
    TResult Function()? toggleDontShowAgainAlert,
    TResult Function()? closeDontShowAgainAlert,
    TResult Function()? confirmDontShowAgainAlert,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.pairId, _that.context, _that.isSheet);
      case ToggleDontShowAgainAlert() when toggleDontShowAgainAlert != null:
        return toggleDontShowAgainAlert();
      case ColseDontShowAgainAlert() when closeDontShowAgainAlert != null:
        return closeDontShowAgainAlert();
      case ConfirmDontShowAgainAlert() when confirmDontShowAgainAlert != null:
        return confirmDontShowAgainAlert();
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
    required TResult Function(
            String? pairId, BuildContext? context, bool? isSheet)
        initialize,
    required TResult Function() toggleDontShowAgainAlert,
    required TResult Function() closeDontShowAgainAlert,
    required TResult Function() confirmDontShowAgainAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.pairId, _that.context, _that.isSheet);
      case ToggleDontShowAgainAlert():
        return toggleDontShowAgainAlert();
      case ColseDontShowAgainAlert():
        return closeDontShowAgainAlert();
      case ConfirmDontShowAgainAlert():
        return confirmDontShowAgainAlert();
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
    TResult? Function(String? pairId, BuildContext? context, bool? isSheet)?
        initialize,
    TResult? Function()? toggleDontShowAgainAlert,
    TResult? Function()? closeDontShowAgainAlert,
    TResult? Function()? confirmDontShowAgainAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.pairId, _that.context, _that.isSheet);
      case ToggleDontShowAgainAlert() when toggleDontShowAgainAlert != null:
        return toggleDontShowAgainAlert();
      case ColseDontShowAgainAlert() when closeDontShowAgainAlert != null:
        return closeDontShowAgainAlert();
      case ConfirmDontShowAgainAlert() when confirmDontShowAgainAlert != null:
        return confirmDontShowAgainAlert();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements InnovationEvent {
  const Initialize({this.pairId, this.context, this.isSheet});

  final String? pairId;
  final BuildContext? context;
  final bool? isSheet;

  /// Create a copy of InnovationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeCopyWith<Initialize> get copyWith =>
      _$InitializeCopyWithImpl<Initialize>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initialize &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.isSheet, isSheet) || other.isSheet == isSheet));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, context, isSheet);

  @override
  String toString() {
    return 'InnovationEvent.initialize(pairId: $pairId, context: $context, isSheet: $isSheet)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $InnovationEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String? pairId, BuildContext? context, bool? isSheet});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of InnovationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? context = freezed,
    Object? isSheet = freezed,
  }) {
    return _then(Initialize(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      context: freezed == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext?,
      isSheet: freezed == isSheet
          ? _self.isSheet
          : isSheet // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class ToggleDontShowAgainAlert implements InnovationEvent {
  const ToggleDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ToggleDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.toggleDontShowAgainAlert()';
  }
}

/// @nodoc

class ColseDontShowAgainAlert implements InnovationEvent {
  const ColseDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ColseDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.closeDontShowAgainAlert()';
  }
}

/// @nodoc

class ConfirmDontShowAgainAlert implements InnovationEvent {
  const ConfirmDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfirmDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.confirmDontShowAgainAlert()';
  }
}

// dart format on
