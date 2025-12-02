// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscribe_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubscribeParams {
  @JsonKey(name: 'arg')
  String? get arg;
  @JsonKey(name: 'pair_id')
  String? get pairId;

  /// Create a copy of SubscribeParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscribeParamsCopyWith<SubscribeParams> get copyWith =>
      _$SubscribeParamsCopyWithImpl<SubscribeParams>(
          this as SubscribeParams, _$identity);

  /// Serializes this SubscribeParams to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscribeParams &&
            (identical(other.arg, arg) || other.arg == arg) &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, arg, pairId);

  @override
  String toString() {
    return 'SubscribeParams(arg: $arg, pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $SubscribeParamsCopyWith<$Res> {
  factory $SubscribeParamsCopyWith(
          SubscribeParams value, $Res Function(SubscribeParams) _then) =
      _$SubscribeParamsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'arg') String? arg,
      @JsonKey(name: 'pair_id') String? pairId});
}

/// @nodoc
class _$SubscribeParamsCopyWithImpl<$Res>
    implements $SubscribeParamsCopyWith<$Res> {
  _$SubscribeParamsCopyWithImpl(this._self, this._then);

  final SubscribeParams _self;
  final $Res Function(SubscribeParams) _then;

  /// Create a copy of SubscribeParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arg = freezed,
    Object? pairId = freezed,
  }) {
    return _then(_self.copyWith(
      arg: freezed == arg
          ? _self.arg
          : arg // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubscribeParams].
extension SubscribeParamsPatterns on SubscribeParams {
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
    TResult Function(_SubscribeParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams() when $default != null:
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
    TResult Function(_SubscribeParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams():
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
    TResult? Function(_SubscribeParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams() when $default != null:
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
    TResult Function(@JsonKey(name: 'arg') String? arg,
            @JsonKey(name: 'pair_id') String? pairId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams() when $default != null:
        return $default(_that.arg, _that.pairId);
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
    TResult Function(@JsonKey(name: 'arg') String? arg,
            @JsonKey(name: 'pair_id') String? pairId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams():
        return $default(_that.arg, _that.pairId);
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
    TResult? Function(@JsonKey(name: 'arg') String? arg,
            @JsonKey(name: 'pair_id') String? pairId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscribeParams() when $default != null:
        return $default(_that.arg, _that.pairId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubscribeParams implements SubscribeParams {
  const _SubscribeParams(
      {@JsonKey(name: 'arg') this.arg, @JsonKey(name: 'pair_id') this.pairId});
  factory _SubscribeParams.fromJson(Map<String, dynamic> json) =>
      _$SubscribeParamsFromJson(json);

  @override
  @JsonKey(name: 'arg')
  final String? arg;
  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;

  /// Create a copy of SubscribeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubscribeParamsCopyWith<_SubscribeParams> get copyWith =>
      __$SubscribeParamsCopyWithImpl<_SubscribeParams>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubscribeParamsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubscribeParams &&
            (identical(other.arg, arg) || other.arg == arg) &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, arg, pairId);

  @override
  String toString() {
    return 'SubscribeParams(arg: $arg, pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class _$SubscribeParamsCopyWith<$Res>
    implements $SubscribeParamsCopyWith<$Res> {
  factory _$SubscribeParamsCopyWith(
          _SubscribeParams value, $Res Function(_SubscribeParams) _then) =
      __$SubscribeParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'arg') String? arg,
      @JsonKey(name: 'pair_id') String? pairId});
}

/// @nodoc
class __$SubscribeParamsCopyWithImpl<$Res>
    implements _$SubscribeParamsCopyWith<$Res> {
  __$SubscribeParamsCopyWithImpl(this._self, this._then);

  final _SubscribeParams _self;
  final $Res Function(_SubscribeParams) _then;

  /// Create a copy of SubscribeParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? arg = freezed,
    Object? pairId = freezed,
  }) {
    return _then(_SubscribeParams(
      arg: freezed == arg
          ? _self.arg
          : arg // ignore: cast_nullable_to_non_nullable
              as String?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
