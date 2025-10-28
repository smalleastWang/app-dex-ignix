// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
