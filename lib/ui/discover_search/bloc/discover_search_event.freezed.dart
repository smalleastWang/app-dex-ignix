// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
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

/// Adds pattern-matching-related methods to [DiscoverSearchEvent].
extension DiscoverSearchEventPatterns on DiscoverSearchEvent {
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
    TResult Function(EditStatus value)? editStatus,
    TResult Function(Search value)? search,
    TResult Function(LoadHistory value)? loadHistory,
    TResult Function(DeleteHistory value)? deleteHistory,
    TResult Function(ReportPairClick value)? reportPairClick,
    TResult Function(PopularsUpdated value)? popularsUpdated,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus() when editStatus != null:
        return editStatus(_that);
      case Search() when search != null:
        return search(_that);
      case LoadHistory() when loadHistory != null:
        return loadHistory(_that);
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory(_that);
      case ReportPairClick() when reportPairClick != null:
        return reportPairClick(_that);
      case PopularsUpdated() when popularsUpdated != null:
        return popularsUpdated(_that);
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
    required TResult Function(EditStatus value) editStatus,
    required TResult Function(Search value) search,
    required TResult Function(LoadHistory value) loadHistory,
    required TResult Function(DeleteHistory value) deleteHistory,
    required TResult Function(ReportPairClick value) reportPairClick,
    required TResult Function(PopularsUpdated value) popularsUpdated,
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus():
        return editStatus(_that);
      case Search():
        return search(_that);
      case LoadHistory():
        return loadHistory(_that);
      case DeleteHistory():
        return deleteHistory(_that);
      case ReportPairClick():
        return reportPairClick(_that);
      case PopularsUpdated():
        return popularsUpdated(_that);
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
    TResult? Function(EditStatus value)? editStatus,
    TResult? Function(Search value)? search,
    TResult? Function(LoadHistory value)? loadHistory,
    TResult? Function(DeleteHistory value)? deleteHistory,
    TResult? Function(ReportPairClick value)? reportPairClick,
    TResult? Function(PopularsUpdated value)? popularsUpdated,
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus() when editStatus != null:
        return editStatus(_that);
      case Search() when search != null:
        return search(_that);
      case LoadHistory() when loadHistory != null:
        return loadHistory(_that);
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory(_that);
      case ReportPairClick() when reportPairClick != null:
        return reportPairClick(_that);
      case PopularsUpdated() when popularsUpdated != null:
        return popularsUpdated(_that);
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
    TResult Function(bool hasEdit)? editStatus,
    TResult Function(String key)? search,
    TResult Function()? loadHistory,
    TResult Function()? deleteHistory,
    TResult Function(String pairId)? reportPairClick,
    TResult Function(List<PairListItem> pairs)? popularsUpdated,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus() when editStatus != null:
        return editStatus(_that.hasEdit);
      case Search() when search != null:
        return search(_that.key);
      case LoadHistory() when loadHistory != null:
        return loadHistory();
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory();
      case ReportPairClick() when reportPairClick != null:
        return reportPairClick(_that.pairId);
      case PopularsUpdated() when popularsUpdated != null:
        return popularsUpdated(_that.pairs);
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
    required TResult Function(bool hasEdit) editStatus,
    required TResult Function(String key) search,
    required TResult Function() loadHistory,
    required TResult Function() deleteHistory,
    required TResult Function(String pairId) reportPairClick,
    required TResult Function(List<PairListItem> pairs) popularsUpdated,
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus():
        return editStatus(_that.hasEdit);
      case Search():
        return search(_that.key);
      case LoadHistory():
        return loadHistory();
      case DeleteHistory():
        return deleteHistory();
      case ReportPairClick():
        return reportPairClick(_that.pairId);
      case PopularsUpdated():
        return popularsUpdated(_that.pairs);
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
    TResult? Function(bool hasEdit)? editStatus,
    TResult? Function(String key)? search,
    TResult? Function()? loadHistory,
    TResult? Function()? deleteHistory,
    TResult? Function(String pairId)? reportPairClick,
    TResult? Function(List<PairListItem> pairs)? popularsUpdated,
  }) {
    final _that = this;
    switch (_that) {
      case EditStatus() when editStatus != null:
        return editStatus(_that.hasEdit);
      case Search() when search != null:
        return search(_that.key);
      case LoadHistory() when loadHistory != null:
        return loadHistory();
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory();
      case ReportPairClick() when reportPairClick != null:
        return reportPairClick(_that.pairId);
      case PopularsUpdated() when popularsUpdated != null:
        return popularsUpdated(_that.pairs);
      case _:
        return null;
    }
  }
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
