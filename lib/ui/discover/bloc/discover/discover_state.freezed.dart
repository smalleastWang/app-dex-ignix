// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverState {
  bool get hasHiddenAmounted;
  bool get hasHiddenAdv;
  bool get hasMergeAdv;
  bool get hasTradingCurve;
  bool get hasLoadingPairs;
  bool get hasLoadingFavorites;
  bool get hasLoadingNewListings;
  bool get hasLoadingMemes;
  bool get hasLoadingInnovations;
  bool get isDontShowAgain;
  List<PairListItem> get poolPairs;
  List<PairListItem> get favorites;
  List<PairListItem> get newListings;
  List<PairListItem> get memes;
  List<PairListItem> get innovations;
  List<HomePairsItem> get homePairs;
  NoticesInfo get notices;
  String? get message;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverStateCopyWith<DiscoverState> get copyWith =>
      _$DiscoverStateCopyWithImpl<DiscoverState>(
          this as DiscoverState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverState &&
            (identical(other.hasHiddenAmounted, hasHiddenAmounted) ||
                other.hasHiddenAmounted == hasHiddenAmounted) &&
            (identical(other.hasHiddenAdv, hasHiddenAdv) ||
                other.hasHiddenAdv == hasHiddenAdv) &&
            (identical(other.hasMergeAdv, hasMergeAdv) ||
                other.hasMergeAdv == hasMergeAdv) &&
            (identical(other.hasTradingCurve, hasTradingCurve) ||
                other.hasTradingCurve == hasTradingCurve) &&
            (identical(other.hasLoadingPairs, hasLoadingPairs) ||
                other.hasLoadingPairs == hasLoadingPairs) &&
            (identical(other.hasLoadingFavorites, hasLoadingFavorites) ||
                other.hasLoadingFavorites == hasLoadingFavorites) &&
            (identical(other.hasLoadingNewListings, hasLoadingNewListings) ||
                other.hasLoadingNewListings == hasLoadingNewListings) &&
            (identical(other.hasLoadingMemes, hasLoadingMemes) ||
                other.hasLoadingMemes == hasLoadingMemes) &&
            (identical(other.hasLoadingInnovations, hasLoadingInnovations) ||
                other.hasLoadingInnovations == hasLoadingInnovations) &&
            (identical(other.isDontShowAgain, isDontShowAgain) ||
                other.isDontShowAgain == isDontShowAgain) &&
            const DeepCollectionEquality().equals(other.poolPairs, poolPairs) &&
            const DeepCollectionEquality().equals(other.favorites, favorites) &&
            const DeepCollectionEquality()
                .equals(other.newListings, newListings) &&
            const DeepCollectionEquality().equals(other.memes, memes) &&
            const DeepCollectionEquality()
                .equals(other.innovations, innovations) &&
            const DeepCollectionEquality().equals(other.homePairs, homePairs) &&
            (identical(other.notices, notices) || other.notices == notices) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasHiddenAmounted,
      hasHiddenAdv,
      hasMergeAdv,
      hasTradingCurve,
      hasLoadingPairs,
      hasLoadingFavorites,
      hasLoadingNewListings,
      hasLoadingMemes,
      hasLoadingInnovations,
      isDontShowAgain,
      const DeepCollectionEquality().hash(poolPairs),
      const DeepCollectionEquality().hash(favorites),
      const DeepCollectionEquality().hash(newListings),
      const DeepCollectionEquality().hash(memes),
      const DeepCollectionEquality().hash(innovations),
      const DeepCollectionEquality().hash(homePairs),
      notices,
      message);

  @override
  String toString() {
    return 'DiscoverState(hasHiddenAmounted: $hasHiddenAmounted, hasHiddenAdv: $hasHiddenAdv, hasMergeAdv: $hasMergeAdv, hasTradingCurve: $hasTradingCurve, hasLoadingPairs: $hasLoadingPairs, hasLoadingFavorites: $hasLoadingFavorites, hasLoadingNewListings: $hasLoadingNewListings, hasLoadingMemes: $hasLoadingMemes, hasLoadingInnovations: $hasLoadingInnovations, isDontShowAgain: $isDontShowAgain, poolPairs: $poolPairs, favorites: $favorites, newListings: $newListings, memes: $memes, innovations: $innovations, homePairs: $homePairs, notices: $notices, message: $message)';
  }
}

