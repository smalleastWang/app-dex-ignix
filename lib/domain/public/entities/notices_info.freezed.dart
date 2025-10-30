// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticesInfo {
  @JsonKey(name: 'list')
  NoticesItems? get items;

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NoticesInfoCopyWith<NoticesInfo> get copyWith =>
      _$NoticesInfoCopyWithImpl<NoticesInfo>(this as NoticesInfo, _$identity);

  /// Serializes this NoticesInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoticesInfo &&
            (identical(other.items, items) || other.items == items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, items);

  @override
  String toString() {
    return 'NoticesInfo(items: $items)';
  }
}

/// @nodoc
abstract mixin class $NoticesInfoCopyWith<$Res> {
  factory $NoticesInfoCopyWith(
          NoticesInfo value, $Res Function(NoticesInfo) _then) =
      _$NoticesInfoCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'list') NoticesItems? items});

  $NoticesItemsCopyWith<$Res>? get items;
}

/// @nodoc
class _$NoticesInfoCopyWithImpl<$Res> implements $NoticesInfoCopyWith<$Res> {
  _$NoticesInfoCopyWithImpl(this._self, this._then);

  final NoticesInfo _self;
  final $Res Function(NoticesInfo) _then;

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = freezed,
  }) {
    return _then(_self.copyWith(
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as NoticesItems?,
    ));
  }

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticesItemsCopyWith<$Res>? get items {
    if (_self.items == null) {
      return null;
    }

    return $NoticesItemsCopyWith<$Res>(_self.items!, (value) {
      return _then(_self.copyWith(items: value));
    });
  }
}

/// Adds pattern-matching-related methods to [NoticesInfo].
extension NoticesInfoPatterns on NoticesInfo {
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
    TResult Function(_NoticesInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo() when $default != null:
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
    TResult Function(_NoticesInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo():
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
    TResult? Function(_NoticesInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo() when $default != null:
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
    TResult Function(@JsonKey(name: 'list') NoticesItems? items)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo() when $default != null:
        return $default(_that.items);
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
    TResult Function(@JsonKey(name: 'list') NoticesItems? items) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo():
        return $default(_that.items);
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
    TResult? Function(@JsonKey(name: 'list') NoticesItems? items)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesInfo() when $default != null:
        return $default(_that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NoticesInfo implements NoticesInfo {
  const _NoticesInfo({@JsonKey(name: 'list') this.items});
  factory _NoticesInfo.fromJson(Map<String, dynamic> json) =>
      _$NoticesInfoFromJson(json);

  @override
  @JsonKey(name: 'list')
  final NoticesItems? items;

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NoticesInfoCopyWith<_NoticesInfo> get copyWith =>
      __$NoticesInfoCopyWithImpl<_NoticesInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NoticesInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NoticesInfo &&
            (identical(other.items, items) || other.items == items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, items);

  @override
  String toString() {
    return 'NoticesInfo(items: $items)';
  }
}

/// @nodoc
abstract mixin class _$NoticesInfoCopyWith<$Res>
    implements $NoticesInfoCopyWith<$Res> {
  factory _$NoticesInfoCopyWith(
          _NoticesInfo value, $Res Function(_NoticesInfo) _then) =
      __$NoticesInfoCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'list') NoticesItems? items});

  @override
  $NoticesItemsCopyWith<$Res>? get items;
}

/// @nodoc
class __$NoticesInfoCopyWithImpl<$Res> implements _$NoticesInfoCopyWith<$Res> {
  __$NoticesInfoCopyWithImpl(this._self, this._then);

  final _NoticesInfo _self;
  final $Res Function(_NoticesInfo) _then;

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = freezed,
  }) {
    return _then(_NoticesInfo(
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as NoticesItems?,
    ));
  }

  /// Create a copy of NoticesInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticesItemsCopyWith<$Res>? get items {
    if (_self.items == null) {
      return null;
    }

    return $NoticesItemsCopyWith<$Res>(_self.items!, (value) {
      return _then(_self.copyWith(items: value));
    });
  }
}

/// @nodoc
mixin _$NoticesItems {
  @JsonKey(name: 'billboard')
  List<Billboard>? get billboard;
  @JsonKey(name: 'list_pair')
  List<ListPair>? get listPair;

  /// Create a copy of NoticesItems
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NoticesItemsCopyWith<NoticesItems> get copyWith =>
      _$NoticesItemsCopyWithImpl<NoticesItems>(
          this as NoticesItems, _$identity);

  /// Serializes this NoticesItems to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoticesItems &&
            const DeepCollectionEquality().equals(other.billboard, billboard) &&
            const DeepCollectionEquality().equals(other.listPair, listPair));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(billboard),
      const DeepCollectionEquality().hash(listPair));

  @override
  String toString() {
    return 'NoticesItems(billboard: $billboard, listPair: $listPair)';
  }
}

