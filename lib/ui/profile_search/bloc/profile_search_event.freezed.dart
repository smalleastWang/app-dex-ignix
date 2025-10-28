// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
