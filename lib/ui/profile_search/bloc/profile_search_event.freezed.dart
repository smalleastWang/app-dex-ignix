// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_search_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileSearchEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileSearchEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileSearchEvent()';
  }
}

/// @nodoc
class $ProfileSearchEventCopyWith<$Res> {
  $ProfileSearchEventCopyWith(
      ProfileSearchEvent _, $Res Function(ProfileSearchEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileSearchEvent].
extension ProfileSearchEventPatterns on ProfileSearchEvent {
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
    TResult Function(Initialize value)? initialize,
    TResult Function(EditStatus value)? editStatus,
    TResult Function(UploadList value)? uploadList,
    TResult Function(Search value)? search,
    TResult Function(LoadHistory value)? loadHistory,
    TResult Function(DeleteHistory value)? deleteHistory,
    TResult Function(UpdateUserAssets value)? updateUserAssets,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case EditStatus() when editStatus != null:
        return editStatus(_that);
      case UploadList() when uploadList != null:
        return uploadList(_that);
      case Search() when search != null:
        return search(_that);
      case LoadHistory() when loadHistory != null:
        return loadHistory(_that);
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory(_that);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that);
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
    required TResult Function(Initialize value) initialize,
    required TResult Function(EditStatus value) editStatus,
    required TResult Function(UploadList value) uploadList,
    required TResult Function(Search value) search,
    required TResult Function(LoadHistory value) loadHistory,
    required TResult Function(DeleteHistory value) deleteHistory,
    required TResult Function(UpdateUserAssets value) updateUserAssets,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case EditStatus():
        return editStatus(_that);
      case UploadList():
        return uploadList(_that);
      case Search():
        return search(_that);
      case LoadHistory():
        return loadHistory(_that);
      case DeleteHistory():
        return deleteHistory(_that);
      case UpdateUserAssets():
        return updateUserAssets(_that);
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
    TResult? Function(Initialize value)? initialize,
    TResult? Function(EditStatus value)? editStatus,
    TResult? Function(UploadList value)? uploadList,
    TResult? Function(Search value)? search,
    TResult? Function(LoadHistory value)? loadHistory,
    TResult? Function(DeleteHistory value)? deleteHistory,
    TResult? Function(UpdateUserAssets value)? updateUserAssets,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case EditStatus() when editStatus != null:
        return editStatus(_that);
      case UploadList() when uploadList != null:
        return uploadList(_that);
      case Search() when search != null:
        return search(_that);
      case LoadHistory() when loadHistory != null:
        return loadHistory(_that);
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory(_that);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that);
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
    TResult Function(TransferActionType type, UserAssets? userAssets)?
        initialize,
    TResult Function(bool hasEdit)? editStatus,
    TResult Function(List<PublicCoinItem> list)? uploadList,
    TResult Function(String key)? search,
    TResult Function()? loadHistory,
    TResult Function()? deleteHistory,
    TResult Function(UserAssets? userAssets)? updateUserAssets,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.type, _that.userAssets);
      case EditStatus() when editStatus != null:
        return editStatus(_that.hasEdit);
      case UploadList() when uploadList != null:
        return uploadList(_that.list);
      case Search() when search != null:
        return search(_that.key);
      case LoadHistory() when loadHistory != null:
        return loadHistory();
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory();
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that.userAssets);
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
    required TResult Function(TransferActionType type, UserAssets? userAssets)
        initialize,
    required TResult Function(bool hasEdit) editStatus,
    required TResult Function(List<PublicCoinItem> list) uploadList,
    required TResult Function(String key) search,
    required TResult Function() loadHistory,
    required TResult Function() deleteHistory,
    required TResult Function(UserAssets? userAssets) updateUserAssets,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.type, _that.userAssets);
      case EditStatus():
        return editStatus(_that.hasEdit);
      case UploadList():
        return uploadList(_that.list);
      case Search():
        return search(_that.key);
      case LoadHistory():
        return loadHistory();
      case DeleteHistory():
        return deleteHistory();
      case UpdateUserAssets():
        return updateUserAssets(_that.userAssets);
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
    TResult? Function(TransferActionType type, UserAssets? userAssets)?
        initialize,
    TResult? Function(bool hasEdit)? editStatus,
    TResult? Function(List<PublicCoinItem> list)? uploadList,
    TResult? Function(String key)? search,
    TResult? Function()? loadHistory,
    TResult? Function()? deleteHistory,
    TResult? Function(UserAssets? userAssets)? updateUserAssets,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.type, _that.userAssets);
      case EditStatus() when editStatus != null:
        return editStatus(_that.hasEdit);
      case UploadList() when uploadList != null:
        return uploadList(_that.list);
      case Search() when search != null:
        return search(_that.key);
      case LoadHistory() when loadHistory != null:
        return loadHistory();
      case DeleteHistory() when deleteHistory != null:
        return deleteHistory();
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that.userAssets);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements ProfileSearchEvent {
  const Initialize({required this.type, this.userAssets});

  final TransferActionType type;
  final UserAssets? userAssets;

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeCopyWith<Initialize> get copyWith =>
      _$InitializeCopyWithImpl<Initialize>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initialize &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type, userAssets);

  @override
  String toString() {
    return 'ProfileSearchEvent.initialize(type: $type, userAssets: $userAssets)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $ProfileSearchEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({TransferActionType type, UserAssets? userAssets});

  $UserAssetsCopyWith<$Res>? get userAssets;
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? userAssets = freezed,
  }) {
    return _then(Initialize(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransferActionType,
      userAssets: freezed == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets?,
    ));
  }

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res>? get userAssets {
    if (_self.userAssets == null) {
      return null;
    }

    return $UserAssetsCopyWith<$Res>(_self.userAssets!, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

/// @nodoc

class EditStatus implements ProfileSearchEvent {
  const EditStatus({required this.hasEdit});

  final bool hasEdit;

  /// Create a copy of ProfileSearchEvent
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
    return 'ProfileSearchEvent.editStatus(hasEdit: $hasEdit)';
  }
}

/// @nodoc
abstract mixin class $EditStatusCopyWith<$Res>
    implements $ProfileSearchEventCopyWith<$Res> {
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

  /// Create a copy of ProfileSearchEvent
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

class UploadList implements ProfileSearchEvent {
  const UploadList(final List<PublicCoinItem> list) : _list = list;

  final List<PublicCoinItem> _list;
  List<PublicCoinItem> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadListCopyWith<UploadList> get copyWith =>
      _$UploadListCopyWithImpl<UploadList>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadList &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @override
  String toString() {
    return 'ProfileSearchEvent.uploadList(list: $list)';
  }
}

/// @nodoc
abstract mixin class $UploadListCopyWith<$Res>
    implements $ProfileSearchEventCopyWith<$Res> {
  factory $UploadListCopyWith(
          UploadList value, $Res Function(UploadList) _then) =
      _$UploadListCopyWithImpl;
  @useResult
  $Res call({List<PublicCoinItem> list});
}

/// @nodoc
class _$UploadListCopyWithImpl<$Res> implements $UploadListCopyWith<$Res> {
  _$UploadListCopyWithImpl(this._self, this._then);

  final UploadList _self;
  final $Res Function(UploadList) _then;

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? list = null,
  }) {
    return _then(UploadList(
      null == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<PublicCoinItem>,
    ));
  }
}