/// @nodoc
abstract mixin class $NoticesItemsCopyWith<$Res> {
  factory $NoticesItemsCopyWith(
          NoticesItems value, $Res Function(NoticesItems) _then) =
      _$NoticesItemsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'billboard') List<Billboard>? billboard,
      @JsonKey(name: 'list_pair') List<ListPair>? listPair});
}

/// @nodoc
class _$NoticesItemsCopyWithImpl<$Res> implements $NoticesItemsCopyWith<$Res> {
  _$NoticesItemsCopyWithImpl(this._self, this._then);

  final NoticesItems _self;
  final $Res Function(NoticesItems) _then;

  /// Create a copy of NoticesItems
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? billboard = freezed,
    Object? listPair = freezed,
  }) {
    return _then(_self.copyWith(
      billboard: freezed == billboard
          ? _self.billboard
          : billboard // ignore: cast_nullable_to_non_nullable
              as List<Billboard>?,
      listPair: freezed == listPair
          ? _self.listPair
          : listPair // ignore: cast_nullable_to_non_nullable
              as List<ListPair>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [NoticesItems].
extension NoticesItemsPatterns on NoticesItems {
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
    TResult Function(_NoticesItems value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NoticesItems() when $default != null:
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
    TResult Function(_NoticesItems value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesItems():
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
    TResult? Function(_NoticesItems value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesItems() when $default != null:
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
    TResult Function(@JsonKey(name: 'billboard') List<Billboard>? billboard,
            @JsonKey(name: 'list_pair') List<ListPair>? listPair)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NoticesItems() when $default != null:
        return $default(_that.billboard, _that.listPair);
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
    TResult Function(@JsonKey(name: 'billboard') List<Billboard>? billboard,
            @JsonKey(name: 'list_pair') List<ListPair>? listPair)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesItems():
        return $default(_that.billboard, _that.listPair);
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
    TResult? Function(@JsonKey(name: 'billboard') List<Billboard>? billboard,
            @JsonKey(name: 'list_pair') List<ListPair>? listPair)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NoticesItems() when $default != null:
        return $default(_that.billboard, _that.listPair);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NoticesItems implements NoticesItems {
  const _NoticesItems(
      {@JsonKey(name: 'billboard') final List<Billboard>? billboard,
      @JsonKey(name: 'list_pair') final List<ListPair>? listPair})
      : _billboard = billboard,
        _listPair = listPair;
  factory _NoticesItems.fromJson(Map<String, dynamic> json) =>
      _$NoticesItemsFromJson(json);

  final List<Billboard>? _billboard;
  @override
  @JsonKey(name: 'billboard')
  List<Billboard>? get billboard {
    final value = _billboard;
    if (value == null) return null;
    if (_billboard is EqualUnmodifiableListView) return _billboard;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ListPair>? _listPair;
  @override
  @JsonKey(name: 'list_pair')
  List<ListPair>? get listPair {
    final value = _listPair;
    if (value == null) return null;
    if (_listPair is EqualUnmodifiableListView) return _listPair;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of NoticesItems
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NoticesItemsCopyWith<_NoticesItems> get copyWith =>
      __$NoticesItemsCopyWithImpl<_NoticesItems>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NoticesItemsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NoticesItems &&
            const DeepCollectionEquality()
                .equals(other._billboard, _billboard) &&
            const DeepCollectionEquality().equals(other._listPair, _listPair));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_billboard),
      const DeepCollectionEquality().hash(_listPair));

  @override
  String toString() {
    return 'NoticesItems(billboard: $billboard, listPair: $listPair)';
  }
}

/// @nodoc
abstract mixin class _$NoticesItemsCopyWith<$Res>
    implements $NoticesItemsCopyWith<$Res> {
  factory _$NoticesItemsCopyWith(
          _NoticesItems value, $Res Function(_NoticesItems) _then) =
      __$NoticesItemsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'billboard') List<Billboard>? billboard,
      @JsonKey(name: 'list_pair') List<ListPair>? listPair});
}

/// @nodoc
class __$NoticesItemsCopyWithImpl<$Res>
    implements _$NoticesItemsCopyWith<$Res> {
  __$NoticesItemsCopyWithImpl(this._self, this._then);

  final _NoticesItems _self;
  final $Res Function(_NoticesItems) _then;

  /// Create a copy of NoticesItems
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? billboard = freezed,
    Object? listPair = freezed,
  }) {
    return _then(_NoticesItems(
      billboard: freezed == billboard
          ? _self._billboard
          : billboard // ignore: cast_nullable_to_non_nullable
              as List<Billboard>?,
      listPair: freezed == listPair
          ? _self._listPair
          : listPair // ignore: cast_nullable_to_non_nullable
              as List<ListPair>?,
    ));
  }
}

/// @nodoc
mixin _$Billboard {
  @JsonKey(name: 'title')
  String? get title;
  @JsonKey(name: 'content')
  String? get content;

  /// Create a copy of Billboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BillboardCopyWith<Billboard> get copyWith =>
      _$BillboardCopyWithImpl<Billboard>(this as Billboard, _$identity);

  /// Serializes this Billboard to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Billboard &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, content);

  @override
  String toString() {
    return 'Billboard(title: $title, content: $content)';
  }
}

/// @nodoc
abstract mixin class $BillboardCopyWith<$Res> {
  factory $BillboardCopyWith(Billboard value, $Res Function(Billboard) _then) =
      _$BillboardCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'title') String? title,
      @JsonKey(name: 'content') String? content});
}

