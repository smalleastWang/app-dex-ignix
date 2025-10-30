// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_desktop_wallet_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkDesktopWalletState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkDesktopWalletState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletState()';
  }
}

/// @nodoc
class $LinkDesktopWalletStateCopyWith<$Res> {
  $LinkDesktopWalletStateCopyWith(
      LinkDesktopWalletState _, $Res Function(LinkDesktopWalletState) __);
}

/// Adds pattern-matching-related methods to [LinkDesktopWalletState].
extension LinkDesktopWalletStatePatterns on LinkDesktopWalletState {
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
    TResult Function(Failure value)? failure,
    TResult Function(Scanning value)? scanning,
    TResult Function(Linking value)? linking,
    TResult Function(Waiting value)? waiting,
    TResult Function(LoginSuccess value)? loginSuccess,
    TResult Function(Granted value)? granted,
    TResult Function(Denied value)? denied,
    TResult Function(PermanentlyDenied value)? permanentlyDenied,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Failure() when failure != null:
        return failure(_that);
      case Scanning() when scanning != null:
        return scanning(_that);
      case Linking() when linking != null:
        return linking(_that);
      case Waiting() when waiting != null:
        return waiting(_that);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess(_that);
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
    required TResult Function(Failure value) failure,
    required TResult Function(Scanning value) scanning,
    required TResult Function(Linking value) linking,
    required TResult Function(Waiting value) waiting,
    required TResult Function(LoginSuccess value) loginSuccess,
    required TResult Function(Granted value) granted,
    required TResult Function(Denied value) denied,
    required TResult Function(PermanentlyDenied value) permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case Failure():
        return failure(_that);
      case Scanning():
        return scanning(_that);
      case Linking():
        return linking(_that);
      case Waiting():
        return waiting(_that);
      case LoginSuccess():
        return loginSuccess(_that);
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
    TResult? Function(Failure value)? failure,
    TResult? Function(Scanning value)? scanning,
    TResult? Function(Linking value)? linking,
    TResult? Function(Waiting value)? waiting,
    TResult? Function(LoginSuccess value)? loginSuccess,
    TResult? Function(Granted value)? granted,
    TResult? Function(Denied value)? denied,
    TResult? Function(PermanentlyDenied value)? permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Failure() when failure != null:
        return failure(_that);
      case Scanning() when scanning != null:
        return scanning(_that);
      case Linking() when linking != null:
        return linking(_that);
      case Waiting() when waiting != null:
        return waiting(_that);
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess(_that);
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
    TResult Function(String message)? failure,
    TResult Function()? scanning,
    TResult Function()? linking,
    TResult Function()? waiting,
    TResult Function()? loginSuccess,
    TResult Function()? granted,
    TResult Function()? denied,
    TResult Function()? permanentlyDenied,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Failure() when failure != null:
        return failure(_that.message);
      case Scanning() when scanning != null:
        return scanning();
      case Linking() when linking != null:
        return linking();
      case Waiting() when waiting != null:
        return waiting();
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess();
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
    required TResult Function(String message) failure,
    required TResult Function() scanning,
    required TResult Function() linking,
    required TResult Function() waiting,
    required TResult Function() loginSuccess,
    required TResult Function() granted,
    required TResult Function() denied,
    required TResult Function() permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case Failure():
        return failure(_that.message);
      case Scanning():
        return scanning();
      case Linking():
        return linking();
      case Waiting():
        return waiting();
      case LoginSuccess():
        return loginSuccess();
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
    TResult? Function(String message)? failure,
    TResult? Function()? scanning,
    TResult? Function()? linking,
    TResult? Function()? waiting,
    TResult? Function()? loginSuccess,
    TResult? Function()? granted,
    TResult? Function()? denied,
    TResult? Function()? permanentlyDenied,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Failure() when failure != null:
        return failure(_that.message);
      case Scanning() when scanning != null:
        return scanning();
      case Linking() when linking != null:
        return linking();
      case Waiting() when waiting != null:
        return waiting();
      case LoginSuccess() when loginSuccess != null:
        return loginSuccess();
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

class Initial implements LinkDesktopWalletState {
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
    return 'LinkDesktopWalletState.initial()';
  }
}

/// @nodoc

class Failure implements LinkDesktopWalletState {
  const Failure(this.message);

  final String message;

  /// Create a copy of LinkDesktopWalletState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FailureCopyWith<Failure> get copyWith =>
      _$FailureCopyWithImpl<Failure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Failure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LinkDesktopWalletState.failure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $FailureCopyWith<$Res>
    implements $LinkDesktopWalletStateCopyWith<$Res> {
  factory $FailureCopyWith(Failure value, $Res Function(Failure) _then) =
      _$FailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$FailureCopyWithImpl<$Res> implements $FailureCopyWith<$Res> {
  _$FailureCopyWithImpl(this._self, this._then);

  final Failure _self;
  final $Res Function(Failure) _then;

  /// Create a copy of LinkDesktopWalletState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(Failure(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Scanning implements LinkDesktopWalletState {
  const Scanning();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Scanning);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletState.scanning()';
  }
}

/// @nodoc

class Linking implements LinkDesktopWalletState {
  const Linking();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Linking);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletState.linking()';
  }
}

/// @nodoc

class Waiting implements LinkDesktopWalletState {
  const Waiting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Waiting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletState.waiting()';
  }
}

/// @nodoc

class LoginSuccess implements LinkDesktopWalletState {
  const LoginSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletState.loginSuccess()';
  }
}

/// @nodoc

class Granted implements LinkDesktopWalletState {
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
    return 'LinkDesktopWalletState.granted()';
  }
}

/// @nodoc

class Denied implements LinkDesktopWalletState {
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
    return 'LinkDesktopWalletState.denied()';
  }
}

/// @nodoc

class PermanentlyDenied implements LinkDesktopWalletState {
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
    return 'LinkDesktopWalletState.permanentlyDenied()';
  }
}

// dart format on
