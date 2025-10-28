// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderDetailEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OpenOrderDetailEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent()';
  }
}

/// @nodoc
class $OpenOrderDetailEventCopyWith<$Res> {
  $OpenOrderDetailEventCopyWith(
      OpenOrderDetailEvent _, $Res Function(OpenOrderDetailEvent) __);
}

/// @nodoc

class Initialize implements OpenOrderDetailEvent {
  const Initialize(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderDetailEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.initialize(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(Initialize(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTicker implements OpenOrderDetailEvent {
  const UpdateTicker(this.singleTicker);

  final SingleTicker singleTicker;

  /// Create a copy of OpenOrderDetailEvent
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
    return 'OpenOrderDetailEvent.updateTicker(singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderDetailEvent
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

  /// Create a copy of OpenOrderDetailEvent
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

class UpdatePrice implements OpenOrderDetailEvent {
  const UpdatePrice(this.price);

  final String price;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePriceCopyWith<UpdatePrice> get copyWith =>
      _$UpdatePriceCopyWithImpl<UpdatePrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePrice &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(runtimeType, price);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.updatePrice(price: $price)';
  }
}

/// @nodoc
abstract mixin class $UpdatePriceCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $UpdatePriceCopyWith(
          UpdatePrice value, $Res Function(UpdatePrice) _then) =
      _$UpdatePriceCopyWithImpl;
  @useResult
  $Res call({String price});
}

/// @nodoc
class _$UpdatePriceCopyWithImpl<$Res> implements $UpdatePriceCopyWith<$Res> {
  _$UpdatePriceCopyWithImpl(this._self, this._then);

  final UpdatePrice _self;
  final $Res Function(UpdatePrice) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? price = null,
  }) {
    return _then(UpdatePrice(
      null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTpSlType implements OpenOrderDetailEvent {
  const UpdateTpSlType(this.tpSlType);

  final TpSlType tpSlType;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTpSlTypeCopyWith<UpdateTpSlType> get copyWith =>
      _$UpdateTpSlTypeCopyWithImpl<UpdateTpSlType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTpSlType &&
            (identical(other.tpSlType, tpSlType) ||
                other.tpSlType == tpSlType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tpSlType);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.updateTpSlType(tpSlType: $tpSlType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $UpdateTpSlTypeCopyWith(
          UpdateTpSlType value, $Res Function(UpdateTpSlType) _then) =
      _$UpdateTpSlTypeCopyWithImpl;
  @useResult
  $Res call({TpSlType tpSlType});
}

/// @nodoc
class _$UpdateTpSlTypeCopyWithImpl<$Res>
    implements $UpdateTpSlTypeCopyWith<$Res> {
  _$UpdateTpSlTypeCopyWithImpl(this._self, this._then);

  final UpdateTpSlType _self;
  final $Res Function(UpdateTpSlType) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpSlType = null,
  }) {
    return _then(UpdateTpSlType(
      null == tpSlType
          ? _self.tpSlType
          : tpSlType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
    ));
  }
}

/// @nodoc

class UpdateTakeProfit implements OpenOrderDetailEvent {
  const UpdateTakeProfit(this.takeProfit);

  final String takeProfit;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTakeProfitCopyWith<UpdateTakeProfit> get copyWith =>
      _$UpdateTakeProfitCopyWithImpl<UpdateTakeProfit>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTakeProfit &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, takeProfit);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.updateTakeProfit(takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $UpdateTakeProfitCopyWith(
          UpdateTakeProfit value, $Res Function(UpdateTakeProfit) _then) =
      _$UpdateTakeProfitCopyWithImpl;
  @useResult
  $Res call({String takeProfit});
}

/// @nodoc
class _$UpdateTakeProfitCopyWithImpl<$Res>
    implements $UpdateTakeProfitCopyWith<$Res> {
  _$UpdateTakeProfitCopyWithImpl(this._self, this._then);

  final UpdateTakeProfit _self;
  final $Res Function(UpdateTakeProfit) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? takeProfit = null,
  }) {
    return _then(UpdateTakeProfit(
      null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateStopLoss implements OpenOrderDetailEvent {
  const UpdateStopLoss(this.stopLoss);

  final String stopLoss;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateStopLossCopyWith<UpdateStopLoss> get copyWith =>
      _$UpdateStopLossCopyWithImpl<UpdateStopLoss>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateStopLoss &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stopLoss);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.updateStopLoss(stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $UpdateStopLossCopyWith(
          UpdateStopLoss value, $Res Function(UpdateStopLoss) _then) =
      _$UpdateStopLossCopyWithImpl;
  @useResult
  $Res call({String stopLoss});
}

/// @nodoc
class _$UpdateStopLossCopyWithImpl<$Res>
    implements $UpdateStopLossCopyWith<$Res> {
  _$UpdateStopLossCopyWithImpl(this._self, this._then);

  final UpdateStopLoss _self;
  final $Res Function(UpdateStopLoss) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stopLoss = null,
  }) {
    return _then(UpdateStopLoss(
      null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Clear implements OpenOrderDetailEvent {
  const Clear();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Clear);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent.clear()';
  }
}

/// @nodoc

class SubmitTpSl implements OpenOrderDetailEvent {
  const SubmitTpSl();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SubmitTpSl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent.submitTpSl()';
  }
}

/// @nodoc

class CloseOpenOrder implements OpenOrderDetailEvent {
  const CloseOpenOrder();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CloseOpenOrder);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent.closeOpenOrder()';
  }
}

// dart format on
