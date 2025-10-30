// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileState {
  double get pnl;
  bool get hasHiddenAmounted;
  List<PositionItemWrap> get positionsList;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileStateCopyWith<ProfileState> get copyWith =>
      _$ProfileStateCopyWithImpl<ProfileState>(
          this as ProfileState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileState &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.hasHiddenAmounted, hasHiddenAmounted) ||
                other.hasHiddenAmounted == hasHiddenAmounted) &&
            const DeepCollectionEquality()
                .equals(other.positionsList, positionsList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnl, hasHiddenAmounted,
      const DeepCollectionEquality().hash(positionsList));

  @override
  String toString() {
    return 'ProfileState(pnl: $pnl, hasHiddenAmounted: $hasHiddenAmounted, positionsList: $positionsList)';
  }
}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
          ProfileState value, $Res Function(ProfileState) _then) =
      _$ProfileStateCopyWithImpl;
  @useResult
  $Res call(
      {double pnl,
      bool hasHiddenAmounted,
      List<PositionItemWrap> positionsList});
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res> implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pnl = null,
    Object? hasHiddenAmounted = null,
    Object? positionsList = null,
  }) {
    return _then(_self.copyWith(
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as double,
      hasHiddenAmounted: null == hasHiddenAmounted
          ? _self.hasHiddenAmounted
          : hasHiddenAmounted // ignore: cast_nullable_to_non_nullable
              as bool,
      positionsList: null == positionsList
          ? _self.positionsList
          : positionsList // ignore: cast_nullable_to_non_nullable
              as List<PositionItemWrap>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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
    TResult Function(_ProfileState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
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
    TResult Function(_ProfileState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState():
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
    TResult? Function(_ProfileState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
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
    TResult Function(double pnl, bool hasHiddenAmounted,
            List<PositionItemWrap> positionsList)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(
            _that.pnl, _that.hasHiddenAmounted, _that.positionsList);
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
    TResult Function(double pnl, bool hasHiddenAmounted,
            List<PositionItemWrap> positionsList)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState():
        return $default(
            _that.pnl, _that.hasHiddenAmounted, _that.positionsList);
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
    TResult? Function(double pnl, bool hasHiddenAmounted,
            List<PositionItemWrap> positionsList)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileState() when $default != null:
        return $default(
            _that.pnl, _that.hasHiddenAmounted, _that.positionsList);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProfileState implements ProfileState {
  const _ProfileState(
      {this.pnl = 0,
      this.hasHiddenAmounted = false,
      final List<PositionItemWrap> positionsList = const []})
      : _positionsList = positionsList;

  @override
  @JsonKey()
  final double pnl;
  @override
  @JsonKey()
  final bool hasHiddenAmounted;
  final List<PositionItemWrap> _positionsList;
  @override
  @JsonKey()
  List<PositionItemWrap> get positionsList {
    if (_positionsList is EqualUnmodifiableListView) return _positionsList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_positionsList);
  }

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileStateCopyWith<_ProfileState> get copyWith =>
      __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileState &&
            (identical(other.pnl, pnl) || other.pnl == pnl) &&
            (identical(other.hasHiddenAmounted, hasHiddenAmounted) ||
                other.hasHiddenAmounted == hasHiddenAmounted) &&
            const DeepCollectionEquality()
                .equals(other._positionsList, _positionsList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pnl, hasHiddenAmounted,
      const DeepCollectionEquality().hash(_positionsList));

  @override
  String toString() {
    return 'ProfileState(pnl: $pnl, hasHiddenAmounted: $hasHiddenAmounted, positionsList: $positionsList)';
  }
}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res>
    implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(
          _ProfileState value, $Res Function(_ProfileState) _then) =
      __$ProfileStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double pnl,
      bool hasHiddenAmounted,
      List<PositionItemWrap> positionsList});
}

/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pnl = null,
    Object? hasHiddenAmounted = null,
    Object? positionsList = null,
  }) {
    return _then(_ProfileState(
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as double,
      hasHiddenAmounted: null == hasHiddenAmounted
          ? _self.hasHiddenAmounted
          : hasHiddenAmounted // ignore: cast_nullable_to_non_nullable
              as bool,
      positionsList: null == positionsList
          ? _self._positionsList
          : positionsList // ignore: cast_nullable_to_non_nullable
              as List<PositionItemWrap>,
    ));
  }
}

