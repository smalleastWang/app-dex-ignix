// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
