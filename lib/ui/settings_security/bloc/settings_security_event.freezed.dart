// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_security_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsSecurityEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SettingsSecurityEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsSecurityEvent()';
  }
}

/// @nodoc
class $SettingsSecurityEventCopyWith<$Res> {
  $SettingsSecurityEventCopyWith(
      SettingsSecurityEvent _, $Res Function(SettingsSecurityEvent) __);
}

/// @nodoc

class SecurityInitial implements SettingsSecurityEvent {
  const SecurityInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SecurityInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SettingsSecurityEvent.initial()';
  }
}

/// @nodoc

class DeleteDevice implements SettingsSecurityEvent {
  const DeleteDevice({required this.deviceId});

  final String deviceId;

  /// Create a copy of SettingsSecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteDeviceCopyWith<DeleteDevice> get copyWith =>
      _$DeleteDeviceCopyWithImpl<DeleteDevice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteDevice &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceId);

  @override
  String toString() {
    return 'SettingsSecurityEvent.deleteDevice(deviceId: $deviceId)';
  }
}

/// @nodoc
abstract mixin class $DeleteDeviceCopyWith<$Res>
    implements $SettingsSecurityEventCopyWith<$Res> {
  factory $DeleteDeviceCopyWith(
          DeleteDevice value, $Res Function(DeleteDevice) _then) =
      _$DeleteDeviceCopyWithImpl;
  @useResult
  $Res call({String deviceId});
}

/// @nodoc
class _$DeleteDeviceCopyWithImpl<$Res> implements $DeleteDeviceCopyWith<$Res> {
  _$DeleteDeviceCopyWithImpl(this._self, this._then);

  final DeleteDevice _self;
  final $Res Function(DeleteDevice) _then;

  /// Create a copy of SettingsSecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? deviceId = null,
  }) {
    return _then(DeleteDevice(
      deviceId: null == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