/// @nodoc
class _$BillboardCopyWithImpl<$Res> implements $BillboardCopyWith<$Res> {
  _$BillboardCopyWithImpl(this._self, this._then);

  final Billboard _self;
  final $Res Function(Billboard) _then;

  /// Create a copy of Billboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
  }) {
    return _then(_self.copyWith(
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Billboard].
extension BillboardPatterns on Billboard {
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
    TResult Function(_Billboard value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Billboard() when $default != null:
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
    TResult Function(_Billboard value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Billboard():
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
    TResult? Function(_Billboard value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Billboard() when $default != null:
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
    TResult Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Billboard() when $default != null:
        return $default(_that.title, _that.content);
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
    TResult Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Billboard():
        return $default(_that.title, _that.content);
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
    TResult? Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Billboard() when $default != null:
        return $default(_that.title, _that.content);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Billboard implements Billboard {
  const _Billboard(
      {@JsonKey(name: 'title') this.title,
      @JsonKey(name: 'content') this.content});
  factory _Billboard.fromJson(Map<String, dynamic> json) =>
      _$BillboardFromJson(json);

  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'content')
  final String? content;

  /// Create a copy of Billboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BillboardCopyWith<_Billboard> get copyWith =>
      __$BillboardCopyWithImpl<_Billboard>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BillboardToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Billboard &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, content);

  @override
  String toString() {
    return 'Billboard(title: $title, content: $content)';
  }
}

/// @nodoc
abstract mixin class _$BillboardCopyWith<$Res>
    implements $BillboardCopyWith<$Res> {
  factory _$BillboardCopyWith(
          _Billboard value, $Res Function(_Billboard) _then) =
      __$BillboardCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'title') String? title,
      @JsonKey(name: 'content') String? content});
}

/// @nodoc
class __$BillboardCopyWithImpl<$Res> implements _$BillboardCopyWith<$Res> {
  __$BillboardCopyWithImpl(this._self, this._then);

  final _Billboard _self;
  final $Res Function(_Billboard) _then;

  /// Create a copy of Billboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
  }) {
    return _then(_Billboard(
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$ListPair {
  @JsonKey(name: 'title')
  String? get title;
  @JsonKey(name: 'content')
  String? get content;

  /// Create a copy of ListPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListPairCopyWith<ListPair> get copyWith =>
      _$ListPairCopyWithImpl<ListPair>(this as ListPair, _$identity);

  /// Serializes this ListPair to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListPair &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, content);

  @override
  String toString() {
    return 'ListPair(title: $title, content: $content)';
  }
}

/// @nodoc
abstract mixin class $ListPairCopyWith<$Res> {
  factory $ListPairCopyWith(ListPair value, $Res Function(ListPair) _then) =
      _$ListPairCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'title') String? title,
      @JsonKey(name: 'content') String? content});
}

/// @nodoc
class _$ListPairCopyWithImpl<$Res> implements $ListPairCopyWith<$Res> {
  _$ListPairCopyWithImpl(this._self, this._then);

  final ListPair _self;
  final $Res Function(ListPair) _then;

