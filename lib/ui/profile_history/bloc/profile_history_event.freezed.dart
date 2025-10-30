// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileHistoryEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProfileHistoryEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProfileHistoryEvent()';
  }
}

/// @nodoc
class $ProfileHistoryEventCopyWith<$Res> {
  $ProfileHistoryEventCopyWith(
      ProfileHistoryEvent _, $Res Function(ProfileHistoryEvent) __);
}

/// Adds pattern-matching-related methods to [ProfileHistoryEvent].
extension ProfileHistoryEventPatterns on ProfileHistoryEvent {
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
    TResult Function(GetAssetRecordByActions value)? getAssetsRecordByActions,
    TResult Function(GetAssetRecord value)? getAssetsRecord,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions() when getAssetsRecordByActions != null:
        return getAssetsRecordByActions(_that);
      case GetAssetRecord() when getAssetsRecord != null:
        return getAssetsRecord(_that);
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
    required TResult Function(GetAssetRecordByActions value)
        getAssetsRecordByActions,
    required TResult Function(GetAssetRecord value) getAssetsRecord,
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions():
        return getAssetsRecordByActions(_that);
      case GetAssetRecord():
        return getAssetsRecord(_that);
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
    TResult? Function(GetAssetRecordByActions value)? getAssetsRecordByActions,
    TResult? Function(GetAssetRecord value)? getAssetsRecord,
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions() when getAssetsRecordByActions != null:
        return getAssetsRecordByActions(_that);
      case GetAssetRecord() when getAssetsRecord != null:
        return getAssetsRecord(_that);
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
    TResult Function(AssetsRecordType type)? getAssetsRecordByActions,
    TResult Function(AssetsRecordType action)? getAssetsRecord,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions() when getAssetsRecordByActions != null:
        return getAssetsRecordByActions(_that.type);
      case GetAssetRecord() when getAssetsRecord != null:
        return getAssetsRecord(_that.action);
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
    required TResult Function(AssetsRecordType type) getAssetsRecordByActions,
    required TResult Function(AssetsRecordType action) getAssetsRecord,
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions():
        return getAssetsRecordByActions(_that.type);
      case GetAssetRecord():
        return getAssetsRecord(_that.action);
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
    TResult? Function(AssetsRecordType type)? getAssetsRecordByActions,
    TResult? Function(AssetsRecordType action)? getAssetsRecord,
  }) {
    final _that = this;
    switch (_that) {
      case GetAssetRecordByActions() when getAssetsRecordByActions != null:
        return getAssetsRecordByActions(_that.type);
      case GetAssetRecord() when getAssetsRecord != null:
        return getAssetsRecord(_that.action);
      case _:
        return null;
    }
  }
}

/// @nodoc

class GetAssetRecordByActions implements ProfileHistoryEvent {
  const GetAssetRecordByActions({required this.type});

  final AssetsRecordType type;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAssetRecordByActionsCopyWith<GetAssetRecordByActions> get copyWith =>
      _$GetAssetRecordByActionsCopyWithImpl<GetAssetRecordByActions>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAssetRecordByActions &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'ProfileHistoryEvent.getAssetsRecordByActions(type: $type)';
  }
}

/// @nodoc
abstract mixin class $GetAssetRecordByActionsCopyWith<$Res>
    implements $ProfileHistoryEventCopyWith<$Res> {
  factory $GetAssetRecordByActionsCopyWith(GetAssetRecordByActions value,
          $Res Function(GetAssetRecordByActions) _then) =
      _$GetAssetRecordByActionsCopyWithImpl;
  @useResult
  $Res call({AssetsRecordType type});
}

/// @nodoc
class _$GetAssetRecordByActionsCopyWithImpl<$Res>
    implements $GetAssetRecordByActionsCopyWith<$Res> {
  _$GetAssetRecordByActionsCopyWithImpl(this._self, this._then);

  final GetAssetRecordByActions _self;
  final $Res Function(GetAssetRecordByActions) _then;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
  }) {
    return _then(GetAssetRecordByActions(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as AssetsRecordType,
    ));
  }
}

/// @nodoc

class GetAssetRecord implements ProfileHistoryEvent {
  const GetAssetRecord({required this.action});

  final AssetsRecordType action;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAssetRecordCopyWith<GetAssetRecord> get copyWith =>
      _$GetAssetRecordCopyWithImpl<GetAssetRecord>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAssetRecord &&
            (identical(other.action, action) || other.action == action));
  }

  @override
  int get hashCode => Object.hash(runtimeType, action);

  @override
  String toString() {
    return 'ProfileHistoryEvent.getAssetsRecord(action: $action)';
  }
}

/// @nodoc
abstract mixin class $GetAssetRecordCopyWith<$Res>
    implements $ProfileHistoryEventCopyWith<$Res> {
  factory $GetAssetRecordCopyWith(
          GetAssetRecord value, $Res Function(GetAssetRecord) _then) =
      _$GetAssetRecordCopyWithImpl;
  @useResult
  $Res call({AssetsRecordType action});
}

/// @nodoc
class _$GetAssetRecordCopyWithImpl<$Res>
    implements $GetAssetRecordCopyWith<$Res> {
  _$GetAssetRecordCopyWithImpl(this._self, this._then);

  final GetAssetRecord _self;
  final $Res Function(GetAssetRecord) _then;

  /// Create a copy of ProfileHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? action = null,
  }) {
    return _then(GetAssetRecord(
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as AssetsRecordType,
    ));
  }
}

// dart format on
