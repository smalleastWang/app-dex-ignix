// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_position_tp_sl_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdatePositionTpSlRequest {
  @JsonKey(name: 'position_id')
  String? get positionId;
  @JsonKey(name: 'tp_price')
  String? get tpPrice;
  @JsonKey(name: 'sl_price')
  String? get slPrice;
  @JsonKey(name: 'size')
  String? get size;
  @JsonKey(name: 'price')
  String? get price;
  @JsonKey(name: 'vol')
  String? get vol;

  /// Create a copy of SubmitUpdatePositionTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdatePositionTpSlRequestCopyWith<SubmitUpdatePositionTpSlRequest>
      get copyWith => _$SubmitUpdatePositionTpSlRequestCopyWithImpl<
              SubmitUpdatePositionTpSlRequest>(
          this as SubmitUpdatePositionTpSlRequest, _$identity);

  /// Serializes this SubmitUpdatePositionTpSlRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdatePositionTpSlRequest &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.vol, vol) || other.vol == vol));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, positionId, tpPrice, slPrice, size, price, vol);

  @override
  String toString() {
    return 'SubmitUpdatePositionTpSlRequest(positionId: $positionId, tpPrice: $tpPrice, slPrice: $slPrice, size: $size, price: $price, vol: $vol)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdatePositionTpSlRequestCopyWith<$Res> {
  factory $SubmitUpdatePositionTpSlRequestCopyWith(
          SubmitUpdatePositionTpSlRequest value,
          $Res Function(SubmitUpdatePositionTpSlRequest) _then) =
      _$SubmitUpdatePositionTpSlRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'position_id') String? positionId,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'vol') String? vol});
}

/// @nodoc
class _$SubmitUpdatePositionTpSlRequestCopyWithImpl<$Res>
    implements $SubmitUpdatePositionTpSlRequestCopyWith<$Res> {
  _$SubmitUpdatePositionTpSlRequestCopyWithImpl(this._self, this._then);

  final SubmitUpdatePositionTpSlRequest _self;
  final $Res Function(SubmitUpdatePositionTpSlRequest) _then;

  /// Create a copy of SubmitUpdatePositionTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? positionId = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? size = freezed,
    Object? price = freezed,
    Object? vol = freezed,
  }) {
    return _then(_self.copyWith(
      positionId: freezed == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitUpdatePositionTpSlRequest
    implements SubmitUpdatePositionTpSlRequest {
  const _SubmitUpdatePositionTpSlRequest(
      {@JsonKey(name: 'position_id') this.positionId,
      @JsonKey(name: 'tp_price') this.tpPrice,
      @JsonKey(name: 'sl_price') this.slPrice,
      @JsonKey(name: 'size') this.size,
      @JsonKey(name: 'price') this.price = "0",
      @JsonKey(name: 'vol') this.vol = "0"});
  factory _SubmitUpdatePositionTpSlRequest.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitUpdatePositionTpSlRequestFromJson(json);

  @override
  @JsonKey(name: 'position_id')
  final String? positionId;
  @override
  @JsonKey(name: 'tp_price')
  final String? tpPrice;
  @override
  @JsonKey(name: 'sl_price')
  final String? slPrice;
  @override
  @JsonKey(name: 'size')
  final String? size;
  @override
  @JsonKey(name: 'price')
  final String? price;
  @override
  @JsonKey(name: 'vol')
  final String? vol;

  /// Create a copy of SubmitUpdatePositionTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdatePositionTpSlRequestCopyWith<_SubmitUpdatePositionTpSlRequest>
      get copyWith => __$SubmitUpdatePositionTpSlRequestCopyWithImpl<
          _SubmitUpdatePositionTpSlRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdatePositionTpSlRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdatePositionTpSlRequest &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.vol, vol) || other.vol == vol));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, positionId, tpPrice, slPrice, size, price, vol);

  @override
  String toString() {
    return 'SubmitUpdatePositionTpSlRequest(positionId: $positionId, tpPrice: $tpPrice, slPrice: $slPrice, size: $size, price: $price, vol: $vol)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdatePositionTpSlRequestCopyWith<$Res>
    implements $SubmitUpdatePositionTpSlRequestCopyWith<$Res> {
  factory _$SubmitUpdatePositionTpSlRequestCopyWith(
          _SubmitUpdatePositionTpSlRequest value,
          $Res Function(_SubmitUpdatePositionTpSlRequest) _then) =
      __$SubmitUpdatePositionTpSlRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'position_id') String? positionId,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'size') String? size,
      @JsonKey(name: 'price') String? price,
      @JsonKey(name: 'vol') String? vol});
}

/// @nodoc
class __$SubmitUpdatePositionTpSlRequestCopyWithImpl<$Res>
    implements _$SubmitUpdatePositionTpSlRequestCopyWith<$Res> {
  __$SubmitUpdatePositionTpSlRequestCopyWithImpl(this._self, this._then);

  final _SubmitUpdatePositionTpSlRequest _self;
  final $Res Function(_SubmitUpdatePositionTpSlRequest) _then;

  /// Create a copy of SubmitUpdatePositionTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? size = freezed,
    Object? price = freezed,
    Object? vol = freezed,
  }) {
    return _then(_SubmitUpdatePositionTpSlRequest(
      positionId: freezed == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      vol: freezed == vol
          ? _self.vol
          : vol // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
