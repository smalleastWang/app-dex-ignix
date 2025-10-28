// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DiscoverEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent()';
  }
}

/// @nodoc
class $DiscoverEventCopyWith<$Res> {
  $DiscoverEventCopyWith(DiscoverEvent _, $Res Function(DiscoverEvent) __);
}

/// @nodoc

class Initialize implements DiscoverEvent {
  const Initialize();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initialize);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.initialize()';
  }
}

/// @nodoc

class AuthSwitchAmount implements DiscoverEvent {
  const AuthSwitchAmount();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AuthSwitchAmount);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.authSwitchAmount()';
  }
}

/// @nodoc

class HiddenAdv implements DiscoverEvent {
  const HiddenAdv({this.isHidden});

  final bool? isHidden;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HiddenAdvCopyWith<HiddenAdv> get copyWith =>
      _$HiddenAdvCopyWithImpl<HiddenAdv>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HiddenAdv &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isHidden);

  @override
  String toString() {
    return 'DiscoverEvent.hiddenAdv(isHidden: $isHidden)';
  }
}

/// @nodoc
abstract mixin class $HiddenAdvCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $HiddenAdvCopyWith(HiddenAdv value, $Res Function(HiddenAdv) _then) =
      _$HiddenAdvCopyWithImpl;
  @useResult
  $Res call({bool? isHidden});
}

/// @nodoc
class _$HiddenAdvCopyWithImpl<$Res> implements $HiddenAdvCopyWith<$Res> {
  _$HiddenAdvCopyWithImpl(this._self, this._then);

  final HiddenAdv _self;
  final $Res Function(HiddenAdv) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isHidden = freezed,
  }) {
    return _then(HiddenAdv(
      isHidden: freezed == isHidden
          ? _self.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class MergeAdv implements DiscoverEvent {
  const MergeAdv({this.isMerge});

  final bool? isMerge;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MergeAdvCopyWith<MergeAdv> get copyWith =>
      _$MergeAdvCopyWithImpl<MergeAdv>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MergeAdv &&
            (identical(other.isMerge, isMerge) || other.isMerge == isMerge));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isMerge);

  @override
  String toString() {
    return 'DiscoverEvent.mergeAdv(isMerge: $isMerge)';
  }
}

/// @nodoc
abstract mixin class $MergeAdvCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $MergeAdvCopyWith(MergeAdv value, $Res Function(MergeAdv) _then) =
      _$MergeAdvCopyWithImpl;
  @useResult
  $Res call({bool? isMerge});
}

/// @nodoc
class _$MergeAdvCopyWithImpl<$Res> implements $MergeAdvCopyWith<$Res> {
  _$MergeAdvCopyWithImpl(this._self, this._then);

  final MergeAdv _self;
  final $Res Function(MergeAdv) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isMerge = freezed,
  }) {
    return _then(MergeAdv(
      isMerge: freezed == isMerge
          ? _self.isMerge
          : isMerge // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class HiddenTradingCurve implements DiscoverEvent {
  const HiddenTradingCurve({this.isTradingCurve});

  final bool? isTradingCurve;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HiddenTradingCurveCopyWith<HiddenTradingCurve> get copyWith =>
      _$HiddenTradingCurveCopyWithImpl<HiddenTradingCurve>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HiddenTradingCurve &&
            (identical(other.isTradingCurve, isTradingCurve) ||
                other.isTradingCurve == isTradingCurve));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isTradingCurve);

  @override
  String toString() {
    return 'DiscoverEvent.hiddenTradingCurve(isTradingCurve: $isTradingCurve)';
  }
}

/// @nodoc
abstract mixin class $HiddenTradingCurveCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $HiddenTradingCurveCopyWith(
          HiddenTradingCurve value, $Res Function(HiddenTradingCurve) _then) =
      _$HiddenTradingCurveCopyWithImpl;
  @useResult
  $Res call({bool? isTradingCurve});
}