/// @nodoc

class Search implements ProfileSearchEvent {
  const Search(this.key);

  final String key;

  /// Create a copy of ProfileSearchEvent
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
    return 'ProfileSearchEvent.search(key: $key)';
  }
}

/// @nodoc
abstract mixin class $SearchCopyWith<$Res>
    implements $ProfileSearchEventCopyWith<$Res> {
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

  /// Create a copy of ProfileSearchEvent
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

class LoadHistory implements ProfileSearchEvent {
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
    return 'ProfileSearchEvent.loadHistory()';
  }
}

/// @nodoc

class DeleteHistory implements ProfileSearchEvent {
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
    return 'ProfileSearchEvent.deleteHistory()';
  }
}

/// @nodoc

class UpdateUserAssets implements ProfileSearchEvent {
  const UpdateUserAssets({required this.userAssets});

  final UserAssets? userAssets;

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateUserAssetsCopyWith<UpdateUserAssets> get copyWith =>
      _$UpdateUserAssetsCopyWithImpl<UpdateUserAssets>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateUserAssets &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userAssets);

  @override
  String toString() {
    return 'ProfileSearchEvent.updateUserAssets(userAssets: $userAssets)';
  }
}

/// @nodoc
abstract mixin class $UpdateUserAssetsCopyWith<$Res>
    implements $ProfileSearchEventCopyWith<$Res> {
  factory $UpdateUserAssetsCopyWith(
          UpdateUserAssets value, $Res Function(UpdateUserAssets) _then) =
      _$UpdateUserAssetsCopyWithImpl;
  @useResult
  $Res call({UserAssets? userAssets});

  $UserAssetsCopyWith<$Res>? get userAssets;
}

/// @nodoc
class _$UpdateUserAssetsCopyWithImpl<$Res>
    implements $UpdateUserAssetsCopyWith<$Res> {
  _$UpdateUserAssetsCopyWithImpl(this._self, this._then);

  final UpdateUserAssets _self;
  final $Res Function(UpdateUserAssets) _then;

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userAssets = freezed,
  }) {
    return _then(UpdateUserAssets(
      userAssets: freezed == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets?,
    ));
  }

  /// Create a copy of ProfileSearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res>? get userAssets {
    if (_self.userAssets == null) {
      return null;
    }

    return $UserAssetsCopyWith<$Res>(_self.userAssets!, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

// dart format on
