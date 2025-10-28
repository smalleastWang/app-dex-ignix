// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