/// @nodoc
class _$HiddenTradingCurveCopyWithImpl<$Res>
    implements $HiddenTradingCurveCopyWith<$Res> {
  _$HiddenTradingCurveCopyWithImpl(this._self, this._then);

  final HiddenTradingCurve _self;
  final $Res Function(HiddenTradingCurve) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isTradingCurve = freezed,
  }) {
    return _then(HiddenTradingCurve(
      isTradingCurve: freezed == isTradingCurve
          ? _self.isTradingCurve
          : isTradingCurve // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class InnovationConfirmAlert implements DiscoverEvent {
  const InnovationConfirmAlert(this.isDontShowAgain);

  final bool isDontShowAgain;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InnovationConfirmAlertCopyWith<InnovationConfirmAlert> get copyWith =>
      _$InnovationConfirmAlertCopyWithImpl<InnovationConfirmAlert>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InnovationConfirmAlert &&
            (identical(other.isDontShowAgain, isDontShowAgain) ||
                other.isDontShowAgain == isDontShowAgain));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isDontShowAgain);

  @override
  String toString() {
    return 'DiscoverEvent.innovationConfirmAlert(isDontShowAgain: $isDontShowAgain)';
  }
}

/// @nodoc
abstract mixin class $InnovationConfirmAlertCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $InnovationConfirmAlertCopyWith(InnovationConfirmAlert value,
          $Res Function(InnovationConfirmAlert) _then) =
      _$InnovationConfirmAlertCopyWithImpl;
  @useResult
  $Res call({bool isDontShowAgain});
}

/// @nodoc
class _$InnovationConfirmAlertCopyWithImpl<$Res>
    implements $InnovationConfirmAlertCopyWith<$Res> {
  _$InnovationConfirmAlertCopyWithImpl(this._self, this._then);

  final InnovationConfirmAlert _self;
  final $Res Function(InnovationConfirmAlert) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isDontShowAgain = null,
  }) {
    return _then(InnovationConfirmAlert(
      null == isDontShowAgain
          ? _self.isDontShowAgain
          : isDontShowAgain // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class PairsUpdated implements DiscoverEvent {
  const PairsUpdated(final List<PairListItem> pairs) : _pairs = pairs;

  final List<PairListItem> _pairs;
  List<PairListItem> get pairs {
    if (_pairs is EqualUnmodifiableListView) return _pairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairs);
  }

  /// Create a copy of DiscoverEvent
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
    return 'DiscoverEvent.pairsUpdated(pairs: $pairs)';
  }
}

/// @nodoc
abstract mixin class $PairsUpdatedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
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

  /// Create a copy of DiscoverEvent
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

class FavoritesUpdated implements DiscoverEvent {
  const FavoritesUpdated(final List<PairListItem> favorites)
      : _favorites = favorites;

  final List<PairListItem> _favorites;
  List<PairListItem> get favorites {
    if (_favorites is EqualUnmodifiableListView) return _favorites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favorites);
  }

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FavoritesUpdatedCopyWith<FavoritesUpdated> get copyWith =>
      _$FavoritesUpdatedCopyWithImpl<FavoritesUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FavoritesUpdated &&
            const DeepCollectionEquality()
                .equals(other._favorites, _favorites));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_favorites));

  @override
  String toString() {
    return 'DiscoverEvent.favoritesUpdated(favorites: $favorites)';
  }
}

/// @nodoc
abstract mixin class $FavoritesUpdatedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $FavoritesUpdatedCopyWith(
          FavoritesUpdated value, $Res Function(FavoritesUpdated) _then) =
      _$FavoritesUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> favorites});
}

/// @nodoc
class _$FavoritesUpdatedCopyWithImpl<$Res>
    implements $FavoritesUpdatedCopyWith<$Res> {
  _$FavoritesUpdatedCopyWithImpl(this._self, this._then);

  final FavoritesUpdated _self;
  final $Res Function(FavoritesUpdated) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? favorites = null,
  }) {
    return _then(FavoritesUpdated(
      null == favorites
          ? _self._favorites
          : favorites // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class NewListingsUpdated implements DiscoverEvent {
  const NewListingsUpdated(final List<PairListItem> newListings)
      : _newListings = newListings;

  final List<PairListItem> _newListings;
  List<PairListItem> get newListings {
    if (_newListings is EqualUnmodifiableListView) return _newListings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newListings);
  }

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NewListingsUpdatedCopyWith<NewListingsUpdated> get copyWith =>
      _$NewListingsUpdatedCopyWithImpl<NewListingsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NewListingsUpdated &&
            const DeepCollectionEquality()
                .equals(other._newListings, _newListings));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_newListings));

  @override
  String toString() {
    return 'DiscoverEvent.newListingsUpdated(newListings: $newListings)';
  }
}

/// @nodoc
abstract mixin class $NewListingsUpdatedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $NewListingsUpdatedCopyWith(
          NewListingsUpdated value, $Res Function(NewListingsUpdated) _then) =
      _$NewListingsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> newListings});
}

