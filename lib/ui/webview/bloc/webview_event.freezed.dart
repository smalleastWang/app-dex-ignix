// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'webview_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebviewEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WebviewEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WebviewEvent()';
  }
}

/// @nodoc
class $WebviewEventCopyWith<$Res> {
  $WebviewEventCopyWith(WebviewEvent _, $Res Function(WebviewEvent) __);
}

/// Adds pattern-matching-related methods to [WebviewEvent].
extension WebviewEventPatterns on WebviewEvent {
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
    TResult Function(LoadUrl value)? loadUrl,
    TResult Function(SetTitle value)? setTitle,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case LoadUrl() when loadUrl != null:
        return loadUrl(_that);
      case SetTitle() when setTitle != null:
        return setTitle(_that);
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
    required TResult Function(LoadUrl value) loadUrl,
    required TResult Function(SetTitle value) setTitle,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case LoadUrl():
        return loadUrl(_that);
      case SetTitle():
        return setTitle(_that);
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
    TResult? Function(LoadUrl value)? loadUrl,
    TResult? Function(SetTitle value)? setTitle,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case LoadUrl() when loadUrl != null:
        return loadUrl(_that);
      case SetTitle() when setTitle != null:
        return setTitle(_that);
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
    TResult Function(Uri uri)? initialize,
    TResult Function(Uri uri)? loadUrl,
    TResult Function(String title)? setTitle,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.uri);
      case LoadUrl() when loadUrl != null:
        return loadUrl(_that.uri);
      case SetTitle() when setTitle != null:
        return setTitle(_that.title);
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
    required TResult Function(Uri uri) initialize,
    required TResult Function(Uri uri) loadUrl,
    required TResult Function(String title) setTitle,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.uri);
      case LoadUrl():
        return loadUrl(_that.uri);
      case SetTitle():
        return setTitle(_that.title);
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
    TResult? Function(Uri uri)? initialize,
    TResult? Function(Uri uri)? loadUrl,
    TResult? Function(String title)? setTitle,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.uri);
      case LoadUrl() when loadUrl != null:
        return loadUrl(_that.uri);
      case SetTitle() when setTitle != null:
        return setTitle(_that.title);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements WebviewEvent {
  const Initialize({required this.uri});

  final Uri uri;

  /// Create a copy of WebviewEvent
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
            (identical(other.uri, uri) || other.uri == uri));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uri);

  @override
  String toString() {
    return 'WebviewEvent.initialize(uri: $uri)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $WebviewEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({Uri uri});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of WebviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uri = null,
  }) {
    return _then(Initialize(
      uri: null == uri
          ? _self.uri
          : uri // ignore: cast_nullable_to_non_nullable
              as Uri,
    ));
  }
}

/// @nodoc

class LoadUrl implements WebviewEvent {
  const LoadUrl({required this.uri});

  final Uri uri;

  /// Create a copy of WebviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadUrlCopyWith<LoadUrl> get copyWith =>
      _$LoadUrlCopyWithImpl<LoadUrl>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadUrl &&
            (identical(other.uri, uri) || other.uri == uri));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uri);

  @override
  String toString() {
    return 'WebviewEvent.loadUrl(uri: $uri)';
  }
}

/// @nodoc
abstract mixin class $LoadUrlCopyWith<$Res>
    implements $WebviewEventCopyWith<$Res> {
  factory $LoadUrlCopyWith(LoadUrl value, $Res Function(LoadUrl) _then) =
      _$LoadUrlCopyWithImpl;
  @useResult
  $Res call({Uri uri});
}

/// @nodoc
class _$LoadUrlCopyWithImpl<$Res> implements $LoadUrlCopyWith<$Res> {
  _$LoadUrlCopyWithImpl(this._self, this._then);

  final LoadUrl _self;
  final $Res Function(LoadUrl) _then;

  /// Create a copy of WebviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uri = null,
  }) {
    return _then(LoadUrl(
      uri: null == uri
          ? _self.uri
          : uri // ignore: cast_nullable_to_non_nullable
              as Uri,
    ));
  }
}

/// @nodoc

class SetTitle implements WebviewEvent {
  const SetTitle(this.title);

  final String title;

  /// Create a copy of WebviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetTitleCopyWith<SetTitle> get copyWith =>
      _$SetTitleCopyWithImpl<SetTitle>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetTitle &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title);

  @override
  String toString() {
    return 'WebviewEvent.setTitle(title: $title)';
  }
}

/// @nodoc
abstract mixin class $SetTitleCopyWith<$Res>
    implements $WebviewEventCopyWith<$Res> {
  factory $SetTitleCopyWith(SetTitle value, $Res Function(SetTitle) _then) =
      _$SetTitleCopyWithImpl;
  @useResult
  $Res call({String title});
}

/// @nodoc
class _$SetTitleCopyWithImpl<$Res> implements $SetTitleCopyWith<$Res> {
  _$SetTitleCopyWithImpl(this._self, this._then);

  final SetTitle _self;
  final $Res Function(SetTitle) _then;

  /// Create a copy of WebviewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
  }) {
    return _then(SetTitle(
      null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
