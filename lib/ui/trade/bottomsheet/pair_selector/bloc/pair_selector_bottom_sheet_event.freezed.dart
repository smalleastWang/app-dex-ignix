// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
