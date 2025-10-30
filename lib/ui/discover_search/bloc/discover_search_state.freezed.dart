// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverSearchState {
  bool get hasEdit;
  List<String> get historys;
  List<PairListItem> get populars;
  String get failureMessage;

  /// Create a copy of DiscoverSearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverSearchStateCopyWith<DiscoverSearchState> get copyWith =>
      _$DiscoverSearchStateCopyWithImpl<DiscoverSearchState>(
          this as DiscoverSearchState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverSearchState &&
            (identical(other.hasEdit, hasEdit) || other.hasEdit == hasEdit) &&
            const DeepCollectionEquality().equals(other.historys, historys) &&
            const DeepCollectionEquality().equals(other.populars, populars) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasEdit,
      const DeepCollectionEquality().hash(historys),
      const DeepCollectionEquality().hash(populars),
      failureMessage);

  @override
  String toString() {
    return 'DiscoverSearchState(hasEdit: $hasEdit, historys: $historys, populars: $populars, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class $DiscoverSearchStateCopyWith<$Res> {
  factory $DiscoverSearchStateCopyWith(
          DiscoverSearchState value, $Res Function(DiscoverSearchState) _then) =
      _$DiscoverSearchStateCopyWithImpl;
  @useResult
  $Res call(
      {bool hasEdit,
      List<String> historys,
      List<PairListItem> populars,
      String failureMessage});
}

/// @nodoc
class _$DiscoverSearchStateCopyWithImpl<$Res>
    implements $DiscoverSearchStateCopyWith<$Res> {
  _$DiscoverSearchStateCopyWithImpl(this._self, this._then);

  final DiscoverSearchState _self;
  final $Res Function(DiscoverSearchState) _then;

  /// Create a copy of DiscoverSearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasEdit = null,
    Object? historys = null,
    Object? populars = null,
    Object? failureMessage = null,
  }) {
    return _then(_self.copyWith(
      hasEdit: null == hasEdit
          ? _self.hasEdit
          : hasEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      historys: null == historys
          ? _self.historys
          : historys // ignore: cast_nullable_to_non_nullable
              as List<String>,
      populars: null == populars
          ? _self.populars
          : populars // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      failureMessage: null == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [DiscoverSearchState].
extension DiscoverSearchStatePatterns on DiscoverSearchState {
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
    TResult Function(_DiscoverSearchState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState() when $default != null:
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
    TResult Function(_DiscoverSearchState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState():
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
    TResult? Function(_DiscoverSearchState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState() when $default != null:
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
    TResult Function(bool hasEdit, List<String> historys,
            List<PairListItem> populars, String failureMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState() when $default != null:
        return $default(_that.hasEdit, _that.historys, _that.populars,
            _that.failureMessage);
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
    TResult Function(bool hasEdit, List<String> historys,
            List<PairListItem> populars, String failureMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState():
        return $default(_that.hasEdit, _that.historys, _that.populars,
            _that.failureMessage);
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
    TResult? Function(bool hasEdit, List<String> historys,
            List<PairListItem> populars, String failureMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverSearchState() when $default != null:
        return $default(_that.hasEdit, _that.historys, _that.populars,
            _that.failureMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscoverSearchState implements DiscoverSearchState {
  const _DiscoverSearchState(
      {this.hasEdit = false,
      final List<String> historys = const [],
      final List<PairListItem> populars = const [],
      this.failureMessage = ""})
      : _historys = historys,
        _populars = populars;

  @override
  @JsonKey()
  final bool hasEdit;
  final List<String> _historys;
  @override
  @JsonKey()
  List<String> get historys {
    if (_historys is EqualUnmodifiableListView) return _historys;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_historys);
  }

  final List<PairListItem> _populars;
  @override
  @JsonKey()
  List<PairListItem> get populars {
    if (_populars is EqualUnmodifiableListView) return _populars;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_populars);
  }

  @override
  @JsonKey()
  final String failureMessage;

  /// Create a copy of DiscoverSearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscoverSearchStateCopyWith<_DiscoverSearchState> get copyWith =>
      __$DiscoverSearchStateCopyWithImpl<_DiscoverSearchState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscoverSearchState &&
            (identical(other.hasEdit, hasEdit) || other.hasEdit == hasEdit) &&
            const DeepCollectionEquality().equals(other._historys, _historys) &&
            const DeepCollectionEquality().equals(other._populars, _populars) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasEdit,
      const DeepCollectionEquality().hash(_historys),
      const DeepCollectionEquality().hash(_populars),
      failureMessage);

  @override
  String toString() {
    return 'DiscoverSearchState(hasEdit: $hasEdit, historys: $historys, populars: $populars, failureMessage: $failureMessage)';
  }
}

/// @nodoc
abstract mixin class _$DiscoverSearchStateCopyWith<$Res>
    implements $DiscoverSearchStateCopyWith<$Res> {
  factory _$DiscoverSearchStateCopyWith(_DiscoverSearchState value,
          $Res Function(_DiscoverSearchState) _then) =
      __$DiscoverSearchStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool hasEdit,
      List<String> historys,
      List<PairListItem> populars,
      String failureMessage});
}

/// @nodoc
class __$DiscoverSearchStateCopyWithImpl<$Res>
    implements _$DiscoverSearchStateCopyWith<$Res> {
  __$DiscoverSearchStateCopyWithImpl(this._self, this._then);

  final _DiscoverSearchState _self;
  final $Res Function(_DiscoverSearchState) _then;

  /// Create a copy of DiscoverSearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? hasEdit = null,
    Object? historys = null,
    Object? populars = null,
    Object? failureMessage = null,
  }) {
    return _then(_DiscoverSearchState(
      hasEdit: null == hasEdit
          ? _self.hasEdit
          : hasEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      historys: null == historys
          ? _self._historys
          : historys // ignore: cast_nullable_to_non_nullable
              as List<String>,
      populars: null == populars
          ? _self._populars
          : populars // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      failureMessage: null == failureMessage
          ? _self.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
