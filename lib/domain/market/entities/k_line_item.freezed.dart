// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'k_line_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KLineItem {
  @JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
  double get close;
  @JsonKey(name: 'g')
  String get granularity;
  @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
  double get high;
  @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
  double get low;
  @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
  double get open;
  @JsonKey(name: 't')
  int get timestamp;

  /// Create a copy of KLineItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KLineItemCopyWith<KLineItem> get copyWith =>
      _$KLineItemCopyWithImpl<KLineItem>(this as KLineItem, _$identity);

  /// Serializes this KLineItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KLineItem &&
            (identical(other.close, close) || other.close == close) &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, close, granularity, high, low, open, timestamp);

  @override
  String toString() {
    return 'KLineItem(close: $close, granularity: $granularity, high: $high, low: $low, open: $open, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class $KLineItemCopyWith<$Res> {
  factory $KLineItemCopyWith(KLineItem value, $Res Function(KLineItem) _then) =
      _$KLineItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
      double close,
      @JsonKey(name: 'g') String granularity,
      @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
      double high,
      @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
      double low,
      @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
      double open,
      @JsonKey(name: 't') int timestamp});
}

/// @nodoc
class _$KLineItemCopyWithImpl<$Res> implements $KLineItemCopyWith<$Res> {
  _$KLineItemCopyWithImpl(this._self, this._then);

  final KLineItem _self;
  final $Res Function(KLineItem) _then;

  /// Create a copy of KLineItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? close = null,
    Object? granularity = null,
    Object? high = null,
    Object? low = null,
    Object? open = null,
    Object? timestamp = null,
  }) {
    return _then(_self.copyWith(
      close: null == close
          ? _self.close
          : close // ignore: cast_nullable_to_non_nullable
              as double,
      granularity: null == granularity
          ? _self.granularity
          : granularity // ignore: cast_nullable_to_non_nullable
              as String,
      high: null == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double,
      low: null == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double,
      open: null == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [KLineItem].
extension KLineItemPatterns on KLineItem {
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
    TResult Function(_KLineItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KLineItem() when $default != null:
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
    TResult Function(_KLineItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KLineItem():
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
    TResult? Function(_KLineItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KLineItem() when $default != null:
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
            @JsonKey(
                name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
            double close,
            @JsonKey(name: 'g') String granularity,
            @JsonKey(
                name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
            double high,
            @JsonKey(
                name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
            double low,
            @JsonKey(
                name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
            double open,
            @JsonKey(name: 't') int timestamp)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KLineItem() when $default != null:
        return $default(_that.close, _that.granularity, _that.high, _that.low,
            _that.open, _that.timestamp);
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
            @JsonKey(
                name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
            double close,
            @JsonKey(name: 'g') String granularity,
            @JsonKey(
                name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
            double high,
            @JsonKey(
                name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
            double low,
            @JsonKey(
                name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
            double open,
            @JsonKey(name: 't') int timestamp)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KLineItem():
        return $default(_that.close, _that.granularity, _that.high, _that.low,
            _that.open, _that.timestamp);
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
            @JsonKey(
                name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
            double close,
            @JsonKey(name: 'g') String granularity,
            @JsonKey(
                name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
            double high,
            @JsonKey(
                name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
            double low,
            @JsonKey(
                name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
            double open,
            @JsonKey(name: 't') int timestamp)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KLineItem() when $default != null:
        return $default(_that.close, _that.granularity, _that.high, _that.low,
            _that.open, _that.timestamp);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _KLineItem implements KLineItem {
  const _KLineItem(
      {@JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
      this.close = 0.0,
      @JsonKey(name: 'g') this.granularity = "",
      @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
      this.high = 0.0,
      @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
      this.low = 0.0,
      @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
      this.open = 0.0,
      @JsonKey(name: 't') this.timestamp = 0});
  factory _KLineItem.fromJson(Map<String, dynamic> json) =>
      _$KLineItemFromJson(json);

  @override
  @JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
  final double close;
  @override
  @JsonKey(name: 'g')
  final String granularity;
  @override
  @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
  final double high;
  @override
  @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
  final double low;
  @override
  @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
  final double open;
  @override
  @JsonKey(name: 't')
  final int timestamp;

  /// Create a copy of KLineItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KLineItemCopyWith<_KLineItem> get copyWith =>
      __$KLineItemCopyWithImpl<_KLineItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KLineItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _KLineItem &&
            (identical(other.close, close) || other.close == close) &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, close, granularity, high, low, open, timestamp);

  @override
  String toString() {
    return 'KLineItem(close: $close, granularity: $granularity, high: $high, low: $low, open: $open, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$KLineItemCopyWith<$Res>
    implements $KLineItemCopyWith<$Res> {
  factory _$KLineItemCopyWith(
          _KLineItem value, $Res Function(_KLineItem) _then) =
      __$KLineItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString)
      double close,
      @JsonKey(name: 'g') String granularity,
      @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString)
      double high,
      @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString)
      double low,
      @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString)
      double open,
      @JsonKey(name: 't') int timestamp});
}

/// @nodoc
class __$KLineItemCopyWithImpl<$Res> implements _$KLineItemCopyWith<$Res> {
  __$KLineItemCopyWithImpl(this._self, this._then);

  final _KLineItem _self;
  final $Res Function(_KLineItem) _then;

  /// Create a copy of KLineItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? close = null,
    Object? granularity = null,
    Object? high = null,
    Object? low = null,
    Object? open = null,
    Object? timestamp = null,
  }) {
    return _then(_KLineItem(
      close: null == close
          ? _self.close
          : close // ignore: cast_nullable_to_non_nullable
              as double,
      granularity: null == granularity
          ? _self.granularity
          : granularity // ignore: cast_nullable_to_non_nullable
              as String,
      high: null == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double,
      low: null == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double,
      open: null == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
