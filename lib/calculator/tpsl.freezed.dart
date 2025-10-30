// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tpsl.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TpSlValidationResult {
  bool get isValid;
  String? get errorMessage;
  String? get threshold;

  /// Create a copy of TpSlValidationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TpSlValidationResultCopyWith<TpSlValidationResult> get copyWith =>
      _$TpSlValidationResultCopyWithImpl<TpSlValidationResult>(
          this as TpSlValidationResult, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TpSlValidationResult &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isValid, errorMessage, threshold);

  @override
  String toString() {
    return 'TpSlValidationResult(isValid: $isValid, errorMessage: $errorMessage, threshold: $threshold)';
  }
}

/// @nodoc
abstract mixin class $TpSlValidationResultCopyWith<$Res> {
  factory $TpSlValidationResultCopyWith(TpSlValidationResult value,
          $Res Function(TpSlValidationResult) _then) =
      _$TpSlValidationResultCopyWithImpl;
  @useResult
  $Res call({bool isValid, String? errorMessage, String? threshold});
}

/// @nodoc
class _$TpSlValidationResultCopyWithImpl<$Res>
    implements $TpSlValidationResultCopyWith<$Res> {
  _$TpSlValidationResultCopyWithImpl(this._self, this._then);

  final TpSlValidationResult _self;
  final $Res Function(TpSlValidationResult) _then;

  /// Create a copy of TpSlValidationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = null,
    Object? errorMessage = freezed,
    Object? threshold = freezed,
  }) {
    return _then(_self.copyWith(
      isValid: null == isValid
          ? _self.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      threshold: freezed == threshold
          ? _self.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TpSlValidationResult].
extension TpSlValidationResultPatterns on TpSlValidationResult {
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
    TResult Function(_TpSlValidationResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult() when $default != null:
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
    TResult Function(_TpSlValidationResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult():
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
    TResult? Function(_TpSlValidationResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult() when $default != null:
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
    TResult Function(bool isValid, String? errorMessage, String? threshold)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult() when $default != null:
        return $default(_that.isValid, _that.errorMessage, _that.threshold);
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
    TResult Function(bool isValid, String? errorMessage, String? threshold)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult():
        return $default(_that.isValid, _that.errorMessage, _that.threshold);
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
    TResult? Function(bool isValid, String? errorMessage, String? threshold)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TpSlValidationResult() when $default != null:
        return $default(_that.isValid, _that.errorMessage, _that.threshold);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TpSlValidationResult implements TpSlValidationResult {
  const _TpSlValidationResult(
      {required this.isValid, this.errorMessage, this.threshold});

  @override
  final bool isValid;
  @override
  final String? errorMessage;
  @override
  final String? threshold;

  /// Create a copy of TpSlValidationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TpSlValidationResultCopyWith<_TpSlValidationResult> get copyWith =>
      __$TpSlValidationResultCopyWithImpl<_TpSlValidationResult>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TpSlValidationResult &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isValid, errorMessage, threshold);

  @override
  String toString() {
    return 'TpSlValidationResult(isValid: $isValid, errorMessage: $errorMessage, threshold: $threshold)';
  }
}

/// @nodoc
abstract mixin class _$TpSlValidationResultCopyWith<$Res>
    implements $TpSlValidationResultCopyWith<$Res> {
  factory _$TpSlValidationResultCopyWith(_TpSlValidationResult value,
          $Res Function(_TpSlValidationResult) _then) =
      __$TpSlValidationResultCopyWithImpl;
  @override
  @useResult
  $Res call({bool isValid, String? errorMessage, String? threshold});
}

/// @nodoc
class __$TpSlValidationResultCopyWithImpl<$Res>
    implements _$TpSlValidationResultCopyWith<$Res> {
  __$TpSlValidationResultCopyWithImpl(this._self, this._then);

  final _TpSlValidationResult _self;
  final $Res Function(_TpSlValidationResult) _then;

  /// Create a copy of TpSlValidationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isValid = null,
    Object? errorMessage = freezed,
    Object? threshold = freezed,
  }) {
    return _then(_TpSlValidationResult(
      isValid: null == isValid
          ? _self.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      threshold: freezed == threshold
          ? _self.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