/// @nodoc
class _$NewListingsUpdatedCopyWithImpl<$Res>
    implements $NewListingsUpdatedCopyWith<$Res> {
  _$NewListingsUpdatedCopyWithImpl(this._self, this._then);

  final NewListingsUpdated _self;
  final $Res Function(NewListingsUpdated) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? newListings = null,
  }) {
    return _then(NewListingsUpdated(
      null == newListings
          ? _self._newListings
          : newListings // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class MemesUpdated implements DiscoverEvent {
  const MemesUpdated(final List<PairListItem> memes) : _memes = memes;

  final List<PairListItem> _memes;
  List<PairListItem> get memes {
    if (_memes is EqualUnmodifiableListView) return _memes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memes);
  }

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemesUpdatedCopyWith<MemesUpdated> get copyWith =>
      _$MemesUpdatedCopyWithImpl<MemesUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemesUpdated &&
            const DeepCollectionEquality().equals(other._memes, _memes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_memes));

  @override
  String toString() {
    return 'DiscoverEvent.memesUpdated(memes: $memes)';
  }
}

/// @nodoc
abstract mixin class $MemesUpdatedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $MemesUpdatedCopyWith(
          MemesUpdated value, $Res Function(MemesUpdated) _then) =
      _$MemesUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> memes});
}

/// @nodoc
class _$MemesUpdatedCopyWithImpl<$Res> implements $MemesUpdatedCopyWith<$Res> {
  _$MemesUpdatedCopyWithImpl(this._self, this._then);

  final MemesUpdated _self;
  final $Res Function(MemesUpdated) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? memes = null,
  }) {
    return _then(MemesUpdated(
      null == memes
          ? _self._memes
          : memes // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class InnovationsUpdated implements DiscoverEvent {
  const InnovationsUpdated(final List<PairListItem> innovations)
      : _innovations = innovations;

  final List<PairListItem> _innovations;
  List<PairListItem> get innovations {
    if (_innovations is EqualUnmodifiableListView) return _innovations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_innovations);
  }

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InnovationsUpdatedCopyWith<InnovationsUpdated> get copyWith =>
      _$InnovationsUpdatedCopyWithImpl<InnovationsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InnovationsUpdated &&
            const DeepCollectionEquality()
                .equals(other._innovations, _innovations));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_innovations));

  @override
  String toString() {
    return 'DiscoverEvent.innovationsUpdated(innovations: $innovations)';
  }
}

/// @nodoc
abstract mixin class $InnovationsUpdatedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $InnovationsUpdatedCopyWith(
          InnovationsUpdated value, $Res Function(InnovationsUpdated) _then) =
      _$InnovationsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> innovations});
}

/// @nodoc
class _$InnovationsUpdatedCopyWithImpl<$Res>
    implements $InnovationsUpdatedCopyWith<$Res> {
  _$InnovationsUpdatedCopyWithImpl(this._self, this._then);

  final InnovationsUpdated _self;
  final $Res Function(InnovationsUpdated) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? innovations = null,
  }) {
    return _then(InnovationsUpdated(
      null == innovations
          ? _self._innovations
          : innovations // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class ReloadAllPairs implements DiscoverEvent {
  const ReloadAllPairs();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadAllPairs);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.reloadAllPairs()';
  }
}

/// @nodoc

class ReloadPairs implements DiscoverEvent {
  const ReloadPairs();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadPairs);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.reloadPairs()';
  }
}

/// @nodoc

class ReloadNewListings implements DiscoverEvent {
  const ReloadNewListings();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadNewListings);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.reloadNewListings()';
  }
}

/// @nodoc

class ReloadMemes implements DiscoverEvent {
  const ReloadMemes();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadMemes);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.reloadMemes()';
  }
}

/// @nodoc

class ReloadInnovations implements DiscoverEvent {
  const ReloadInnovations();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReloadInnovations);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.reloadInnovations()';
  }
}

/// @nodoc

class SearchTermChanged implements DiscoverEvent {
  const SearchTermChanged(this.searchTerm);

  final String searchTerm;

  /// Create a copy of DiscoverEvent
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
    return 'DiscoverEvent.searchTermChanged(searchTerm: $searchTerm)';
  }
}

/// @nodoc
abstract mixin class $SearchTermChangedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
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

  /// Create a copy of DiscoverEvent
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

/// @nodoc

class GetHomePairs implements DiscoverEvent {
  const GetHomePairs();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetHomePairs);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.getHomePairs()';
  }
}

/// @nodoc

class GetNotices implements DiscoverEvent {
  const GetNotices();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetNotices);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.getNotices()';
  }
}

// dart format on
