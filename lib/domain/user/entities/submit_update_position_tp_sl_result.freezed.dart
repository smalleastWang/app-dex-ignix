// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_update_position_tp_sl_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitUpdatePositionTpSlResult {
  @JsonKey(name: 'request_id')
  String? get requestId;
  @JsonKey(name: 'account_id')
  String? get accountId;

  /// Create a copy of SubmitUpdatePositionTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitUpdatePositionTpSlResultCopyWith<SubmitUpdatePositionTpSlResult>
      get copyWith => _$SubmitUpdatePositionTpSlResultCopyWithImpl<
              SubmitUpdatePositionTpSlResult>(
          this as SubmitUpdatePositionTpSlResult, _$identity);

  /// Serializes this SubmitUpdatePositionTpSlResult to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitUpdatePositionTpSlResult &&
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
    return 'SubmitUpdatePositionTpSlResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class $SubmitUpdatePositionTpSlResultCopyWith<$Res> {
  factory $SubmitUpdatePositionTpSlResultCopyWith(
          SubmitUpdatePositionTpSlResult value,
          $Res Function(SubmitUpdatePositionTpSlResult) _then) =
      _$SubmitUpdatePositionTpSlResultCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class _$SubmitUpdatePositionTpSlResultCopyWithImpl<$Res>
    implements $SubmitUpdatePositionTpSlResultCopyWith<$Res> {
  _$SubmitUpdatePositionTpSlResultCopyWithImpl(this._self, this._then);

  final SubmitUpdatePositionTpSlResult _self;
  final $Res Function(SubmitUpdatePositionTpSlResult) _then;

  /// Create a copy of SubmitUpdatePositionTpSlResult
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

/// Adds pattern-matching-related methods to [SubmitUpdatePositionTpSlResult].
extension SubmitUpdatePositionTpSlResultPatterns
    on SubmitUpdatePositionTpSlResult {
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
    TResult Function(_SubmitUpdatePositionTpSlResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionTpSlResult() when $default != null:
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
    TResult Function(_SubmitUpdatePositionTpSlResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionTpSlResult():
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
    TResult? Function(_SubmitUpdatePositionTpSlResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubmitUpdatePositionTpSlResult() when $default != null:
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
      case _SubmitUpdatePositionTpSlResult() when $default != null:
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
      case _SubmitUpdatePositionTpSlResult():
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
      case _SubmitUpdatePositionTpSlResult() when $default != null:
        return $default(_that.requestId, _that.accountId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubmitUpdatePositionTpSlResult
    implements SubmitUpdatePositionTpSlResult {
  const _SubmitUpdatePositionTpSlResult(
      {@JsonKey(name: 'request_id') this.requestId,
      @JsonKey(name: 'account_id') this.accountId});
  factory _SubmitUpdatePositionTpSlResult.fromJson(Map<String, dynamic> json) =>
      _$SubmitUpdatePositionTpSlResultFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String? requestId;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;

  /// Create a copy of SubmitUpdatePositionTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitUpdatePositionTpSlResultCopyWith<_SubmitUpdatePositionTpSlResult>
      get copyWith => __$SubmitUpdatePositionTpSlResultCopyWithImpl<
          _SubmitUpdatePositionTpSlResult>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubmitUpdatePositionTpSlResultToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitUpdatePositionTpSlResult &&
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
    return 'SubmitUpdatePositionTpSlResult(requestId: $requestId, accountId: $accountId)';
  }
}

/// @nodoc
abstract mixin class _$SubmitUpdatePositionTpSlResultCopyWith<$Res>
    implements $SubmitUpdatePositionTpSlResultCopyWith<$Res> {
  factory _$SubmitUpdatePositionTpSlResultCopyWith(
          _SubmitUpdatePositionTpSlResult value,
          $Res Function(_SubmitUpdatePositionTpSlResult) _then) =
      __$SubmitUpdatePositionTpSlResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String? requestId,
      @JsonKey(name: 'account_id') String? accountId});
}

/// @nodoc
class __$SubmitUpdatePositionTpSlResultCopyWithImpl<$Res>
    implements _$SubmitUpdatePositionTpSlResultCopyWith<$Res> {
  __$SubmitUpdatePositionTpSlResultCopyWithImpl(this._self, this._then);

  final _SubmitUpdatePositionTpSlResult _self;
  final $Res Function(_SubmitUpdatePositionTpSlResult) _then;

  /// Create a copy of SubmitUpdatePositionTpSlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? requestId = freezed,
    Object? accountId = freezed,
  }) {
    return _then(_SubmitUpdatePositionTpSlResult(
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
