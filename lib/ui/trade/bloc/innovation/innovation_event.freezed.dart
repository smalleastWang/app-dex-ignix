// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'innovation_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InnovationEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InnovationEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent()';
  }
}

/// @nodoc
class $InnovationEventCopyWith<$Res> {
  $InnovationEventCopyWith(
      InnovationEvent _, $Res Function(InnovationEvent) __);
}

/// @nodoc

class Initialize implements InnovationEvent {
  const Initialize({this.pairId, this.context, this.isSheet});

  final String? pairId;
  final BuildContext? context;
  final bool? isSheet;

  /// Create a copy of InnovationEvent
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
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.isSheet, isSheet) || other.isSheet == isSheet));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, context, isSheet);

  @override
  String toString() {
    return 'InnovationEvent.initialize(pairId: $pairId, context: $context, isSheet: $isSheet)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $InnovationEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String? pairId, BuildContext? context, bool? isSheet});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of InnovationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? context = freezed,
    Object? isSheet = freezed,
  }) {
    return _then(Initialize(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      context: freezed == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext?,
      isSheet: freezed == isSheet
          ? _self.isSheet
          : isSheet // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class ToggleDontShowAgainAlert implements InnovationEvent {
  const ToggleDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ToggleDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.toggleDontShowAgainAlert()';
  }
}

/// @nodoc

class ColseDontShowAgainAlert implements InnovationEvent {
  const ColseDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ColseDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.closeDontShowAgainAlert()';
  }
}

/// @nodoc

class ConfirmDontShowAgainAlert implements InnovationEvent {
  const ConfirmDontShowAgainAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfirmDontShowAgainAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InnovationEvent.confirmDontShowAgainAlert()';
  }
}

// dart format on
