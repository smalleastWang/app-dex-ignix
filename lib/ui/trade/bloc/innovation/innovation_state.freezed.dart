// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'innovation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InnovationState {
  String get pairId;
  bool get isShowAlert;
  bool get isDontShowAgain;

  /// Create a copy of InnovationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InnovationStateCopyWith<InnovationState> get copyWith =>
      _$InnovationStateCopyWithImpl<InnovationState>(
          this as InnovationState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InnovationState &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.isShowAlert, isShowAlert) ||
                other.isShowAlert == isShowAlert) &&
            (identical(other.isDontShowAgain, isDontShowAgain) ||
                other.isDontShowAgain == isDontShowAgain));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, pairId, isShowAlert, isDontShowAgain);

  @override
  String toString() {
    return 'InnovationState(pairId: $pairId, isShowAlert: $isShowAlert, isDontShowAgain: $isDontShowAgain)';
  }
}

/// @nodoc
abstract mixin class $InnovationStateCopyWith<$Res> {
  factory $InnovationStateCopyWith(
          InnovationState value, $Res Function(InnovationState) _then) =
      _$InnovationStateCopyWithImpl;
  @useResult
  $Res call({String pairId, bool isShowAlert, bool isDontShowAgain});
}

/// @nodoc
class _$InnovationStateCopyWithImpl<$Res>
    implements $InnovationStateCopyWith<$Res> {
  _$InnovationStateCopyWithImpl(this._self, this._then);

  final InnovationState _self;
  final $Res Function(InnovationState) _then;

  /// Create a copy of InnovationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = null,
    Object? isShowAlert = null,
    Object? isDontShowAgain = null,
  }) {
    return _then(_self.copyWith(
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      isShowAlert: null == isShowAlert
          ? _self.isShowAlert
          : isShowAlert // ignore: cast_nullable_to_non_nullable
              as bool,
      isDontShowAgain: null == isDontShowAgain
          ? _self.isDontShowAgain
          : isDontShowAgain // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [InnovationState].
extension InnovationStatePatterns on InnovationState {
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
    TResult Function(_InnovationState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InnovationState() when $default != null:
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
    TResult Function(_InnovationState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InnovationState():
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
    TResult? Function(_InnovationState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InnovationState() when $default != null:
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
    TResult Function(String pairId, bool isShowAlert, bool isDontShowAgain)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InnovationState() when $default != null:
        return $default(_that.pairId, _that.isShowAlert, _that.isDontShowAgain);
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
    TResult Function(String pairId, bool isShowAlert, bool isDontShowAgain)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InnovationState():
        return $default(_that.pairId, _that.isShowAlert, _that.isDontShowAgain);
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
    TResult? Function(String pairId, bool isShowAlert, bool isDontShowAgain)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InnovationState() when $default != null:
        return $default(_that.pairId, _that.isShowAlert, _that.isDontShowAgain);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _InnovationState implements InnovationState {
  const _InnovationState(
      {this.pairId = "",
      this.isShowAlert = false,
      this.isDontShowAgain = false});

  @override
  @JsonKey()
  final String pairId;
  @override
  @JsonKey()
  final bool isShowAlert;
  @override
  @JsonKey()
  final bool isDontShowAgain;

  /// Create a copy of InnovationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InnovationStateCopyWith<_InnovationState> get copyWith =>
      __$InnovationStateCopyWithImpl<_InnovationState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InnovationState &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.isShowAlert, isShowAlert) ||
                other.isShowAlert == isShowAlert) &&
            (identical(other.isDontShowAgain, isDontShowAgain) ||
                other.isDontShowAgain == isDontShowAgain));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, pairId, isShowAlert, isDontShowAgain);

  @override
  String toString() {
    return 'InnovationState(pairId: $pairId, isShowAlert: $isShowAlert, isDontShowAgain: $isDontShowAgain)';
  }
}

/// @nodoc
abstract mixin class _$InnovationStateCopyWith<$Res>
    implements $InnovationStateCopyWith<$Res> {
  factory _$InnovationStateCopyWith(
          _InnovationState value, $Res Function(_InnovationState) _then) =
      __$InnovationStateCopyWithImpl;
  @override
  @useResult
  $Res call({String pairId, bool isShowAlert, bool isDontShowAgain});
}

/// @nodoc
class __$InnovationStateCopyWithImpl<$Res>
    implements _$InnovationStateCopyWith<$Res> {
  __$InnovationStateCopyWithImpl(this._self, this._then);

  final _InnovationState _self;
  final $Res Function(_InnovationState) _then;

  /// Create a copy of InnovationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
    Object? isShowAlert = null,
    Object? isDontShowAgain = null,
  }) {
    return _then(_InnovationState(
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      isShowAlert: null == isShowAlert
          ? _self.isShowAlert
          : isShowAlert // ignore: cast_nullable_to_non_nullable
              as bool,
      isDontShowAgain: null == isDontShowAgain
          ? _self.isDontShowAgain
          : isDontShowAgain // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