/// @nodoc
abstract mixin class $DiscoverStateCopyWith<$Res> {
  factory $DiscoverStateCopyWith(
          DiscoverState value, $Res Function(DiscoverState) _then) =
      _$DiscoverStateCopyWithImpl;
  @useResult
  $Res call(
      {bool hasHiddenAmounted,
      bool hasHiddenAdv,
      bool hasMergeAdv,
      bool hasTradingCurve,
      bool hasLoadingPairs,
      bool hasLoadingFavorites,
      bool hasLoadingNewListings,
      bool hasLoadingMemes,
      bool hasLoadingInnovations,
      bool isDontShowAgain,
      List<PairListItem> poolPairs,
      List<PairListItem> favorites,
      List<PairListItem> newListings,
      List<PairListItem> memes,
      List<PairListItem> innovations,
      List<HomePairsItem> homePairs,
      NoticesInfo notices,
      String? message});

  $NoticesInfoCopyWith<$Res> get notices;
}

/// @nodoc
class _$DiscoverStateCopyWithImpl<$Res>
    implements $DiscoverStateCopyWith<$Res> {
  _$DiscoverStateCopyWithImpl(this._self, this._then);

  final DiscoverState _self;
  final $Res Function(DiscoverState) _then;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasHiddenAmounted = null,
    Object? hasHiddenAdv = null,
    Object? hasMergeAdv = null,
    Object? hasTradingCurve = null,
    Object? hasLoadingPairs = null,
    Object? hasLoadingFavorites = null,
    Object? hasLoadingNewListings = null,
    Object? hasLoadingMemes = null,
    Object? hasLoadingInnovations = null,
    Object? isDontShowAgain = null,
    Object? poolPairs = null,
    Object? favorites = null,
    Object? newListings = null,
    Object? memes = null,
    Object? innovations = null,
    Object? homePairs = null,
    Object? notices = null,
    Object? message = freezed,
  }) {
    return _then(_self.copyWith(
      hasHiddenAmounted: null == hasHiddenAmounted
          ? _self.hasHiddenAmounted
          : hasHiddenAmounted // ignore: cast_nullable_to_non_nullable
              as bool,
      hasHiddenAdv: null == hasHiddenAdv
          ? _self.hasHiddenAdv
          : hasHiddenAdv // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMergeAdv: null == hasMergeAdv
          ? _self.hasMergeAdv
          : hasMergeAdv // ignore: cast_nullable_to_non_nullable
              as bool,
      hasTradingCurve: null == hasTradingCurve
          ? _self.hasTradingCurve
          : hasTradingCurve // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingPairs: null == hasLoadingPairs
          ? _self.hasLoadingPairs
          : hasLoadingPairs // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingFavorites: null == hasLoadingFavorites
          ? _self.hasLoadingFavorites
          : hasLoadingFavorites // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingNewListings: null == hasLoadingNewListings
          ? _self.hasLoadingNewListings
          : hasLoadingNewListings // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingMemes: null == hasLoadingMemes
          ? _self.hasLoadingMemes
          : hasLoadingMemes // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInnovations: null == hasLoadingInnovations
          ? _self.hasLoadingInnovations
          : hasLoadingInnovations // ignore: cast_nullable_to_non_nullable
              as bool,
      isDontShowAgain: null == isDontShowAgain
          ? _self.isDontShowAgain
          : isDontShowAgain // ignore: cast_nullable_to_non_nullable
              as bool,
      poolPairs: null == poolPairs
          ? _self.poolPairs
          : poolPairs // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      favorites: null == favorites
          ? _self.favorites
          : favorites // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      newListings: null == newListings
          ? _self.newListings
          : newListings // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      memes: null == memes
          ? _self.memes
          : memes // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      innovations: null == innovations
          ? _self.innovations
          : innovations // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      homePairs: null == homePairs
          ? _self.homePairs
          : homePairs // ignore: cast_nullable_to_non_nullable
              as List<HomePairsItem>,
      notices: null == notices
          ? _self.notices
          : notices // ignore: cast_nullable_to_non_nullable
              as NoticesInfo,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticesInfoCopyWith<$Res> get notices {
    return $NoticesInfoCopyWith<$Res>(_self.notices, (value) {
      return _then(_self.copyWith(notices: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DiscoverState].
extension DiscoverStatePatterns on DiscoverState {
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
    TResult Function(_DiscoverState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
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
    TResult Function(_DiscoverState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState():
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
    TResult? Function(_DiscoverState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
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
    TResult Function(
            bool hasHiddenAmounted,
            bool hasHiddenAdv,
            bool hasMergeAdv,
            bool hasTradingCurve,
            bool hasLoadingPairs,
            bool hasLoadingFavorites,
            bool hasLoadingNewListings,
            bool hasLoadingMemes,
            bool hasLoadingInnovations,
            bool isDontShowAgain,
            List<PairListItem> poolPairs,
            List<PairListItem> favorites,
            List<PairListItem> newListings,
            List<PairListItem> memes,
            List<PairListItem> innovations,
            List<HomePairsItem> homePairs,
            NoticesInfo notices,
            String? message)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
        return $default(
            _that.hasHiddenAmounted,
            _that.hasHiddenAdv,
            _that.hasMergeAdv,
            _that.hasTradingCurve,
            _that.hasLoadingPairs,
            _that.hasLoadingFavorites,
            _that.hasLoadingNewListings,
            _that.hasLoadingMemes,
            _that.hasLoadingInnovations,
            _that.isDontShowAgain,
            _that.poolPairs,
            _that.favorites,
            _that.newListings,
            _that.memes,
            _that.innovations,
            _that.homePairs,
            _that.notices,
            _that.message);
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
    TResult Function(
            bool hasHiddenAmounted,
            bool hasHiddenAdv,
            bool hasMergeAdv,
            bool hasTradingCurve,
            bool hasLoadingPairs,
            bool hasLoadingFavorites,
            bool hasLoadingNewListings,
            bool hasLoadingMemes,
            bool hasLoadingInnovations,
            bool isDontShowAgain,
            List<PairListItem> poolPairs,
            List<PairListItem> favorites,
            List<PairListItem> newListings,
            List<PairListItem> memes,
            List<PairListItem> innovations,
            List<HomePairsItem> homePairs,
            NoticesInfo notices,
            String? message)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState():
        return $default(
            _that.hasHiddenAmounted,
            _that.hasHiddenAdv,
            _that.hasMergeAdv,
            _that.hasTradingCurve,
            _that.hasLoadingPairs,
            _that.hasLoadingFavorites,
            _that.hasLoadingNewListings,
            _that.hasLoadingMemes,
            _that.hasLoadingInnovations,
            _that.isDontShowAgain,
            _that.poolPairs,
            _that.favorites,
            _that.newListings,
            _that.memes,
            _that.innovations,
            _that.homePairs,
            _that.notices,
            _that.message);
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
    TResult? Function(
            bool hasHiddenAmounted,
            bool hasHiddenAdv,
            bool hasMergeAdv,
            bool hasTradingCurve,
            bool hasLoadingPairs,
            bool hasLoadingFavorites,
            bool hasLoadingNewListings,
            bool hasLoadingMemes,
            bool hasLoadingInnovations,
            bool isDontShowAgain,
            List<PairListItem> poolPairs,
            List<PairListItem> favorites,
            List<PairListItem> newListings,
            List<PairListItem> memes,
            List<PairListItem> innovations,
            List<HomePairsItem> homePairs,
            NoticesInfo notices,
            String? message)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
        return $default(
            _that.hasHiddenAmounted,
            _that.hasHiddenAdv,
            _that.hasMergeAdv,
            _that.hasTradingCurve,
            _that.hasLoadingPairs,
            _that.hasLoadingFavorites,
            _that.hasLoadingNewListings,
            _that.hasLoadingMemes,
            _that.hasLoadingInnovations,
            _that.isDontShowAgain,
            _that.poolPairs,
            _that.favorites,
            _that.newListings,
            _that.memes,
            _that.innovations,
            _that.homePairs,
            _that.notices,
            _that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscoverState implements DiscoverState {
  const _DiscoverState(
      {this.hasHiddenAmounted = false,
      this.hasHiddenAdv = true,
      this.hasMergeAdv = true,
      this.hasTradingCurve = true,
      this.hasLoadingPairs = true,
      this.hasLoadingFavorites = true,
      this.hasLoadingNewListings = true,
      this.hasLoadingMemes = true,
      this.hasLoadingInnovations = true,
      this.isDontShowAgain = false,
      final List<PairListItem> poolPairs = const [],
      final List<PairListItem> favorites = const [],
      final List<PairListItem> newListings = const [],
      final List<PairListItem> memes = const [],
      final List<PairListItem> innovations = const [],
      final List<HomePairsItem> homePairs = const [],
      this.notices = const NoticesInfo(),
      this.message = null})
      : _poolPairs = poolPairs,
        _favorites = favorites,
        _newListings = newListings,
        _memes = memes,
        _innovations = innovations,
        _homePairs = homePairs;

  @override
  @JsonKey()
  final bool hasHiddenAmounted;
  @override
  @JsonKey()
  final bool hasHiddenAdv;
  @override
  @JsonKey()
  final bool hasMergeAdv;
  @override
  @JsonKey()
  final bool hasTradingCurve;
  @override
  @JsonKey()
  final bool hasLoadingPairs;
  @override
  @JsonKey()
  final bool hasLoadingFavorites;
  @override
  @JsonKey()
  final bool hasLoadingNewListings;
  @override
  @JsonKey()
  final bool hasLoadingMemes;
  @override
  @JsonKey()
  final bool hasLoadingInnovations;
  @override
  @JsonKey()
  final bool isDontShowAgain;
  final List<PairListItem> _poolPairs;
  @override
  @JsonKey()
  List<PairListItem> get poolPairs {
    if (_poolPairs is EqualUnmodifiableListView) return _poolPairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_poolPairs);
  }

  final List<PairListItem> _favorites;
  @override
  @JsonKey()
  List<PairListItem> get favorites {
    if (_favorites is EqualUnmodifiableListView) return _favorites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favorites);
  }

  final List<PairListItem> _newListings;
  @override
  @JsonKey()
  List<PairListItem> get newListings {
    if (_newListings is EqualUnmodifiableListView) return _newListings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newListings);
  }

  final List<PairListItem> _memes;
  @override
  @JsonKey()
  List<PairListItem> get memes {
    if (_memes is EqualUnmodifiableListView) return _memes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memes);
  }

  final List<PairListItem> _innovations;
  @override
  @JsonKey()
  List<PairListItem> get innovations {
    if (_innovations is EqualUnmodifiableListView) return _innovations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_innovations);
  }

  final List<HomePairsItem> _homePairs;
  @override
  @JsonKey()
  List<HomePairsItem> get homePairs {
    if (_homePairs is EqualUnmodifiableListView) return _homePairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_homePairs);
  }

  @override
  @JsonKey()
  final NoticesInfo notices;
  @override
  @JsonKey()
  final String? message;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscoverStateCopyWith<_DiscoverState> get copyWith =>
      __$DiscoverStateCopyWithImpl<_DiscoverState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscoverState &&
            (identical(other.hasHiddenAmounted, hasHiddenAmounted) ||
                other.hasHiddenAmounted == hasHiddenAmounted) &&
            (identical(other.hasHiddenAdv, hasHiddenAdv) ||
                other.hasHiddenAdv == hasHiddenAdv) &&
            (identical(other.hasMergeAdv, hasMergeAdv) ||
                other.hasMergeAdv == hasMergeAdv) &&
            (identical(other.hasTradingCurve, hasTradingCurve) ||
                other.hasTradingCurve == hasTradingCurve) &&
            (identical(other.hasLoadingPairs, hasLoadingPairs) ||
                other.hasLoadingPairs == hasLoadingPairs) &&
            (identical(other.hasLoadingFavorites, hasLoadingFavorites) ||
                other.hasLoadingFavorites == hasLoadingFavorites) &&
            (identical(other.hasLoadingNewListings, hasLoadingNewListings) ||
                other.hasLoadingNewListings == hasLoadingNewListings) &&
            (identical(other.hasLoadingMemes, hasLoadingMemes) ||
                other.hasLoadingMemes == hasLoadingMemes) &&
            (identical(other.hasLoadingInnovations, hasLoadingInnovations) ||
                other.hasLoadingInnovations == hasLoadingInnovations) &&
            (identical(other.isDontShowAgain, isDontShowAgain) ||
                other.isDontShowAgain == isDontShowAgain) &&
            const DeepCollectionEquality()
                .equals(other._poolPairs, _poolPairs) &&
            const DeepCollectionEquality()
                .equals(other._favorites, _favorites) &&
            const DeepCollectionEquality()
                .equals(other._newListings, _newListings) &&
            const DeepCollectionEquality().equals(other._memes, _memes) &&
            const DeepCollectionEquality()
                .equals(other._innovations, _innovations) &&
            const DeepCollectionEquality()
                .equals(other._homePairs, _homePairs) &&
            (identical(other.notices, notices) || other.notices == notices) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasHiddenAmounted,
      hasHiddenAdv,
      hasMergeAdv,
      hasTradingCurve,
      hasLoadingPairs,
      hasLoadingFavorites,
      hasLoadingNewListings,
      hasLoadingMemes,
      hasLoadingInnovations,
      isDontShowAgain,
      const DeepCollectionEquality().hash(_poolPairs),
      const DeepCollectionEquality().hash(_favorites),
      const DeepCollectionEquality().hash(_newListings),
      const DeepCollectionEquality().hash(_memes),
      const DeepCollectionEquality().hash(_innovations),
      const DeepCollectionEquality().hash(_homePairs),
      notices,
      message);

  @override
  String toString() {
    return 'DiscoverState(hasHiddenAmounted: $hasHiddenAmounted, hasHiddenAdv: $hasHiddenAdv, hasMergeAdv: $hasMergeAdv, hasTradingCurve: $hasTradingCurve, hasLoadingPairs: $hasLoadingPairs, hasLoadingFavorites: $hasLoadingFavorites, hasLoadingNewListings: $hasLoadingNewListings, hasLoadingMemes: $hasLoadingMemes, hasLoadingInnovations: $hasLoadingInnovations, isDontShowAgain: $isDontShowAgain, poolPairs: $poolPairs, favorites: $favorites, newListings: $newListings, memes: $memes, innovations: $innovations, homePairs: $homePairs, notices: $notices, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$DiscoverStateCopyWith<$Res>
    implements $DiscoverStateCopyWith<$Res> {
  factory _$DiscoverStateCopyWith(
          _DiscoverState value, $Res Function(_DiscoverState) _then) =
      __$DiscoverStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool hasHiddenAmounted,
      bool hasHiddenAdv,
      bool hasMergeAdv,
      bool hasTradingCurve,
      bool hasLoadingPairs,
      bool hasLoadingFavorites,
      bool hasLoadingNewListings,
      bool hasLoadingMemes,
      bool hasLoadingInnovations,
      bool isDontShowAgain,
      List<PairListItem> poolPairs,
      List<PairListItem> favorites,
      List<PairListItem> newListings,
      List<PairListItem> memes,
      List<PairListItem> innovations,
      List<HomePairsItem> homePairs,
      NoticesInfo notices,
      String? message});

  @override
  $NoticesInfoCopyWith<$Res> get notices;
}

/// @nodoc
class __$DiscoverStateCopyWithImpl<$Res>
    implements _$DiscoverStateCopyWith<$Res> {
  __$DiscoverStateCopyWithImpl(this._self, this._then);

  final _DiscoverState _self;
  final $Res Function(_DiscoverState) _then;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? hasHiddenAmounted = null,
    Object? hasHiddenAdv = null,
    Object? hasMergeAdv = null,
    Object? hasTradingCurve = null,
    Object? hasLoadingPairs = null,
    Object? hasLoadingFavorites = null,
    Object? hasLoadingNewListings = null,
    Object? hasLoadingMemes = null,
    Object? hasLoadingInnovations = null,
    Object? isDontShowAgain = null,
    Object? poolPairs = null,
    Object? favorites = null,
    Object? newListings = null,
    Object? memes = null,
    Object? innovations = null,
    Object? homePairs = null,
    Object? notices = null,
    Object? message = freezed,
  }) {
    return _then(_DiscoverState(
      hasHiddenAmounted: null == hasHiddenAmounted
          ? _self.hasHiddenAmounted
          : hasHiddenAmounted // ignore: cast_nullable_to_non_nullable
              as bool,
      hasHiddenAdv: null == hasHiddenAdv
          ? _self.hasHiddenAdv
          : hasHiddenAdv // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMergeAdv: null == hasMergeAdv
          ? _self.hasMergeAdv
          : hasMergeAdv // ignore: cast_nullable_to_non_nullable
              as bool,
      hasTradingCurve: null == hasTradingCurve
          ? _self.hasTradingCurve
          : hasTradingCurve // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingPairs: null == hasLoadingPairs
          ? _self.hasLoadingPairs
          : hasLoadingPairs // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingFavorites: null == hasLoadingFavorites
          ? _self.hasLoadingFavorites
          : hasLoadingFavorites // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingNewListings: null == hasLoadingNewListings
          ? _self.hasLoadingNewListings
          : hasLoadingNewListings // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingMemes: null == hasLoadingMemes
          ? _self.hasLoadingMemes
          : hasLoadingMemes // ignore: cast_nullable_to_non_nullable
              as bool,
      hasLoadingInnovations: null == hasLoadingInnovations
          ? _self.hasLoadingInnovations
          : hasLoadingInnovations // ignore: cast_nullable_to_non_nullable
              as bool,
      isDontShowAgain: null == isDontShowAgain
          ? _self.isDontShowAgain
          : isDontShowAgain // ignore: cast_nullable_to_non_nullable
              as bool,
      poolPairs: null == poolPairs
          ? _self._poolPairs
          : poolPairs // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      favorites: null == favorites
          ? _self._favorites
          : favorites // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      newListings: null == newListings
          ? _self._newListings
          : newListings // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      memes: null == memes
          ? _self._memes
          : memes // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      innovations: null == innovations
          ? _self._innovations
          : innovations // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
      homePairs: null == homePairs
          ? _self._homePairs
          : homePairs // ignore: cast_nullable_to_non_nullable
              as List<HomePairsItem>,
      notices: null == notices
          ? _self.notices
          : notices // ignore: cast_nullable_to_non_nullable
              as NoticesInfo,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticesInfoCopyWith<$Res> get notices {
    return $NoticesInfoCopyWith<$Res>(_self.notices, (value) {
      return _then(_self.copyWith(notices: value));
    });
  }
}

// dart format on
