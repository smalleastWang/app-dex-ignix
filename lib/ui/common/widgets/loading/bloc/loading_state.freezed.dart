// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loading_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoadingState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadingState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoadingState()';
  }
}

/// @nodoc
class $LoadingStateCopyWith<$Res> {
  $LoadingStateCopyWith(LoadingState _, $Res Function(LoadingState) __);
}

/// Adds pattern-matching-related methods to [LoadingState].
extension LoadingStatePatterns on LoadingState {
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
    TResult Function(ShowedLoading value)? showedLoading,
    TResult Function(DismissedLoading value)? dismissedLoading,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ShowedLoading() when showedLoading != null:
        return showedLoading(_that);
      case DismissedLoading() when dismissedLoading != null:
        return dismissedLoading(_that);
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
    required TResult Function(ShowedLoading value) showedLoading,
    required TResult Function(DismissedLoading value) dismissedLoading,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case ShowedLoading():
        return showedLoading(_that);
      case DismissedLoading():
        return dismissedLoading(_that);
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
    TResult? Function(ShowedLoading value)? showedLoading,
    TResult? Function(DismissedLoading value)? dismissedLoading,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case ShowedLoading() when showedLoading != null:
        return showedLoading(_that);
      case DismissedLoading() when dismissedLoading != null:
        return dismissedLoading(_that);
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
    TResult Function(String message)? showedLoading,
    TResult Function()? dismissedLoading,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ShowedLoading() when showedLoading != null:
        return showedLoading(_that.message);
      case DismissedLoading() when dismissedLoading != null:
        return dismissedLoading();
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
    required TResult Function(String message) showedLoading,
    required TResult Function() dismissedLoading,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case ShowedLoading():
        return showedLoading(_that.message);
      case DismissedLoading():
        return dismissedLoading();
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
    TResult? Function(String message)? showedLoading,
    TResult? Function()? dismissedLoading,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case ShowedLoading() when showedLoading != null:
        return showedLoading(_that.message);
      case DismissedLoading() when dismissedLoading != null:
        return dismissedLoading();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements LoadingState {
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
    return 'LoadingState.initial()';
  }
}

/// @nodoc

class ShowedLoading implements LoadingState {
  const ShowedLoading({this.message = ''});

  @JsonKey()
  final String message;

  /// Create a copy of LoadingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShowedLoadingCopyWith<ShowedLoading> get copyWith =>
      _$ShowedLoadingCopyWithImpl<ShowedLoading>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShowedLoading &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LoadingState.showedLoading(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ShowedLoadingCopyWith<$Res>
    implements $LoadingStateCopyWith<$Res> {
  factory $ShowedLoadingCopyWith(
          ShowedLoading value, $Res Function(ShowedLoading) _then) =
      _$ShowedLoadingCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ShowedLoadingCopyWithImpl<$Res>
    implements $ShowedLoadingCopyWith<$Res> {
  _$ShowedLoadingCopyWithImpl(this._self, this._then);

  final ShowedLoading _self;
  final $Res Function(ShowedLoading) _then;

  /// Create a copy of LoadingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ShowedLoading(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class DismissedLoading implements LoadingState {
  const DismissedLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DismissedLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoadingState.dismissedLoading()';
  }
}

// dart format on
