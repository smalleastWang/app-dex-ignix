// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'close_order_confirm_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CloseOrderConfirmEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CloseOrderConfirmEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CloseOrderConfirmEvent()';
  }
}

/// @nodoc
class $CloseOrderConfirmEventCopyWith<$Res> {
  $CloseOrderConfirmEventCopyWith(
      CloseOrderConfirmEvent _, $Res Function(CloseOrderConfirmEvent) __);
}

/// @nodoc

class Initialize implements CloseOrderConfirmEvent {
  const Initialize(this.positionId, this.targetPositionSize, this.limitPrice);

  final String positionId;
  final String targetPositionSize;
  final String? limitPrice;

  /// Create a copy of CloseOrderConfirmEvent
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
            (identical(other.targetPositionSize, targetPositionSize) ||
                other.targetPositionSize == targetPositionSize) &&
            (identical(other.limitPrice, limitPrice) ||
                other.limitPrice == limitPrice));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, positionId, targetPositionSize, limitPrice);

  @override
  String toString() {
    return 'CloseOrderConfirmEvent.initialize(positionId: $positionId, targetPositionSize: $targetPositionSize, limitPrice: $limitPrice)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $CloseOrderConfirmEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String positionId, String targetPositionSize, String? limitPrice});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of CloseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? targetPositionSize = null,
    Object? limitPrice = freezed,
  }) {
    return _then(Initialize(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == targetPositionSize
          ? _self.targetPositionSize
          : targetPositionSize // ignore: cast_nullable_to_non_nullable
              as String,
      freezed == limitPrice
          ? _self.limitPrice
          : limitPrice // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UpdateTicker implements CloseOrderConfirmEvent {
  const UpdateTicker(this.singleTicker);

  final SingleTicker singleTicker;

  /// Create a copy of CloseOrderConfirmEvent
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
    return 'CloseOrderConfirmEvent.updateTicker(singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $CloseOrderConfirmEventCopyWith<$Res> {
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

  /// Create a copy of CloseOrderConfirmEvent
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

  /// Create a copy of CloseOrderConfirmEvent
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

class SubmitCloseOrder implements CloseOrderConfirmEvent {
  const SubmitCloseOrder(this.orderWay, this.orderType);

  final OrderWay? orderWay;
  final OrderType? orderType;

  /// Create a copy of CloseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitCloseOrderCopyWith<SubmitCloseOrder> get copyWith =>
      _$SubmitCloseOrderCopyWithImpl<SubmitCloseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitCloseOrder &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderWay, orderType);

  @override
  String toString() {
    return 'CloseOrderConfirmEvent.submitCloseOrder(orderWay: $orderWay, orderType: $orderType)';
  }
}

/// @nodoc
abstract mixin class $SubmitCloseOrderCopyWith<$Res>
    implements $CloseOrderConfirmEventCopyWith<$Res> {
  factory $SubmitCloseOrderCopyWith(
          SubmitCloseOrder value, $Res Function(SubmitCloseOrder) _then) =
      _$SubmitCloseOrderCopyWithImpl;
  @useResult
  $Res call({OrderWay? orderWay, OrderType? orderType});
}

/// @nodoc
class _$SubmitCloseOrderCopyWithImpl<$Res>
    implements $SubmitCloseOrderCopyWith<$Res> {
  _$SubmitCloseOrderCopyWithImpl(this._self, this._then);

  final SubmitCloseOrder _self;
  final $Res Function(SubmitCloseOrder) _then;

  /// Create a copy of CloseOrderConfirmEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderWay = freezed,
    Object? orderType = freezed,
  }) {
    return _then(SubmitCloseOrder(
      freezed == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as OrderWay?,
      freezed == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType?,
    ));
  }
}

/// @nodoc

class PositionClosed implements CloseOrderConfirmEvent {
  const PositionClosed(this.positionId);

  final String positionId;

  /// Create a copy of CloseOrderConfirmEvent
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
    return 'CloseOrderConfirmEvent.positionClosed(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $PositionClosedCopyWith<$Res>
    implements $CloseOrderConfirmEventCopyWith<$Res> {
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

  /// Create a copy of CloseOrderConfirmEvent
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

class SaveDontShowCloseOrderConfirm implements CloseOrderConfirmEvent {
  const SaveDontShowCloseOrderConfirm();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveDontShowCloseOrderConfirm);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CloseOrderConfirmEvent.saveDontShowCloseOrderConfirm()';
  }
}

// dart format on
