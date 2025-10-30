// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_about_us_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsAboutUsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SettingsAboutUsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsAboutUsEvent()';
  }
}

/// @nodoc
class $SettingsAboutUsEventCopyWith<$Res> {
  $SettingsAboutUsEventCopyWith(
      SettingsAboutUsEvent _, $Res Function(SettingsAboutUsEvent) __);
}

/// Adds pattern-matching-related methods to [SettingsAboutUsEvent].
extension SettingsAboutUsEventPatterns on SettingsAboutUsEvent {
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
    TResult Function(InitializeVersion value)? initialize,
    TResult Function(GetVersionInfo value)? getVersionInfo,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion() when initialize != null:
        return initialize(_that);
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo(_that);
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
    required TResult Function(InitializeVersion value) initialize,
    required TResult Function(GetVersionInfo value) getVersionInfo,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion():
        return initialize(_that);
      case GetVersionInfo():
        return getVersionInfo(_that);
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
    TResult? Function(InitializeVersion value)? initialize,
    TResult? Function(GetVersionInfo value)? getVersionInfo,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion() when initialize != null:
        return initialize(_that);
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo(_that);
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
    TResult Function()? getVersionInfo,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion() when initialize != null:
        return initialize();
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo();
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
    required TResult Function() getVersionInfo,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion():
        return initialize();
      case GetVersionInfo():
        return getVersionInfo();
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
    TResult? Function()? getVersionInfo,
  }) {
    final _that = this;
    switch (_that) {
      case InitializeVersion() when initialize != null:
        return initialize();
      case GetVersionInfo() when getVersionInfo != null:
        return getVersionInfo();
      case _:
        return null;
    }
  }
}

/// @nodoc

class InitializeVersion implements SettingsAboutUsEvent {
  const InitializeVersion();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InitializeVersion);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsAboutUsEvent.initialize()';
  }
}

/// @nodoc

class GetVersionInfo implements SettingsAboutUsEvent {
  const GetVersionInfo();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetVersionInfo);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsAboutUsEvent.getVersionInfo()';
  }
}

// dart format on
