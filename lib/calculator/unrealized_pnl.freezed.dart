// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unrealized_pnl.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnrealizedPnlResult {
  String get pnlWithPBefore;
  String get roiWithPBefore;
  String get pnlWithPClose;
  String get roiWithPClose;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnrealizedPnlResultCopyWith<UnrealizedPnlResult> get copyWith =>
      _$UnrealizedPnlResultCopyWithImpl<UnrealizedPnlResult>(
          this as UnrealizedPnlResult, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnrealizedPnlResult &&
            (identical(other.pnlWithPBefore, pnlWithPBefore) ||
                other.pnlWithPBefore == pnlWithPBefore) &&
            (identical(other.roiWithPBefore, roiWithPBefore) ||
                other.roiWithPBefore == roiWithPBefore) &&
            (identical(other.pnlWithPClose, pnlWithPClose) ||
                other.pnlWithPClose == pnlWithPClose) &&
            (identical(other.roiWithPClose, roiWithPClose) ||
                other.roiWithPClose == roiWithPClose));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnlWithPBefore, roiWithPBefore,
      pnlWithPClose, roiWithPClose);

  @override
  String toString() {
    return 'UnrealizedPnlResult(pnlWithPBefore: $pnlWithPBefore, roiWithPBefore: $roiWithPBefore, pnlWithPClose: $pnlWithPClose, roiWithPClose: $roiWithPClose)';
  }
}

/// @nodoc
abstract mixin class $UnrealizedPnlResultCopyWith<$Res> {
  factory $UnrealizedPnlResultCopyWith(
          UnrealizedPnlResult value, $Res Function(UnrealizedPnlResult) _then) =
      _$UnrealizedPnlResultCopyWithImpl;
  @useResult
  $Res call(
      {String pnlWithPBefore,
      String roiWithPBefore,
      String pnlWithPClose,
      String roiWithPClose});
}

/// @nodoc
class _$UnrealizedPnlResultCopyWithImpl<$Res>
    implements $UnrealizedPnlResultCopyWith<$Res> {
  _$UnrealizedPnlResultCopyWithImpl(this._self, this._then);

  final UnrealizedPnlResult _self;
  final $Res Function(UnrealizedPnlResult) _then;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pnlWithPBefore = null,
    Object? roiWithPBefore = null,
    Object? pnlWithPClose = null,
    Object? roiWithPClose = null,
  }) {
    return _then(_self.copyWith(
      pnlWithPBefore: null == pnlWithPBefore
          ? _self.pnlWithPBefore
          : pnlWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPBefore: null == roiWithPBefore
          ? _self.roiWithPBefore
          : roiWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      pnlWithPClose: null == pnlWithPClose
          ? _self.pnlWithPClose
          : pnlWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPClose: null == roiWithPClose
          ? _self.roiWithPClose
          : roiWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [UnrealizedPnlResult].
extension UnrealizedPnlResultPatterns on UnrealizedPnlResult {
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
    TResult Function(_UnrealizedPnlResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult() when $default != null:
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
    TResult Function(_UnrealizedPnlResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult():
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
    TResult? Function(_UnrealizedPnlResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult() when $default != null:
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
    TResult Function(String pnlWithPBefore, String roiWithPBefore,
            String pnlWithPClose, String roiWithPClose)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult() when $default != null:
        return $default(_that.pnlWithPBefore, _that.roiWithPBefore,
            _that.pnlWithPClose, _that.roiWithPClose);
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
    TResult Function(String pnlWithPBefore, String roiWithPBefore,
            String pnlWithPClose, String roiWithPClose)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult():
        return $default(_that.pnlWithPBefore, _that.roiWithPBefore,
            _that.pnlWithPClose, _that.roiWithPClose);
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
    TResult? Function(String pnlWithPBefore, String roiWithPBefore,
            String pnlWithPClose, String roiWithPClose)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnrealizedPnlResult() when $default != null:
        return $default(_that.pnlWithPBefore, _that.roiWithPBefore,
            _that.pnlWithPClose, _that.roiWithPClose);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UnrealizedPnlResult implements UnrealizedPnlResult {
  const _UnrealizedPnlResult(
      {required this.pnlWithPBefore,
      required this.roiWithPBefore,
      required this.pnlWithPClose,
      required this.roiWithPClose});

  @override
  final String pnlWithPBefore;
  @override
  final String roiWithPBefore;
  @override
  final String pnlWithPClose;
  @override
  final String roiWithPClose;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UnrealizedPnlResultCopyWith<_UnrealizedPnlResult> get copyWith =>
      __$UnrealizedPnlResultCopyWithImpl<_UnrealizedPnlResult>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UnrealizedPnlResult &&
            (identical(other.pnlWithPBefore, pnlWithPBefore) ||
                other.pnlWithPBefore == pnlWithPBefore) &&
            (identical(other.roiWithPBefore, roiWithPBefore) ||
                other.roiWithPBefore == roiWithPBefore) &&
            (identical(other.pnlWithPClose, pnlWithPClose) ||
                other.pnlWithPClose == pnlWithPClose) &&
            (identical(other.roiWithPClose, roiWithPClose) ||
                other.roiWithPClose == roiWithPClose));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnlWithPBefore, roiWithPBefore,
      pnlWithPClose, roiWithPClose);

  @override
  String toString() {
    return 'UnrealizedPnlResult(pnlWithPBefore: $pnlWithPBefore, roiWithPBefore: $roiWithPBefore, pnlWithPClose: $pnlWithPClose, roiWithPClose: $roiWithPClose)';
  }
}

/// @nodoc
abstract mixin class _$UnrealizedPnlResultCopyWith<$Res>
    implements $UnrealizedPnlResultCopyWith<$Res> {
  factory _$UnrealizedPnlResultCopyWith(_UnrealizedPnlResult value,
          $Res Function(_UnrealizedPnlResult) _then) =
      __$UnrealizedPnlResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String pnlWithPBefore,
      String roiWithPBefore,
      String pnlWithPClose,
      String roiWithPClose});
}

/// @nodoc
class __$UnrealizedPnlResultCopyWithImpl<$Res>
    implements _$UnrealizedPnlResultCopyWith<$Res> {
  __$UnrealizedPnlResultCopyWithImpl(this._self, this._then);

  final _UnrealizedPnlResult _self;
  final $Res Function(_UnrealizedPnlResult) _then;

  /// Create a copy of UnrealizedPnlResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pnlWithPBefore = null,
    Object? roiWithPBefore = null,
    Object? pnlWithPClose = null,
    Object? roiWithPClose = null,
  }) {
    return _then(_UnrealizedPnlResult(
      pnlWithPBefore: null == pnlWithPBefore
          ? _self.pnlWithPBefore
          : pnlWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPBefore: null == roiWithPBefore
          ? _self.roiWithPBefore
          : roiWithPBefore // ignore: cast_nullable_to_non_nullable
              as String,
      pnlWithPClose: null == pnlWithPClose
          ? _self.pnlWithPClose
          : pnlWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
      roiWithPClose: null == roiWithPClose
          ? _self.roiWithPClose
          : roiWithPClose // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
