// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileSearchState {
  TransferActionType get type;
  bool get hasEdit;
  List<String> get historys;
  List<PublicCoinItem> get trending;
  List<PublicCoinItem> get resultsOfTrending;
  List<UserAssetsItem> get userAssets;
  List<UserAssetsItem> get resultsOfUserAssets;

  /// Create a copy of ProfileSearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileSearchStateCopyWith<ProfileSearchState> get copyWith =>
      _$ProfileSearchStateCopyWithImpl<ProfileSearchState>(
          this as ProfileSearchState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileSearchState &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.hasEdit, hasEdit) || other.hasEdit == hasEdit) &&
            const DeepCollectionEquality().equals(other.historys, historys) &&
            const DeepCollectionEquality().equals(other.trending, trending) &&
            const DeepCollectionEquality()
                .equals(other.resultsOfTrending, resultsOfTrending) &&
            const DeepCollectionEquality()
                .equals(other.userAssets, userAssets) &&
            const DeepCollectionEquality()
                .equals(other.resultsOfUserAssets, resultsOfUserAssets));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      hasEdit,
      const DeepCollectionEquality().hash(historys),
      const DeepCollectionEquality().hash(trending),
      const DeepCollectionEquality().hash(resultsOfTrending),
      const DeepCollectionEquality().hash(userAssets),
      const DeepCollectionEquality().hash(resultsOfUserAssets));

  @override
  String toString() {
    return 'ProfileSearchState(type: $type, hasEdit: $hasEdit, historys: $historys, trending: $trending, resultsOfTrending: $resultsOfTrending, userAssets: $userAssets, resultsOfUserAssets: $resultsOfUserAssets)';
  }
}

/// @nodoc
abstract mixin class $ProfileSearchStateCopyWith<$Res> {
  factory $ProfileSearchStateCopyWith(
          ProfileSearchState value, $Res Function(ProfileSearchState) _then) =
      _$ProfileSearchStateCopyWithImpl;
  @useResult
  $Res call(
      {TransferActionType type,
      bool hasEdit,
      List<String> historys,
      List<PublicCoinItem> trending,
      List<PublicCoinItem> resultsOfTrending,
      List<UserAssetsItem> userAssets,
      List<UserAssetsItem> resultsOfUserAssets});
}