/// @nodoc
mixin _$PositionItemWrap {
  PositionItem get position;
  String get roi;
  String get pnl;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionItemWrapCopyWith<PositionItemWrap> get copyWith =>
      _$PositionItemWrapCopyWithImpl<PositionItemWrap>(
          this as PositionItemWrap, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionItemWrap &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.pnl, pnl) || other.pnl == pnl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position, roi, pnl);

  @override
  String toString() {
    return 'PositionItemWrap(position: $position, roi: $roi, pnl: $pnl)';
  }
}

/// @nodoc
abstract mixin class $PositionItemWrapCopyWith<$Res> {
  factory $PositionItemWrapCopyWith(
          PositionItemWrap value, $Res Function(PositionItemWrap) _then) =
      _$PositionItemWrapCopyWithImpl;
  @useResult
  $Res call({PositionItem position, String roi, String pnl});

  $PositionItemCopyWith<$Res> get position;
}

/// @nodoc
class _$PositionItemWrapCopyWithImpl<$Res>
    implements $PositionItemWrapCopyWith<$Res> {
  _$PositionItemWrapCopyWithImpl(this._self, this._then);

  final PositionItemWrap _self;
  final $Res Function(PositionItemWrap) _then;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
    Object? roi = null,
    Object? pnl = null,
  }) {
    return _then(_self.copyWith(
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PositionItemWrap].
extension PositionItemWrapPatterns on PositionItemWrap {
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
    TResult Function(_PositionItemWrap value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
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
    TResult Function(_PositionItemWrap value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap():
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
    TResult? Function(_PositionItemWrap value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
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
    TResult Function(PositionItem position, String roi, String pnl)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
        return $default(_that.position, _that.roi, _that.pnl);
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
    TResult Function(PositionItem position, String roi, String pnl) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap():
        return $default(_that.position, _that.roi, _that.pnl);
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
    TResult? Function(PositionItem position, String roi, String pnl)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItemWrap() when $default != null:
        return $default(_that.position, _that.roi, _that.pnl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PositionItemWrap implements PositionItemWrap {
  const _PositionItemWrap(
      {required this.position, required this.roi, required this.pnl});

  @override
  final PositionItem position;
  @override
  final String roi;
  @override
  final String pnl;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PositionItemWrapCopyWith<_PositionItemWrap> get copyWith =>
      __$PositionItemWrapCopyWithImpl<_PositionItemWrap>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PositionItemWrap &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.roi, roi) || other.roi == roi) &&
            (identical(other.pnl, pnl) || other.pnl == pnl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position, roi, pnl);

  @override
  String toString() {
    return 'PositionItemWrap(position: $position, roi: $roi, pnl: $pnl)';
  }
}

/// @nodoc
abstract mixin class _$PositionItemWrapCopyWith<$Res>
    implements $PositionItemWrapCopyWith<$Res> {
  factory _$PositionItemWrapCopyWith(
          _PositionItemWrap value, $Res Function(_PositionItemWrap) _then) =
      __$PositionItemWrapCopyWithImpl;
  @override
  @useResult
  $Res call({PositionItem position, String roi, String pnl});

  @override
  $PositionItemCopyWith<$Res> get position;
}

/// @nodoc
class __$PositionItemWrapCopyWithImpl<$Res>
    implements _$PositionItemWrapCopyWith<$Res> {
  __$PositionItemWrapCopyWithImpl(this._self, this._then);

  final _PositionItemWrap _self;
  final $Res Function(_PositionItemWrap) _then;

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? position = null,
    Object? roi = null,
    Object? pnl = null,
  }) {
    return _then(_PositionItemWrap(
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      roi: null == roi
          ? _self.roi
          : roi // ignore: cast_nullable_to_non_nullable
              as String,
      pnl: null == pnl
          ? _self.pnl
          : pnl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of PositionItemWrap
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }
}

// dart format on
