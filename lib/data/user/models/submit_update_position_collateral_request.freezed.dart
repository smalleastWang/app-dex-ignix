// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_position_collateral_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdatePositionCollateralRequest {
  @JsonKey(name: 'position_id')
  String? get positionId;
  @JsonKey(name: 'margin')
  String? get margin;

  /// Create a copy of SubmitUpdatePositionCollateralRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdatePositionCollateralRequestCopyWith<
          SubmitUpdatePositionCollateralRequest>
      get copyWith => _$SubmitUpdatePositionCollateralRequestCopyWithImpl<
              SubmitUpdatePositionCollateralRequest>(
          this as SubmitUpdatePositionCollateralRequest, _$identity);

  /// Serializes this SubmitUpdatePositionCollateralRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdatePositionCollateralRequest &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, positionId, margin);

  @override
  String toString() {
    return 'SubmitUpdatePositionCollateralRequest(positionId: $positionId, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdatePositionCollateralRequestCopyWith<$Res> {
  factory $SubmitUpdatePositionCollateralRequestCopyWith(
          SubmitUpdatePositionCollateralRequest value,
          $Res Function(SubmitUpdatePositionCollateralRequest) _then) =
      _$SubmitUpdatePositionCollateralRequestCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'position_id') String? positionId,
      @JsonKey(name: 'margin') String? margin});
}

/// @nodoc
class _$SubmitUpdatePositionCollateralRequestCopyWithImpl<$Res>
    implements $SubmitUpdatePositionCollateralRequestCopyWith<$Res> {
  _$SubmitUpdatePositionCollateralRequestCopyWithImpl(this._self, this._then);

  final SubmitUpdatePositionCollateralRequest _self;
  final $Res Function(SubmitUpdatePositionCollateralRequest) _then;

  /// Create a copy of SubmitUpdatePositionCollateralRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? positionId = freezed,
    Object? margin = freezed,
  }) {
    return _then(_self.copyWith(
      positionId: freezed == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String?,
      margin: freezed == margin
          ? _self.margin
          : margin // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitUpdatePositionCollateralRequest].
extension SubmitUpdatePositionCollateralRequestPatterns
    on SubmitUpdatePositionCollateralRequest {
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
    TResult Function(_SubmitUpdatePositionCollateralRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest() when $default != null:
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
    TResult Function(_SubmitUpdatePositionCollateralRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest():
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
    TResult? Function(_SubmitUpdatePositionCollateralRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest() when $default != null:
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
    TResult Function(@JsonKey(name: 'position_id') String? positionId,
            @JsonKey(name: 'margin') String? margin)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest() when $default != null:
        return $default(_that.positionId, _that.margin);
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
    TResult Function(@JsonKey(name: 'position_id') String? positionId,
            @JsonKey(name: 'margin') String? margin)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest():
        return $default(_that.positionId, _that.margin);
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
    TResult? Function(@JsonKey(name: 'position_id') String? positionId,
            @JsonKey(name: 'margin') String? margin)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralRequest() when $default != null:
        return $default(_that.positionId, _that.margin);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SubmitUpdatePositionCollateralRequest
    implements SubmitUpdatePositionCollateralRequest {
  const _SubmitUpdatePositionCollateralRequest(
      {@JsonKey(name: 'position_id') this.positionId,
      @JsonKey(name: 'margin') this.margin});
  factory _SubmitUpdatePositionCollateralRequest.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitUpdatePositionCollateralRequestFromJson(json);

  @override
  @JsonKey(name: 'position_id')
  final String? positionId;
  @override
  @JsonKey(name: 'margin')
  final String? margin;

  /// Create a copy of SubmitUpdatePositionCollateralRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdatePositionCollateralRequestCopyWith<
          _SubmitUpdatePositionCollateralRequest>
      get copyWith => __$SubmitUpdatePositionCollateralRequestCopyWithImpl<
          _SubmitUpdatePositionCollateralRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdatePositionCollateralRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdatePositionCollateralRequest &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.margin, margin) || other.margin == margin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, positionId, margin);

  @override
  String toString() {
    return 'SubmitUpdatePositionCollateralRequest(positionId: $positionId, margin: $margin)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdatePositionCollateralRequestCopyWith<$Res>
    implements $SubmitUpdatePositionCollateralRequestCopyWith<$Res> {
  factory _$SubmitUpdatePositionCollateralRequestCopyWith(
          _SubmitUpdatePositionCollateralRequest value,
          $Res Function(_SubmitUpdatePositionCollateralRequest) _then) =
      __$SubmitUpdatePositionCollateralRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'position_id') String? positionId,
      @JsonKey(name: 'margin') String? margin});
}

/// @nodoc
class __$SubmitUpdatePositionCollateralRequestCopyWithImpl<$Res>
    implements _$SubmitUpdatePositionCollateralRequestCopyWith<$Res> {
  __$SubmitUpdatePositionCollateralRequestCopyWithImpl(this._self, this._then);

  final _SubmitUpdatePositionCollateralRequest _self;
  final $Res Function(_SubmitUpdatePositionCollateralRequest) _then;

  /// Create a copy of SubmitUpdatePositionCollateralRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = freezed,
    Object? margin = freezed,
  }) {
    return _then(_SubmitUpdatePositionCollateralRequest(
      positionId: freezed == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String?,
      margin: freezed == margin
          ? _self.margin
          : margin // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
