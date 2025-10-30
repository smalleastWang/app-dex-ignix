// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_k_line_data_use_case.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetKLineParams {
  String get pairId;
  String get granularity;

  /// Create a copy of GetKLineParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetKLineParamsCopyWith<GetKLineParams> get copyWith =>
      _$GetKLineParamsCopyWithImpl<GetKLineParams>(
          this as GetKLineParams, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetKLineParams &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, granularity);

  @override
  String toString() {
    return 'GetKLineParams(pairId: $pairId, granularity: $granularity)';
  }
}

/// @nodoc
abstract mixin class $GetKLineParamsCopyWith<$Res> {
  factory $GetKLineParamsCopyWith(
          GetKLineParams value, $Res Function(GetKLineParams) _then) =
      _$GetKLineParamsCopyWithImpl;
  @useResult
  $Res call({String pairId, String granularity});
}

/// @nodoc
class _$GetKLineParamsCopyWithImpl<$Res>
    implements $GetKLineParamsCopyWith<$Res> {
  _$GetKLineParamsCopyWithImpl(this._self, this._then);

  final GetKLineParams _self;
  final $Res Function(GetKLineParams) _then;

  /// Create a copy of GetKLineParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = null,
    Object? granularity = null,
  }) {
    return _then(_self.copyWith(
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      granularity: null == granularity
          ? _self.granularity
          : granularity // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetKLineParams].
extension GetKLineParamsPatterns on GetKLineParams {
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
    TResult Function(_GetKLineParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams() when $default != null:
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
    TResult Function(_GetKLineParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams():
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
    TResult? Function(_GetKLineParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams() when $default != null:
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
    TResult Function(String pairId, String granularity)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams() when $default != null:
        return $default(_that.pairId, _that.granularity);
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
    TResult Function(String pairId, String granularity) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams():
        return $default(_that.pairId, _that.granularity);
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
    TResult? Function(String pairId, String granularity)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetKLineParams() when $default != null:
        return $default(_that.pairId, _that.granularity);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetKLineParams implements GetKLineParams {
  const _GetKLineParams({required this.pairId, required this.granularity});

  @override
  final String pairId;
  @override
  final String granularity;

  /// Create a copy of GetKLineParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetKLineParamsCopyWith<_GetKLineParams> get copyWith =>
      __$GetKLineParamsCopyWithImpl<_GetKLineParams>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetKLineParams &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, granularity);

  @override
  String toString() {
    return 'GetKLineParams(pairId: $pairId, granularity: $granularity)';
  }
}

/// @nodoc
abstract mixin class _$GetKLineParamsCopyWith<$Res>
    implements $GetKLineParamsCopyWith<$Res> {
  factory _$GetKLineParamsCopyWith(
          _GetKLineParams value, $Res Function(_GetKLineParams) _then) =
      __$GetKLineParamsCopyWithImpl;
  @override
  @useResult
  $Res call({String pairId, String granularity});
}

/// @nodoc
class __$GetKLineParamsCopyWithImpl<$Res>
    implements _$GetKLineParamsCopyWith<$Res> {
  __$GetKLineParamsCopyWithImpl(this._self, this._then);

  final _GetKLineParams _self;
  final $Res Function(_GetKLineParams) _then;

  /// Create a copy of GetKLineParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
    Object? granularity = null,
  }) {
    return _then(_GetKLineParams(
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      granularity: null == granularity
          ? _self.granularity
          : granularity // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
