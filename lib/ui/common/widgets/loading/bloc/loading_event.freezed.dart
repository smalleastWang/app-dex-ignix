// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loading_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoadingEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadingEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoadingEvent()';
  }
}

/// @nodoc
class $LoadingEventCopyWith<$Res> {
  $LoadingEventCopyWith(LoadingEvent _, $Res Function(LoadingEvent) __);
}

/// Adds pattern-matching-related methods to [LoadingEvent].
extension LoadingEventPatterns on LoadingEvent {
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
    TResult Function(ShowLoading value)? showLoading,
    TResult Function(DismissLoading value)? dismissLoading,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading() when showLoading != null:
        return showLoading(_that);
      case DismissLoading() when dismissLoading != null:
        return dismissLoading(_that);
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
    required TResult Function(ShowLoading value) showLoading,
    required TResult Function(DismissLoading value) dismissLoading,
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading():
        return showLoading(_that);
      case DismissLoading():
        return dismissLoading(_that);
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
    TResult? Function(ShowLoading value)? showLoading,
    TResult? Function(DismissLoading value)? dismissLoading,
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading() when showLoading != null:
        return showLoading(_that);
      case DismissLoading() when dismissLoading != null:
        return dismissLoading(_that);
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
    TResult Function(String message)? showLoading,
    TResult Function()? dismissLoading,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading() when showLoading != null:
        return showLoading(_that.message);
      case DismissLoading() when dismissLoading != null:
        return dismissLoading();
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
    required TResult Function(String message) showLoading,
    required TResult Function() dismissLoading,
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading():
        return showLoading(_that.message);
      case DismissLoading():
        return dismissLoading();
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
    TResult? Function(String message)? showLoading,
    TResult? Function()? dismissLoading,
  }) {
    final _that = this;
    switch (_that) {
      case ShowLoading() when showLoading != null:
        return showLoading(_that.message);
      case DismissLoading() when dismissLoading != null:
        return dismissLoading();
      case _:
        return null;
    }
  }
}

/// @nodoc

class ShowLoading implements LoadingEvent {
  const ShowLoading(this.message);

  final String message;

  /// Create a copy of LoadingEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShowLoadingCopyWith<ShowLoading> get copyWith =>
      _$ShowLoadingCopyWithImpl<ShowLoading>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShowLoading &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LoadingEvent.showLoading(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ShowLoadingCopyWith<$Res>
    implements $LoadingEventCopyWith<$Res> {
  factory $ShowLoadingCopyWith(
          ShowLoading value, $Res Function(ShowLoading) _then) =
      _$ShowLoadingCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ShowLoadingCopyWithImpl<$Res> implements $ShowLoadingCopyWith<$Res> {
  _$ShowLoadingCopyWithImpl(this._self, this._then);

  final ShowLoading _self;
  final $Res Function(ShowLoading) _then;

  /// Create a copy of LoadingEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ShowLoading(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class DismissLoading implements LoadingEvent {
  const DismissLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DismissLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoadingEvent.dismissLoading()';
  }
}

// dart format on
