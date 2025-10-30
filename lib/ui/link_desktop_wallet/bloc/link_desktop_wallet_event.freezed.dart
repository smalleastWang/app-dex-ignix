// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_desktop_wallet_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkDesktopWalletEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkDesktopWalletEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletEvent()';
  }
}

/// @nodoc
class $LinkDesktopWalletEventCopyWith<$Res> {
  $LinkDesktopWalletEventCopyWith(
      LinkDesktopWalletEvent _, $Res Function(LinkDesktopWalletEvent) __);
}

/// Adds pattern-matching-related methods to [LinkDesktopWalletEvent].
extension LinkDesktopWalletEventPatterns on LinkDesktopWalletEvent {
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
    TResult Function(Scan value)? scan,
    TResult Function(LinkSuccess value)? linkSuccess,
    TResult Function(LinkFailure value)? linkFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case Scan() when scan != null:
        return scan(_that);
      case LinkSuccess() when linkSuccess != null:
        return linkSuccess(_that);
      case LinkFailure() when linkFailure != null:
        return linkFailure(_that);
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
    required TResult Function(Scan value) scan,
    required TResult Function(LinkSuccess value) linkSuccess,
    required TResult Function(LinkFailure value) linkFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case Scan():
        return scan(_that);
      case LinkSuccess():
        return linkSuccess(_that);
      case LinkFailure():
        return linkFailure(_that);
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
    TResult? Function(Scan value)? scan,
    TResult? Function(LinkSuccess value)? linkSuccess,
    TResult? Function(LinkFailure value)? linkFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case Scan() when scan != null:
        return scan(_that);
      case LinkSuccess() when linkSuccess != null:
        return linkSuccess(_that);
      case LinkFailure() when linkFailure != null:
        return linkFailure(_that);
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
    TResult Function(String code)? scan,
    TResult Function()? linkSuccess,
    TResult Function(String message)? linkFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case Scan() when scan != null:
        return scan(_that.code);
      case LinkSuccess() when linkSuccess != null:
        return linkSuccess();
      case LinkFailure() when linkFailure != null:
        return linkFailure(_that.message);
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
    required TResult Function(String code) scan,
    required TResult Function() linkSuccess,
    required TResult Function(String message) linkFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize();
      case Scan():
        return scan(_that.code);
      case LinkSuccess():
        return linkSuccess();
      case LinkFailure():
        return linkFailure(_that.message);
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
    TResult? Function(String code)? scan,
    TResult? Function()? linkSuccess,
    TResult? Function(String message)? linkFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize();
      case Scan() when scan != null:
        return scan(_that.code);
      case LinkSuccess() when linkSuccess != null:
        return linkSuccess();
      case LinkFailure() when linkFailure != null:
        return linkFailure(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements LinkDesktopWalletEvent {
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
    return 'LinkDesktopWalletEvent.initialize()';
  }
}

/// @nodoc

class Scan implements LinkDesktopWalletEvent {
  const Scan({required this.code});

  final String code;

  /// Create a copy of LinkDesktopWalletEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScanCopyWith<Scan> get copyWith =>
      _$ScanCopyWithImpl<Scan>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Scan &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'LinkDesktopWalletEvent.scan(code: $code)';
  }
}

/// @nodoc
abstract mixin class $ScanCopyWith<$Res>
    implements $LinkDesktopWalletEventCopyWith<$Res> {
  factory $ScanCopyWith(Scan value, $Res Function(Scan) _then) =
      _$ScanCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$ScanCopyWithImpl<$Res> implements $ScanCopyWith<$Res> {
  _$ScanCopyWithImpl(this._self, this._then);

  final Scan _self;
  final $Res Function(Scan) _then;

  /// Create a copy of LinkDesktopWalletEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(Scan(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LinkSuccess implements LinkDesktopWalletEvent {
  const LinkSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkDesktopWalletEvent.linkSuccess()';
  }
}

/// @nodoc

class LinkFailure implements LinkDesktopWalletEvent {
  const LinkFailure({required this.message});

  final String message;

  /// Create a copy of LinkDesktopWalletEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkFailureCopyWith<LinkFailure> get copyWith =>
      _$LinkFailureCopyWithImpl<LinkFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'LinkDesktopWalletEvent.linkFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LinkFailureCopyWith<$Res>
    implements $LinkDesktopWalletEventCopyWith<$Res> {
  factory $LinkFailureCopyWith(
          LinkFailure value, $Res Function(LinkFailure) _then) =
      _$LinkFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$LinkFailureCopyWithImpl<$Res> implements $LinkFailureCopyWith<$Res> {
  _$LinkFailureCopyWithImpl(this._self, this._then);

  final LinkFailure _self;
  final $Res Function(LinkFailure) _then;

  /// Create a copy of LinkDesktopWalletEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(LinkFailure(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