  /// Create a copy of ListPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
  }) {
    return _then(_self.copyWith(
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ListPair].
extension ListPairPatterns on ListPair {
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
    TResult Function(_ListPair value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPair() when $default != null:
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
    TResult Function(_ListPair value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPair():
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
    TResult? Function(_ListPair value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPair() when $default != null:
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
    TResult Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPair() when $default != null:
        return $default(_that.title, _that.content);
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
    TResult Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPair():
        return $default(_that.title, _that.content);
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
    TResult? Function(@JsonKey(name: 'title') String? title,
            @JsonKey(name: 'content') String? content)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPair() when $default != null:
        return $default(_that.title, _that.content);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ListPair implements ListPair {
  const _ListPair(
      {@JsonKey(name: 'title') this.title,
      @JsonKey(name: 'content') this.content});
  factory _ListPair.fromJson(Map<String, dynamic> json) =>
      _$ListPairFromJson(json);

  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'content')
  final String? content;

  /// Create a copy of ListPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListPairCopyWith<_ListPair> get copyWith =>
      __$ListPairCopyWithImpl<_ListPair>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ListPairToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListPair &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, content);

  @override
  String toString() {
    return 'ListPair(title: $title, content: $content)';
  }
}

/// @nodoc
abstract mixin class _$ListPairCopyWith<$Res>
    implements $ListPairCopyWith<$Res> {
  factory _$ListPairCopyWith(_ListPair value, $Res Function(_ListPair) _then) =
      __$ListPairCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'title') String? title,
      @JsonKey(name: 'content') String? content});
}

/// @nodoc
class __$ListPairCopyWithImpl<$Res> implements _$ListPairCopyWith<$Res> {
  __$ListPairCopyWithImpl(this._self, this._then);

  final _ListPair _self;
  final $Res Function(_ListPair) _then;

  /// Create a copy of ListPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
  }) {
    return _then(_ListPair(
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$ListPairInfo {
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'pair_name')
  String? get pairName;
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;

  /// Create a copy of ListPairInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListPairInfoCopyWith<ListPairInfo> get copyWith =>
      _$ListPairInfoCopyWithImpl<ListPairInfo>(
          this as ListPairInfo, _$identity);

  /// Serializes this ListPairInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListPairInfo &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, pairName, pairLogo);

  @override
  String toString() {
    return 'ListPairInfo(pairId: $pairId, pairName: $pairName, pairLogo: $pairLogo)';
  }
}

/// @nodoc
abstract mixin class $ListPairInfoCopyWith<$Res> {
  factory $ListPairInfoCopyWith(
          ListPairInfo value, $Res Function(ListPairInfo) _then) =
      _$ListPairInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'pair_logo') String? pairLogo});
}

/// @nodoc
class _$ListPairInfoCopyWithImpl<$Res> implements $ListPairInfoCopyWith<$Res> {
  _$ListPairInfoCopyWithImpl(this._self, this._then);

  final ListPairInfo _self;
  final $Res Function(ListPairInfo) _then;

  /// Create a copy of ListPairInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? pairLogo = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ListPairInfo].
extension ListPairInfoPatterns on ListPairInfo {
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
    TResult Function(_ListPairInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo() when $default != null:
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
    TResult Function(_ListPairInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo():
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
    TResult? Function(_ListPairInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo() when $default != null:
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'pair_logo') String? pairLogo)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo() when $default != null:
        return $default(_that.pairId, _that.pairName, _that.pairLogo);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'pair_logo') String? pairLogo)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo():
        return $default(_that.pairId, _that.pairName, _that.pairLogo);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'pair_logo') String? pairLogo)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListPairInfo() when $default != null:
        return $default(_that.pairId, _that.pairName, _that.pairLogo);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ListPairInfo implements ListPairInfo {
  const _ListPairInfo(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'pair_name') this.pairName,
      @JsonKey(name: 'pair_logo') this.pairLogo});
  factory _ListPairInfo.fromJson(Map<String, dynamic> json) =>
      _$ListPairInfoFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'pair_name')
  final String? pairName;
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;

  /// Create a copy of ListPairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListPairInfoCopyWith<_ListPairInfo> get copyWith =>
      __$ListPairInfoCopyWithImpl<_ListPairInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ListPairInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListPairInfo &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pairId, pairName, pairLogo);

  @override
  String toString() {
    return 'ListPairInfo(pairId: $pairId, pairName: $pairName, pairLogo: $pairLogo)';
  }
}

