// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reverse_order_confirm_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReverseOrderConfirmState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReverseOrderConfirmState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReverseOrderConfirmState()';
  }
}

/// @nodoc
class $ReverseOrderConfirmStateCopyWith<$Res> {
  $ReverseOrderConfirmStateCopyWith(
      ReverseOrderConfirmState _, $Res Function(ReverseOrderConfirmState) __);
}

/// @nodoc

class Initial implements ReverseOrderConfirmState {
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
    return 'ReverseOrderConfirmState.initial()';
  }
}

/// @nodoc

class Loaded implements ReverseOrderConfirmState {
  const Loaded(
      {required this.position,
      required this.indexPrice,
      required this.pnl,
      required this.roi,
      required this.positionSize,
      required this.isHolding,
      this.isExecuting = false,
      this.isClosed = false,
      this.message});

  final PositionItem position;
  final String indexPrice;
  final String pnl;
  final String roi;
  final String positionSize;
  final bool isHolding;
  @JsonKey()
  final bool isExecuting;
  @JsonKey()
  final bool isClosed;
  final Message? message;

  /// Create a copy of ReverseOrderConfirmState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadedCopyWith<Loaded> get copyWith =>
      _$LoadedCopyWithImpl<Loaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Loaded &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.indexPrice, indexPrice) ||
                other.indexPrice == indexPrice) &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.positionSize, positionSize) ||
                other.positionSize == positionSize) &&
            (identical(other.isHolding, isHolding) ||
                other.isHolding == isHolding) &&
            (identical(other.isExecuting, isExecuting) ||
                other.isExecuting == isExecuting) &&
            (identical(other.isClosed, isClosed) ||
                other.isClosed == isClosed) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position, indexPrice, pnl, roi,
      positionSize, isHolding, isExecuting, isClosed, message);

  @override
  String toString() {
    return 'ReverseOrderConfirmState.loaded(position: $position, indexPrice: $indexPrice, pnl: $pnl, roi: $roi, positionSize: $positionSize, isHolding: $isHolding, isExecuting: $isExecuting, isClosed: $isClosed, message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res>
    implements $ReverseOrderConfirmStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) =
      _$LoadedCopyWithImpl;
  @useResult
  $Res call(
      {PositionItem position,
      String indexPrice,
      String pnl,
      String roi,
      String positionSize,
      bool isHolding,
      bool isExecuting,
      bool isClosed,
      Message? message});

  $PositionItemCopyWith<$Res> get position;
  $MessageCopyWith<$Res>? get message;
}

/// @nodoc
class _$LoadedCopyWithImpl<$Res> implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

  /// Create a copy of ReverseOrderConfirmState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? position = null,
    Object? indexPrice = null,
    Object? pnl = null,
    Object? roi = null,
    Object? positionSize = null,
    Object? isHolding = null,
    Object? isExecuting = null,
    Object? isClosed = null,
    Object? message = freezed,
  }) {
    return _then(Loaded(
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      indexPrice: null == indexPrice
          ? _self.indexPrice
          : indexPrice // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      positionSize: null == positionSize
          ? _self.positionSize
          : positionSize // ignore: cast_nullable_to_non_nullable
              as String,
      isHolding: null == isHolding
          ? _self.isHolding
          : isHolding // ignore: cast_nullable_to_non_nullable
              as bool,
      isExecuting: null == isExecuting
          ? _self.isExecuting
          : isExecuting // ignore: cast_nullable_to_non_nullable
              as bool,
      isClosed: null == isClosed
          ? _self.isClosed
          : isClosed // ignore: cast_nullable_to_non_nullable
              as bool,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message?,
    ));
  }

  /// Create a copy of ReverseOrderConfirmState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }

  /// Create a copy of ReverseOrderConfirmState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get message {
    if (_self.message == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_self.message!, (value) {
      return _then(_self.copyWith(message: value));
    });
  }
}

// dart format on
