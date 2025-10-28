// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'color_preference_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ColorPreferenceEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ColorPreferenceEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ColorPreferenceEvent()';
  }
}

/// @nodoc
class $ColorPreferenceEventCopyWith<$Res> {
  $ColorPreferenceEventCopyWith(
      ColorPreferenceEvent _, $Res Function(ColorPreferenceEvent) __);
}

/// @nodoc

class KLineColorInitial implements ColorPreferenceEvent {
  const KLineColorInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is KLineColorInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ColorPreferenceEvent.initial()';
  }
}

/// @nodoc

class KLineColor implements ColorPreferenceEvent {
  const KLineColor({required this.model});

  final KLineColorModel model;

  /// Create a copy of ColorPreferenceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KLineColorCopyWith<KLineColor> get copyWith =>
      _$KLineColorCopyWithImpl<KLineColor>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KLineColor &&
            (identical(other.model, model) || other.model == model));
  }

  @override
  int get hashCode => Object.hash(runtimeType, model);

  @override
  String toString() {
    return 'ColorPreferenceEvent.setKLineColor(model: $model)';
  }
}

/// @nodoc
abstract mixin class $KLineColorCopyWith<$Res>
    implements $ColorPreferenceEventCopyWith<$Res> {
  factory $KLineColorCopyWith(
          KLineColor value, $Res Function(KLineColor) _then) =
      _$KLineColorCopyWithImpl;
  @useResult
  $Res call({KLineColorModel model});
}

/// @nodoc
class _$KLineColorCopyWithImpl<$Res> implements $KLineColorCopyWith<$Res> {
  _$KLineColorCopyWithImpl(this._self, this._then);

  final KLineColor _self;
  final $Res Function(KLineColor) _then;

  /// Create a copy of ColorPreferenceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? model = null,
  }) {
    return _then(KLineColor(
      model: null == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as KLineColorModel,
    ));
  }
}

// dart format on