/// @nodoc
abstract mixin class _$ListPairInfoCopyWith<$Res>
    implements $ListPairInfoCopyWith<$Res> {
  factory _$ListPairInfoCopyWith(
          _ListPairInfo value, $Res Function(_ListPairInfo) _then) =
      __$ListPairInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'pair_logo') String? pairLogo});
}

/// @nodoc
class __$ListPairInfoCopyWithImpl<$Res>
    implements _$ListPairInfoCopyWith<$Res> {
  __$ListPairInfoCopyWithImpl(this._self, this._then);

  final _ListPairInfo _self;
  final $Res Function(_ListPairInfo) _then;

  /// Create a copy of ListPairInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? pairLogo = freezed,
  }) {
    return _then(_ListPairInfo(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$BillboardInfo {
  @JsonKey(name: 'text')
  String? get text;
  @JsonKey(name: 'icon')
  String? get icon;

  /// Create a copy of BillboardInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BillboardInfoCopyWith<BillboardInfo> get copyWith =>
      _$BillboardInfoCopyWithImpl<BillboardInfo>(
          this as BillboardInfo, _$identity);

  /// Serializes this BillboardInfo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BillboardInfo &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, icon);

  @override
  String toString() {
    return 'BillboardInfo(text: $text, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class $BillboardInfoCopyWith<$Res> {
  factory $BillboardInfoCopyWith(
          BillboardInfo value, $Res Function(BillboardInfo) _then) =
      _$BillboardInfoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'text') String? text,
      @JsonKey(name: 'icon') String? icon});
}

/// @nodoc
class _$BillboardInfoCopyWithImpl<$Res>
    implements $BillboardInfoCopyWith<$Res> {
  _$BillboardInfoCopyWithImpl(this._self, this._then);

  final BillboardInfo _self;
  final $Res Function(BillboardInfo) _then;

  /// Create a copy of BillboardInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = freezed,
    Object? icon = freezed,
  }) {
    return _then(_self.copyWith(
      text: freezed == text
          ? _self.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BillboardInfo].
extension BillboardInfoPatterns on BillboardInfo {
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
    TResult Function(_BillboardInfo value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo() when $default != null:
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
    TResult Function(_BillboardInfo value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo():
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
    TResult? Function(_BillboardInfo value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo() when $default != null:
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
    TResult Function(@JsonKey(name: 'text') String? text,
            @JsonKey(name: 'icon') String? icon)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo() when $default != null:
        return $default(_that.text, _that.icon);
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
    TResult Function(@JsonKey(name: 'text') String? text,
            @JsonKey(name: 'icon') String? icon)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo():
        return $default(_that.text, _that.icon);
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
    TResult? Function(@JsonKey(name: 'text') String? text,
            @JsonKey(name: 'icon') String? icon)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BillboardInfo() when $default != null:
        return $default(_that.text, _that.icon);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BillboardInfo implements BillboardInfo {
  const _BillboardInfo(
      {@JsonKey(name: 'text') this.text, @JsonKey(name: 'icon') this.icon});
  factory _BillboardInfo.fromJson(Map<String, dynamic> json) =>
      _$BillboardInfoFromJson(json);

  @override
  @JsonKey(name: 'text')
  final String? text;
  @override
  @JsonKey(name: 'icon')
  final String? icon;

  /// Create a copy of BillboardInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BillboardInfoCopyWith<_BillboardInfo> get copyWith =>
      __$BillboardInfoCopyWithImpl<_BillboardInfo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BillboardInfoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BillboardInfo &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, icon);

  @override
  String toString() {
    return 'BillboardInfo(text: $text, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class _$BillboardInfoCopyWith<$Res>
    implements $BillboardInfoCopyWith<$Res> {
  factory _$BillboardInfoCopyWith(
          _BillboardInfo value, $Res Function(_BillboardInfo) _then) =
      __$BillboardInfoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'text') String? text,
      @JsonKey(name: 'icon') String? icon});
}

/// @nodoc
class __$BillboardInfoCopyWithImpl<$Res>
    implements _$BillboardInfoCopyWith<$Res> {
  __$BillboardInfoCopyWithImpl(this._self, this._then);

  final _BillboardInfo _self;
  final $Res Function(_BillboardInfo) _then;

  /// Create a copy of BillboardInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? text = freezed,
    Object? icon = freezed,
  }) {
    return _then(_BillboardInfo(
      text: freezed == text
          ? _self.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
