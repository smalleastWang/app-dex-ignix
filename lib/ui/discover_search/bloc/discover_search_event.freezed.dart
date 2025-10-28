// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_search_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverSearchEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DiscoverSearchEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverSearchEvent()';
  }
}

/// @nodoc
class $DiscoverSearchEventCopyWith<$Res> {
  $DiscoverSearchEventCopyWith(
      DiscoverSearchEvent _, $Res Function(DiscoverSearchEvent) __);
}

/// @nodoc

class EditStatus implements DiscoverSearchEvent {
  const EditStatus({required this.hasEdit});

  final bool hasEdit;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditStatusCopyWith<EditStatus> get copyWith =>
      _$EditStatusCopyWithImpl<EditStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditStatus &&
            (identical(other.hasEdit, hasEdit) || other.hasEdit == hasEdit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, hasEdit);

  @override
  String toString() {
    return 'DiscoverSearchEvent.editStatus(hasEdit: $hasEdit)';
  }
}

/// @nodoc
abstract mixin class $EditStatusCopyWith<$Res>
    implements $DiscoverSearchEventCopyWith<$Res> {
  factory $EditStatusCopyWith(
          EditStatus value, $Res Function(EditStatus) _then) =
      _$EditStatusCopyWithImpl;
  @useResult
  $Res call({bool hasEdit});
}

/// @nodoc
class _$EditStatusCopyWithImpl<$Res> implements $EditStatusCopyWith<$Res> {
  _$EditStatusCopyWithImpl(this._self, this._then);

  final EditStatus _self;
  final $Res Function(EditStatus) _then;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? hasEdit = null,
  }) {
    return _then(EditStatus(
      hasEdit: null == hasEdit
          ? _self.hasEdit
          : hasEdit // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class Search implements DiscoverSearchEvent {
  const Search(this.key);

  final String key;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchCopyWith<Search> get copyWith =>
      _$SearchCopyWithImpl<Search>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Search &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, key);

  @override
  String toString() {
    return 'DiscoverSearchEvent.search(key: $key)';
  }
}

/// @nodoc
abstract mixin class $SearchCopyWith<$Res>
    implements $DiscoverSearchEventCopyWith<$Res> {
  factory $SearchCopyWith(Search value, $Res Function(Search) _then) =
      _$SearchCopyWithImpl;
  @useResult
  $Res call({String key});
}

/// @nodoc
class _$SearchCopyWithImpl<$Res> implements $SearchCopyWith<$Res> {
  _$SearchCopyWithImpl(this._self, this._then);

  final Search _self;
  final $Res Function(Search) _then;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? key = null,
  }) {
    return _then(Search(
      null == key
          ? _self.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadHistory implements DiscoverSearchEvent {
  const LoadHistory();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadHistory);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverSearchEvent.loadHistory()';
  }
}

/// @nodoc

class DeleteHistory implements DiscoverSearchEvent {
  const DeleteHistory();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DeleteHistory);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverSearchEvent.deleteHistory()';
  }
}

/// @nodoc

class ReportPairClick implements DiscoverSearchEvent {
  const ReportPairClick(this.pairId);

  final String pairId;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportPairClickCopyWith<ReportPairClick> get copyWith =>
      _$ReportPairClickCopyWithImpl<ReportPairClick>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportPairClick &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId);

  @override
  String toString() {
    return 'DiscoverSearchEvent.reportPairClick(pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $ReportPairClickCopyWith<$Res>
    implements $DiscoverSearchEventCopyWith<$Res> {
  factory $ReportPairClickCopyWith(
          ReportPairClick value, $Res Function(ReportPairClick) _then) =
      _$ReportPairClickCopyWithImpl;
  @useResult
  $Res call({String pairId});
}

/// @nodoc
class _$ReportPairClickCopyWithImpl<$Res>
    implements $ReportPairClickCopyWith<$Res> {
  _$ReportPairClickCopyWithImpl(this._self, this._then);

  final ReportPairClick _self;
  final $Res Function(ReportPairClick) _then;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
  }) {
    return _then(ReportPairClick(
      null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class PopularsUpdated implements DiscoverSearchEvent {
  const PopularsUpdated(final List<PairListItem> pairs) : _pairs = pairs;

  final List<PairListItem> _pairs;
  List<PairListItem> get pairs {
    if (_pairs is EqualUnmodifiableListView) return _pairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairs);
  }

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PopularsUpdatedCopyWith<PopularsUpdated> get copyWith =>
      _$PopularsUpdatedCopyWithImpl<PopularsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PopularsUpdated &&
            const DeepCollectionEquality().equals(other._pairs, _pairs));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_pairs));

  @override
  String toString() {
    return 'DiscoverSearchEvent.popularsUpdated(pairs: $pairs)';
  }
}

/// @nodoc
abstract mixin class $PopularsUpdatedCopyWith<$Res>
    implements $DiscoverSearchEventCopyWith<$Res> {
  factory $PopularsUpdatedCopyWith(
          PopularsUpdated value, $Res Function(PopularsUpdated) _then) =
      _$PopularsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> pairs});
}

/// @nodoc
class _$PopularsUpdatedCopyWithImpl<$Res>
    implements $PopularsUpdatedCopyWith<$Res> {
  _$PopularsUpdatedCopyWithImpl(this._self, this._then);

  final PopularsUpdated _self;
  final $Res Function(PopularsUpdated) _then;

  /// Create a copy of DiscoverSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairs = null,
  }) {
    return _then(PopularsUpdated(
      null == pairs
          ? _self._pairs
          : pairs // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

// dart format on
