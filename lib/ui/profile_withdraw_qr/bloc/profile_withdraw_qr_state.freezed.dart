// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_withdraw_qr_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileWithdrawQrState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileWithdrawQrState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawQrState()';
  }
}

/// @nodoc
class $ProfileWithdrawQrStateCopyWith<$Res> {
  $ProfileWithdrawQrStateCopyWith(
      ProfileWithdrawQrState _, $Res Function(ProfileWithdrawQrState) __);
}

/// Adds pattern-matching-related methods to [ProfileWithdrawQrState].
extension ProfileWithdrawQrStatePatterns on ProfileWithdrawQrState {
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
    TResult Function(Granted value)? granted,
    TResult Function(Denied value)? denied,
    TResult Function(PermanentlyDenied value)? permanentlyDenied,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Granted() when granted != null:
        return granted(_that);
      case Denied() when denied != null:
        return denied(_that);
      case PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied(_that);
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
    required TResult Function(Granted value) granted,
    required TResult Function(Denied value) denied,
    required TResult Function(PermanentlyDenied value) permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case Granted():
        return granted(_that);
      case Denied():
        return denied(_that);
      case PermanentlyDenied():
        return permanentlyDenied(_that);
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
    TResult? Function(Granted value)? granted,
    TResult? Function(Denied value)? denied,
    TResult? Function(PermanentlyDenied value)? permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Granted() when granted != null:
        return granted(_that);
      case Denied() when denied != null:
        return denied(_that);
      case PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied(_that);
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
    TResult Function()? granted,
    TResult Function()? denied,
    TResult Function()? permanentlyDenied,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Granted() when granted != null:
        return granted();
      case Denied() when denied != null:
        return denied();
      case PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied();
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
    required TResult Function() granted,
    required TResult Function() denied,
    required TResult Function() permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case Granted():
        return granted();
      case Denied():
        return denied();
      case PermanentlyDenied():
        return permanentlyDenied();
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
    TResult? Function()? granted,
    TResult? Function()? denied,
    TResult? Function()? permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Granted() when granted != null:
        return granted();
      case Denied() when denied != null:
        return denied();
      case PermanentlyDenied() when permanentlyDenied != null:
        return permanentlyDenied();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements ProfileWithdrawQrState {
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
    return 'ProfileWithdrawQrState.initial()';
  }
}

/// @nodoc

class Granted implements ProfileWithdrawQrState {
  const Granted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Granted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawQrState.granted()';
  }
}

/// @nodoc

class Denied implements ProfileWithdrawQrState {
  const Denied();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Denied);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawQrState.denied()';
  }
}

/// @nodoc

class PermanentlyDenied implements ProfileWithdrawQrState {
  const PermanentlyDenied();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PermanentlyDenied);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileWithdrawQrState.permanentlyDenied()';
  }
}

// dart format on
