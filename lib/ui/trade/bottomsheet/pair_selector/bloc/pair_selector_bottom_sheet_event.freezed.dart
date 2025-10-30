// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pair_selector_bottom_sheet_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PairSelectorBottomSheetEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairSelectorBottomSheetEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PairSelectorBottomSheetEvent()';
  }
}

/// @nodoc
class $PairSelectorBottomSheetEventCopyWith<$Res> {
  $PairSelectorBottomSheetEventCopyWith(PairSelectorBottomSheetEvent _,
      $Res Function(PairSelectorBottomSheetEvent) __);
}

/// Adds pattern-matching-related methods to [PairSelectorBottomSheetEvent].
extension PairSelectorBottomSheetEventPatterns on PairSelectorBottomSheetEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initialized value)? initialized,
    TResult Function(PairsUpdated value)? pairsUpdated,
    TResult Function(SearchTermChanged value)? searchTermChanged,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialized() when initialized != null:
        return initialized(_that);
      case PairsUpdated() when pairsUpdated != null:
        return pairsUpdated(_that);
      case SearchTermChanged() when searchTermChanged != null:
        return searchTermChanged(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(Initialized value) initialized,
    required TResult Function(PairsUpdated value) pairsUpdated,
    required TResult Function(SearchTermChanged value) searchTermChanged,
  }) {
    final _that = this;
    switch (_that) {
      case Initialized():
        return initialized(_that);
      case PairsUpdated():
        return pairsUpdated(_that);
      case SearchTermChanged():
        return searchTermChanged(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initialized value)? initialized,
    TResult? Function(PairsUpdated value)? pairsUpdated,
    TResult? Function(SearchTermChanged value)? searchTermChanged,
  }) {
    final _that = this;
    switch (_that) {
      case Initialized() when initialized != null:
        return initialized(_that);
      case PairsUpdated() when pairsUpdated != null:
        return pairsUpdated(_that);
      case SearchTermChanged() when searchTermChanged != null:
        return searchTermChanged(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialized,
    TResult Function(List<PairListItem> pairs)? pairsUpdated,
    TResult Function(String searchTerm)? searchTermChanged,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialized() when initialized != null:
        return initialized();
      case PairsUpdated() when pairsUpdated != null:
        return pairsUpdated(_that.pairs);
      case SearchTermChanged() when searchTermChanged != null:
        return searchTermChanged(_that.searchTerm);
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
  TResult when<TResult extends Object?>({
    required TResult Function() initialized,
    required TResult Function(List<PairListItem> pairs) pairsUpdated,
    required TResult Function(String searchTerm) searchTermChanged,
  }) {
    final _that = this;
    switch (_that) {
      case Initialized():
        return initialized();
      case PairsUpdated():
        return pairsUpdated(_that.pairs);
      case SearchTermChanged():
        return searchTermChanged(_that.searchTerm);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialized,
    TResult? Function(List<PairListItem> pairs)? pairsUpdated,
    TResult? Function(String searchTerm)? searchTermChanged,
  }) {
    final _that = this;
    switch (_that) {
      case Initialized() when initialized != null:
        return initialized();
      case PairsUpdated() when pairsUpdated != null:
        return pairsUpdated(_that.pairs);
      case SearchTermChanged() when searchTermChanged != null:
        return searchTermChanged(_that.searchTerm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialized implements PairSelectorBottomSheetEvent {
  const Initialized();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialized);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PairSelectorBottomSheetEvent.initialized()';
  }
}

/// @nodoc

class PairsUpdated implements PairSelectorBottomSheetEvent {
  const PairsUpdated(final List<PairListItem> pairs) : _pairs = pairs;

  final List<PairListItem> _pairs;
  List<PairListItem> get pairs {
    if (_pairs is EqualUnmodifiableListView) return _pairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairs);
  }

  /// Create a copy of PairSelectorBottomSheetEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PairsUpdatedCopyWith<PairsUpdated> get copyWith =>
      _$PairsUpdatedCopyWithImpl<PairsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairsUpdated &&
            const DeepCollectionEquality().equals(other._pairs, _pairs));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_pairs));

  @override
  String toString() {
    return 'PairSelectorBottomSheetEvent.pairsUpdated(pairs: $pairs)';
  }
}

/// @nodoc
abstract mixin class $PairsUpdatedCopyWith<$Res>
    implements $PairSelectorBottomSheetEventCopyWith<$Res> {
  factory $PairsUpdatedCopyWith(
          PairsUpdated value, $Res Function(PairsUpdated) _then) =
      _$PairsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> pairs});
}

/// @nodoc
class _$PairsUpdatedCopyWithImpl<$Res> implements $PairsUpdatedCopyWith<$Res> {
  _$PairsUpdatedCopyWithImpl(this._self, this._then);

  final PairsUpdated _self;
  final $Res Function(PairsUpdated) _then;

  /// Create a copy of PairSelectorBottomSheetEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairs = null,
  }) {
    return _then(PairsUpdated(
      null == pairs
          ? _self._pairs
          : pairs // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class SearchTermChanged implements PairSelectorBottomSheetEvent {
  const SearchTermChanged(this.searchTerm);

  final String searchTerm;

  /// Create a copy of PairSelectorBottomSheetEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchTermChangedCopyWith<SearchTermChanged> get copyWith =>
      _$SearchTermChangedCopyWithImpl<SearchTermChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchTermChanged &&
            (identical(other.searchTerm, searchTerm) ||
                other.searchTerm == searchTerm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, searchTerm);

  @override
  String toString() {
    return 'PairSelectorBottomSheetEvent.searchTermChanged(searchTerm: $searchTerm)';
  }
}

/// @nodoc
abstract mixin class $SearchTermChangedCopyWith<$Res>
    implements $PairSelectorBottomSheetEventCopyWith<$Res> {
  factory $SearchTermChangedCopyWith(
          SearchTermChanged value, $Res Function(SearchTermChanged) _then) =
      _$SearchTermChangedCopyWithImpl;
  @useResult
  $Res call({String searchTerm});
}

/// @nodoc
class _$SearchTermChangedCopyWithImpl<$Res>
    implements $SearchTermChangedCopyWith<$Res> {
  _$SearchTermChangedCopyWithImpl(this._self, this._then);

  final SearchTermChanged _self;
  final $Res Function(SearchTermChanged) _then;

  /// Create a copy of PairSelectorBottomSheetEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? searchTerm = null,
  }) {
    return _then(SearchTermChanged(
      null == searchTerm
          ? _self.searchTerm
          : searchTerm // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
