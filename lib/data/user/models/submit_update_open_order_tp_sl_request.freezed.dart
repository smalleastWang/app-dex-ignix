// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_open_order_tp_sl_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdateOpenOrderTpSlRequest {
  @JsonKey(name: 'order_id')
  String? get orderId;
  @JsonKey(name: 'tp_price', includeIfNull: false)
  String? get tpPrice;
  @JsonKey(name: 'sl_price', includeIfNull: false)
  String? get slPrice;
  @JsonKey(name: 'price', includeIfNull: false)
  String? get price;

  /// Create a copy of SubmitUpdateOpenOrderTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdateOpenOrderTpSlRequestCopyWith<SubmitUpdateOpenOrderTpSlRequest>
      get copyWith => _$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl<
              SubmitUpdateOpenOrderTpSlRequest>(
          this as SubmitUpdateOpenOrderTpSlRequest, _$identity);

  /// Serializes this SubmitUpdateOpenOrderTpSlRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdateOpenOrderTpSlRequest &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, orderId, tpPrice, slPrice, price);

  @override
  String toString() {
    return 'SubmitUpdateOpenOrderTpSlRequest(orderId: $orderId, tpPrice: $tpPrice, slPrice: $slPrice, price: $price)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdateOpenOrderTpSlRequestCopyWith<$Res> {
  factory $SubmitUpdateOpenOrderTpSlRequestCopyWith(
          SubmitUpdateOpenOrderTpSlRequest value,
          $Res Function(SubmitUpdateOpenOrderTpSlRequest) _then) =
      _$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'order_id') String? orderId,
      @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
      @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
      @JsonKey(name: 'price', includeIfNull: false) String? price});
}

/// @nodoc
class _$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl<$Res>
    implements $SubmitUpdateOpenOrderTpSlRequestCopyWith<$Res> {
  _$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl(this._self, this._then);

  final SubmitUpdateOpenOrderTpSlRequest _self;
  final $Res Function(SubmitUpdateOpenOrderTpSlRequest) _then;

  /// Create a copy of SubmitUpdateOpenOrderTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? price = freezed,
  }) {
    return _then(_self.copyWith(
      orderId: freezed == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitUpdateOpenOrderTpSlRequest].
extension SubmitUpdateOpenOrderTpSlRequestPatterns
    on SubmitUpdateOpenOrderTpSlRequest {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SubmitUpdateOpenOrderTpSlRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SubmitUpdateOpenOrderTpSlRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SubmitUpdateOpenOrderTpSlRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'order_id') String? orderId,
            @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
            @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
            @JsonKey(name: 'price', includeIfNull: false) String? price)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest() when $default != null:
        return $default(
            _that.orderId, _that.tpPrice, _that.slPrice, _that.price);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'order_id') String? orderId,
            @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
            @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
            @JsonKey(name: 'price', includeIfNull: false) String? price)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest():
        return $default(
            _that.orderId, _that.tpPrice, _that.slPrice, _that.price);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'order_id') String? orderId,
            @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
            @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
            @JsonKey(name: 'price', includeIfNull: false) String? price)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdateOpenOrderTpSlRequest() when $default != null:
        return $default(
            _that.orderId, _that.tpPrice, _that.slPrice, _that.price);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitUpdateOpenOrderTpSlRequest
    implements SubmitUpdateOpenOrderTpSlRequest {
  const _SubmitUpdateOpenOrderTpSlRequest(
      {@JsonKey(name: 'order_id') this.orderId,
      @JsonKey(name: 'tp_price', includeIfNull: false) this.tpPrice,
      @JsonKey(name: 'sl_price', includeIfNull: false) this.slPrice,
      @JsonKey(name: 'price', includeIfNull: false) this.price});
  factory _SubmitUpdateOpenOrderTpSlRequest.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitUpdateOpenOrderTpSlRequestFromJson(json);

  @override
  @JsonKey(name: 'order_id')
  final String? orderId;
  @override
  @JsonKey(name: 'tp_price', includeIfNull: false)
  final String? tpPrice;
  @override
  @JsonKey(name: 'sl_price', includeIfNull: false)
  final String? slPrice;
  @override
  @JsonKey(name: 'price', includeIfNull: false)
  final String? price;

  /// Create a copy of SubmitUpdateOpenOrderTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdateOpenOrderTpSlRequestCopyWith<_SubmitUpdateOpenOrderTpSlRequest>
      get copyWith => __$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl<
          _SubmitUpdateOpenOrderTpSlRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdateOpenOrderTpSlRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdateOpenOrderTpSlRequest &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, orderId, tpPrice, slPrice, price);

  @override
  String toString() {
    return 'SubmitUpdateOpenOrderTpSlRequest(orderId: $orderId, tpPrice: $tpPrice, slPrice: $slPrice, price: $price)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdateOpenOrderTpSlRequestCopyWith<$Res>
    implements $SubmitUpdateOpenOrderTpSlRequestCopyWith<$Res> {
  factory _$SubmitUpdateOpenOrderTpSlRequestCopyWith(
          _SubmitUpdateOpenOrderTpSlRequest value,
          $Res Function(_SubmitUpdateOpenOrderTpSlRequest) _then) =
      __$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'order_id') String? orderId,
      @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
      @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
      @JsonKey(name: 'price', includeIfNull: false) String? price});
}

/// @nodoc
class __$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl<$Res>
    implements _$SubmitUpdateOpenOrderTpSlRequestCopyWith<$Res> {
  __$SubmitUpdateOpenOrderTpSlRequestCopyWithImpl(this._self, this._then);

  final _SubmitUpdateOpenOrderTpSlRequest _self;
  final $Res Function(_SubmitUpdateOpenOrderTpSlRequest) _then;

  /// Create a copy of SubmitUpdateOpenOrderTpSlRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? price = freezed,
  }) {
    return _then(_SubmitUpdateOpenOrderTpSlRequest(
      orderId: freezed == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