/// @nodoc
class _$ProfileSearchStateCopyWithImpl<$Res>
    implements $ProfileSearchStateCopyWith<$Res> {
  _$ProfileSearchStateCopyWithImpl(this._self, this._then);

  final ProfileSearchState _self;
  final $Res Function(ProfileSearchState) _then;

  /// Create a copy of ProfileSearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? hasEdit = null,
    Object? historys = null,
    Object? trending = null,
    Object? resultsOfTrending = null,
    Object? userAssets = null,
    Object? resultsOfUserAssets = null,
  }) {
    return _then(_self.copyWith(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransferActionType,
      hasEdit: null == hasEdit
          ? _self.hasEdit
          : hasEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      historys: null == historys
          ? _self.historys
          : historys // ignore: cast_nullable_to_non_nullable
              as List<String>,
      trending: null == trending
          ? _self.trending
          : trending // ignore: cast_nullable_to_non_nullable
              as List<PublicCoinItem>,
      resultsOfTrending: null == resultsOfTrending
          ? _self.resultsOfTrending
          : resultsOfTrending // ignore: cast_nullable_to_non_nullable
              as List<PublicCoinItem>,
      userAssets: null == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>,
      resultsOfUserAssets: null == resultsOfUserAssets
          ? _self.resultsOfUserAssets
          : resultsOfUserAssets // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProfileSearchState].
extension ProfileSearchStatePatterns on ProfileSearchState {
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
    TResult Function(_ProfileSearchState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState() when $default != null:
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
    TResult Function(_ProfileSearchState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState():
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
    TResult? Function(_ProfileSearchState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState() when $default != null:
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
            TransferActionType type,
            bool hasEdit,
            List<String> historys,
            List<PublicCoinItem> trending,
            List<PublicCoinItem> resultsOfTrending,
            List<UserAssetsItem> userAssets,
            List<UserAssetsItem> resultsOfUserAssets)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState() when $default != null:
        return $default(
            _that.type,
            _that.hasEdit,
            _that.historys,
            _that.trending,
            _that.resultsOfTrending,
            _that.userAssets,
            _that.resultsOfUserAssets);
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
            TransferActionType type,
            bool hasEdit,
            List<String> historys,
            List<PublicCoinItem> trending,
            List<PublicCoinItem> resultsOfTrending,
            List<UserAssetsItem> userAssets,
            List<UserAssetsItem> resultsOfUserAssets)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState():
        return $default(
            _that.type,
            _that.hasEdit,
            _that.historys,
            _that.trending,
            _that.resultsOfTrending,
            _that.userAssets,
            _that.resultsOfUserAssets);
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
            TransferActionType type,
            bool hasEdit,
            List<String> historys,
            List<PublicCoinItem> trending,
            List<PublicCoinItem> resultsOfTrending,
            List<UserAssetsItem> userAssets,
            List<UserAssetsItem> resultsOfUserAssets)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProfileSearchState() when $default != null:
        return $default(
            _that.type,
            _that.hasEdit,
            _that.historys,
            _that.trending,
            _that.resultsOfTrending,
            _that.userAssets,
            _that.resultsOfUserAssets);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProfileSearchState implements ProfileSearchState {
  const _ProfileSearchState(
      {this.type = TransferActionType.deposit,
      this.hasEdit = false,
      final List<String> historys = const [],
      final List<PublicCoinItem> trending = const [],
      final List<PublicCoinItem> resultsOfTrending = const [],
      final List<UserAssetsItem> userAssets = const [],
      final List<UserAssetsItem> resultsOfUserAssets = const []})
      : _historys = historys,
        _trending = trending,
        _resultsOfTrending = resultsOfTrending,
        _userAssets = userAssets,
        _resultsOfUserAssets = resultsOfUserAssets;

  @override
  @JsonKey()
  final TransferActionType type;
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

  final List<PublicCoinItem> _trending;
  @override
  @JsonKey()
  List<PublicCoinItem> get trending {
    if (_trending is EqualUnmodifiableListView) return _trending;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trending);
  }

  final List<PublicCoinItem> _resultsOfTrending;
  @override
  @JsonKey()
  List<PublicCoinItem> get resultsOfTrending {
    if (_resultsOfTrending is EqualUnmodifiableListView)
      return _resultsOfTrending;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_resultsOfTrending);
  }

  final List<UserAssetsItem> _userAssets;
  @override
  @JsonKey()
  List<UserAssetsItem> get userAssets {
    if (_userAssets is EqualUnmodifiableListView) return _userAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_userAssets);
  }

  final List<UserAssetsItem> _resultsOfUserAssets;
  @override
  @JsonKey()
  List<UserAssetsItem> get resultsOfUserAssets {
    if (_resultsOfUserAssets is EqualUnmodifiableListView)
      return _resultsOfUserAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_resultsOfUserAssets);
  }

  /// Create a copy of ProfileSearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileSearchStateCopyWith<_ProfileSearchState> get copyWith =>
      __$ProfileSearchStateCopyWithImpl<_ProfileSearchState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileSearchState &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.hasEdit, hasEdit) || other.hasEdit == hasEdit) &&
            const DeepCollectionEquality().equals(other._historys, _historys) &&
            const DeepCollectionEquality().equals(other._trending, _trending) &&
            const DeepCollectionEquality()
                .equals(other._resultsOfTrending, _resultsOfTrending) &&
            const DeepCollectionEquality()
                .equals(other._userAssets, _userAssets) &&
            const DeepCollectionEquality()
                .equals(other._resultsOfUserAssets, _resultsOfUserAssets));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      hasEdit,
      const DeepCollectionEquality().hash(_historys),
      const DeepCollectionEquality().hash(_trending),
      const DeepCollectionEquality().hash(_resultsOfTrending),
      const DeepCollectionEquality().hash(_userAssets),
      const DeepCollectionEquality().hash(_resultsOfUserAssets));

  @override
  String toString() {
    return 'ProfileSearchState(type: $type, hasEdit: $hasEdit, historys: $historys, trending: $trending, resultsOfTrending: $resultsOfTrending, userAssets: $userAssets, resultsOfUserAssets: $resultsOfUserAssets)';
  }
}

/// @nodoc
abstract mixin class _$ProfileSearchStateCopyWith<$Res>
    implements $ProfileSearchStateCopyWith<$Res> {
  factory _$ProfileSearchStateCopyWith(
          _ProfileSearchState value, $Res Function(_ProfileSearchState) _then) =
      __$ProfileSearchStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {TransferActionType type,
      bool hasEdit,
      List<String> historys,
      List<PublicCoinItem> trending,
      List<PublicCoinItem> resultsOfTrending,
      List<UserAssetsItem> userAssets,
      List<UserAssetsItem> resultsOfUserAssets});
}

/// @nodoc
class __$ProfileSearchStateCopyWithImpl<$Res>
    implements _$ProfileSearchStateCopyWith<$Res> {
  __$ProfileSearchStateCopyWithImpl(this._self, this._then);

  final _ProfileSearchState _self;
  final $Res Function(_ProfileSearchState) _then;

  /// Create a copy of ProfileSearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? hasEdit = null,
    Object? historys = null,
    Object? trending = null,
    Object? resultsOfTrending = null,
    Object? userAssets = null,
    Object? resultsOfUserAssets = null,
  }) {
    return _then(_ProfileSearchState(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransferActionType,
      hasEdit: null == hasEdit
          ? _self.hasEdit
          : hasEdit // ignore: cast_nullable_to_non_nullable
              as bool,
      historys: null == historys
          ? _self._historys
          : historys // ignore: cast_nullable_to_non_nullable
              as List<String>,
      trending: null == trending
          ? _self._trending
          : trending // ignore: cast_nullable_to_non_nullable
              as List<PublicCoinItem>,
      resultsOfTrending: null == resultsOfTrending
          ? _self._resultsOfTrending
          : resultsOfTrending // ignore: cast_nullable_to_non_nullable
              as List<PublicCoinItem>,
      userAssets: null == userAssets
          ? _self._userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>,
      resultsOfUserAssets: null == resultsOfUserAssets
          ? _self._resultsOfUserAssets
          : resultsOfUserAssets // ignore: cast_nullable_to_non_nullable
              as List<UserAssetsItem>,
    ));
  }
}

// dart format on
