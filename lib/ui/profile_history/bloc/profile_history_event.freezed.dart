// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileHistoryEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileHistoryEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileHistoryEvent()';
  }
}

/// @nodoc
class $ProfileHistoryEventCopyWith<$Res> {
  $ProfileHistoryEventCopyWith(
      ProfileHistoryEvent _, $Res Function(ProfileHistoryEvent) __);
}

/// @nodoc

class GetAssetRecordByActions implements ProfileHistoryEvent {
  const GetAssetRecordByActions({required this.type});

  final AssetsRecordType type;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAssetRecordByActionsCopyWith<GetAssetRecordByActions> get copyWith =>
      _$GetAssetRecordByActionsCopyWithImpl<GetAssetRecordByActions>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAssetRecordByActions &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'ProfileHistoryEvent.getAssetsRecordByActions(type: $type)';
  }
}

/// @nodoc
abstract mixin class $GetAssetRecordByActionsCopyWith<$Res>
    implements $ProfileHistoryEventCopyWith<$Res> {
  factory $GetAssetRecordByActionsCopyWith(GetAssetRecordByActions value,
          $Res Function(GetAssetRecordByActions) _then) =
      _$GetAssetRecordByActionsCopyWithImpl;
  @useResult
  $Res call({AssetsRecordType type});
}

/// @nodoc
class _$GetAssetRecordByActionsCopyWithImpl<$Res>
    implements $GetAssetRecordByActionsCopyWith<$Res> {
  _$GetAssetRecordByActionsCopyWithImpl(this._self, this._then);

  final GetAssetRecordByActions _self;
  final $Res Function(GetAssetRecordByActions) _then;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
  }) {
    return _then(GetAssetRecordByActions(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as AssetsRecordType,
    ));
  }
}

/// @nodoc

class GetAssetRecord implements ProfileHistoryEvent {
  const GetAssetRecord({required this.action});

  final AssetsRecordType action;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAssetRecordCopyWith<GetAssetRecord> get copyWith =>
      _$GetAssetRecordCopyWithImpl<GetAssetRecord>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAssetRecord &&
            (identical(other.action, action) || other.action == action));
  }

  @override
  int get hashCode => Object.hash(runtimeType, action);

  @override
  String toString() {
    return 'ProfileHistoryEvent.getAssetsRecord(action: $action)';
  }
}

/// @nodoc
abstract mixin class $GetAssetRecordCopyWith<$Res>
    implements $ProfileHistoryEventCopyWith<$Res> {
  factory $GetAssetRecordCopyWith(
          GetAssetRecord value, $Res Function(GetAssetRecord) _then) =
      _$GetAssetRecordCopyWithImpl;
  @useResult
  $Res call({AssetsRecordType action});
}

/// @nodoc
class _$GetAssetRecordCopyWithImpl<$Res>
    implements $GetAssetRecordCopyWith<$Res> {
  _$GetAssetRecordCopyWithImpl(this._self, this._then);

  final GetAssetRecord _self;
  final $Res Function(GetAssetRecord) _then;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? action = null,
  }) {
    return _then(GetAssetRecord(
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as AssetsRecordType,
    ));
  }
}

// dart format on
