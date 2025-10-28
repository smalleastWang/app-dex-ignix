// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'webview_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebviewState {
  String get title;
  WebViewController? get controller;

  /// Create a copy of WebviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WebviewStateCopyWith<WebviewState> get copyWith =>
      _$WebviewStateCopyWithImpl<WebviewState>(
          this as WebviewState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebviewState &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.controller, controller) ||
                other.controller == controller));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, controller);

  @override
  String toString() {
    return 'WebviewState(title: $title, controller: $controller)';
  }
}

/// @nodoc
abstract mixin class $WebviewStateCopyWith<$Res> {
  factory $WebviewStateCopyWith(
          WebviewState value, $Res Function(WebviewState) _then) =
      _$WebviewStateCopyWithImpl;
  @useResult
  $Res call({String title, WebViewController? controller});
}

/// @nodoc
class _$WebviewStateCopyWithImpl<$Res> implements $WebviewStateCopyWith<$Res> {
  _$WebviewStateCopyWithImpl(this._self, this._then);

  final WebviewState _self;
  final $Res Function(WebviewState) _then;

  /// Create a copy of WebviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? controller = freezed,
  }) {
    return _then(_self.copyWith(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      controller: freezed == controller
          ? _self.controller
          : controller // ignore: cast_nullable_to_non_nullable
              as WebViewController?,
    ));
  }
}

/// @nodoc

class _WebviewState implements WebviewState {
  const _WebviewState({this.title = "", this.controller});

  @override
  @JsonKey()
  final String title;
  @override
  final WebViewController? controller;

  /// Create a copy of WebviewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WebviewStateCopyWith<_WebviewState> get copyWith =>
      __$WebviewStateCopyWithImpl<_WebviewState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WebviewState &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.controller, controller) ||
                other.controller == controller));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, controller);

  @override
  String toString() {
    return 'WebviewState(title: $title, controller: $controller)';
  }
}

/// @nodoc
abstract mixin class _$WebviewStateCopyWith<$Res>
    implements $WebviewStateCopyWith<$Res> {
  factory _$WebviewStateCopyWith(
          _WebviewState value, $Res Function(_WebviewState) _then) =
      __$WebviewStateCopyWithImpl;
  @override
  @useResult
  $Res call({String title, WebViewController? controller});
}

/// @nodoc
class __$WebviewStateCopyWithImpl<$Res>
    implements _$WebviewStateCopyWith<$Res> {
  __$WebviewStateCopyWithImpl(this._self, this._then);

  final _WebviewState _self;
  final $Res Function(_WebviewState) _then;

  /// Create a copy of WebviewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
    Object? controller = freezed,
  }) {
    return _then(_WebviewState(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      controller: freezed == controller
          ? _self.controller
          : controller // ignore: cast_nullable_to_non_nullable
              as WebViewController?,
    ));
  }
}

// dart format on
