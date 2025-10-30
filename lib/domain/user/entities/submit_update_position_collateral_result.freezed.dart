// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_position_collateral_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdatePositionCollateralResult {
  @JsonKey(name: 'request_id')
  String? get requestId;
  @JsonKey(name: 'account_id')
  String? get accountId;

  /// Create a copy of SubmitUpdatePositionCollateralResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdatePositionCollateralResultCopyWith<
          SubmitUpdatePositionCollateralResult>
      get copyWith => _$SubmitUpdatePositionCollateralResultCopyWithImpl<
              SubmitUpdatePositionCollateralResult>(
          this as SubmitUpdatePositionCollateralResult, _$identity);

  /// Serializes this SubmitUpdatePositionCollateralResult to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdatePositionCollateralResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId);

  @override
  String toString() {
    return 'SubmitUpdatePositionCollateralResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdatePositionCollateralResultCopyWith<$Res> {
  factory $SubmitUpdatePositionCollateralResultCopyWith(
          SubmitUpdatePositionCollateralResult value,
          $Res Function(SubmitUpdatePositionCollateralResult) _then) =
      _$SubmitUpdatePositionCollateralResultCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class _$SubmitUpdatePositionCollateralResultCopyWithImpl<$Res>
    implements $SubmitUpdatePositionCollateralResultCopyWith<$Res> {
  _$SubmitUpdatePositionCollateralResultCopyWithImpl(this._self, this._then);

  final SubmitUpdatePositionCollateralResult _self;
  final $Res Function(SubmitUpdatePositionCollateralResult) _then;

  /// Create a copy of SubmitUpdatePositionCollateralResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_self.copyWith(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubmitUpdatePositionCollateralResult].
extension SubmitUpdatePositionCollateralResultPatterns
    on SubmitUpdatePositionCollateralResult {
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
    TResult Function(_SubmitUpdatePositionCollateralResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult() when $default != null:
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
    TResult Function(_SubmitUpdatePositionCollateralResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult():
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
    TResult? Function(_SubmitUpdatePositionCollateralResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult() when $default != null:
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
    TResult Function(@JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult() when $default != null:
        return $default(_that.requestId, _that.accountId);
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
    TResult Function(@JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult():
        return $default(_that.requestId, _that.accountId);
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
    TResult? Function(@JsonKey(name: 'request_id') String? requestId,
            @JsonKey(name: 'account_id') String? accountId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionCollateralResult() when $default != null:
        return $default(_that.requestId, _that.accountId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubmitUpdatePositionCollateralResult
    implements SubmitUpdatePositionCollateralResult {
  const _SubmitUpdatePositionCollateralResult(
      {@JsonKey(name: 'request_id') this.requestId,
      @JsonKey(name: 'account_id') this.accountId});
  factory _SubmitUpdatePositionCollateralResult.fromJson(
          Map<String, dynamic> json) =>
      _$SubmitUpdatePositionCollateralResultFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String? requestId;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;

  /// Create a copy of SubmitUpdatePositionCollateralResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdatePositionCollateralResultCopyWith<
          _SubmitUpdatePositionCollateralResult>
      get copyWith => __$SubmitUpdatePositionCollateralResultCopyWithImpl<
          _SubmitUpdatePositionCollateralResult>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdatePositionCollateralResultToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdatePositionCollateralResult &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, accountId);

  @override
  String toString() {
    return 'SubmitUpdatePositionCollateralResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdatePositionCollateralResultCopyWith<$Res>
    implements $SubmitUpdatePositionCollateralResultCopyWith<$Res> {
  factory _$SubmitUpdatePositionCollateralResultCopyWith(
          _SubmitUpdatePositionCollateralResult value,
          $Res Function(_SubmitUpdatePositionCollateralResult) _then) =
      __$SubmitUpdatePositionCollateralResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class __$SubmitUpdatePositionCollateralResultCopyWithImpl<$Res>
    implements _$SubmitUpdatePositionCollateralResultCopyWith<$Res> {
  __$SubmitUpdatePositionCollateralResultCopyWithImpl(this._self, this._then);

  final _SubmitUpdatePositionCollateralResult _self;
  final $Res Function(_SubmitUpdatePositionCollateralResult) _then;

  /// Create a copy of SubmitUpdatePositionCollateralResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_SubmitUpdatePositionCollateralResult(
      requestId: freezed == requestId
          ? _self.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
