// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reverse_order_confirm_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReverseOrderConfirmEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReverseOrderConfirmEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent()';
  }
}

/// @nodoc
class $ReverseOrderConfirmEventCopyWith<$Res> {
  $ReverseOrderConfirmEventCopyWith(
      ReverseOrderConfirmEvent _, $Res Function(ReverseOrderConfirmEvent) __);
}

/// @nodoc

class Initialize implements ReverseOrderConfirmEvent {
  const Initialize(this.positionId, this.positionSize);

  final String positionId;
  final String positionSize;

  /// Create a copy of ReverseOrderConfirmEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.positionSize, positionSize) ||
                other.positionSize == positionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, positionSize);

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent.initialize(positionId: $positionId, positionSize: $positionSize)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $ReverseOrderConfirmEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String positionId, String positionSize});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? positionSize = null,
  }) {
    return _then(Initialize(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == positionSize
          ? _self.positionSize
          : positionSize // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTicker implements ReverseOrderConfirmEvent {
  const UpdateTicker(this.singleTicker);

  final SingleTicker singleTicker;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTickerCopyWith<UpdateTicker> get copyWith =>
      _$UpdateTickerCopyWithImpl<UpdateTicker>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTicker &&
            (identical(other.singleTicker, singleTicker) ||
                other.singleTicker == singleTicker));
  }

  @override
  int get hashCode => Object.hash(runtimeType, singleTicker);

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent.updateTicker(singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $ReverseOrderConfirmEventCopyWith<$Res> {
  factory $UpdateTickerCopyWith(
          UpdateTicker value, $Res Function(UpdateTicker) _then) =
      _$UpdateTickerCopyWithImpl;
  @useResult
  $Res call({SingleTicker singleTicker});

  $SingleTickerCopyWith<$Res> get singleTicker;
}

/// @nodoc
class _$UpdateTickerCopyWithImpl<$Res> implements $UpdateTickerCopyWith<$Res> {
  _$UpdateTickerCopyWithImpl(this._self, this._then);

  final UpdateTicker _self;
  final $Res Function(UpdateTicker) _then;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? singleTicker = null,
  }) {
    return _then(UpdateTicker(
      null == singleTicker
          ? _self.singleTicker
          : singleTicker // ignore: cast_nullable_to_non_nullable
              as SingleTicker,
    ));
  }

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SingleTickerCopyWith<$Res> get singleTicker {
    return $SingleTickerCopyWith<$Res>(_self.singleTicker, (value) {
      return _then(_self.copyWith(singleTicker: value));
    });
  }
}

/// @nodoc

class SubmitReverseOrder implements ReverseOrderConfirmEvent {
  const SubmitReverseOrder(this.positionId);

  final String positionId;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitReverseOrderCopyWith<SubmitReverseOrder> get copyWith =>
      _$SubmitReverseOrderCopyWithImpl<SubmitReverseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitReverseOrder &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent.submitReverseOrder(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $SubmitReverseOrderCopyWith<$Res>
    implements $ReverseOrderConfirmEventCopyWith<$Res> {
  factory $SubmitReverseOrderCopyWith(
          SubmitReverseOrder value, $Res Function(SubmitReverseOrder) _then) =
      _$SubmitReverseOrderCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$SubmitReverseOrderCopyWithImpl<$Res>
    implements $SubmitReverseOrderCopyWith<$Res> {
  _$SubmitReverseOrderCopyWithImpl(this._self, this._then);

  final SubmitReverseOrder _self;
  final $Res Function(SubmitReverseOrder) _then;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(SubmitReverseOrder(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class PositionClosed implements ReverseOrderConfirmEvent {
  const PositionClosed(this.positionId);

  final String positionId;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionClosedCopyWith<PositionClosed> get copyWith =>
      _$PositionClosedCopyWithImpl<PositionClosed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionClosed &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent.positionClosed(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $PositionClosedCopyWith<$Res>
    implements $ReverseOrderConfirmEventCopyWith<$Res> {
  factory $PositionClosedCopyWith(
          PositionClosed value, $Res Function(PositionClosed) _then) =
      _$PositionClosedCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$PositionClosedCopyWithImpl<$Res>
    implements $PositionClosedCopyWith<$Res> {
  _$PositionClosedCopyWithImpl(this._self, this._then);

  final PositionClosed _self;
  final $Res Function(PositionClosed) _then;

  /// Create a copy of ReverseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(PositionClosed(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SaveDontShowReverseOrderConfirm implements ReverseOrderConfirmEvent {
  const SaveDontShowReverseOrderConfirm();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveDontShowReverseOrderConfirm);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReverseOrderConfirmEvent.saveDontShowReverseOrderConfirm()';
  }
}

// dart format on
