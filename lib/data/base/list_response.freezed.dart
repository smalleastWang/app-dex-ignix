// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListResponse<T> {
  @JsonKey(name: 'page_size')
  int? get pageSize;
  @JsonKey(name: 'page_num')
  int? get pageNum;
  @JsonKey(name: 'count')
  int? get count;
  @JsonKey(name: 'page_count')
  int? get pageCount;
  @JsonKey(name: 'data')
  List<T>? get data;
  @JsonKey(name: 'list')
  List<T>? get list;
  @JsonKey(name: 'total_fee_saved')
  String? get totalFeeSaved;

  /// Create a copy of ListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListResponseCopyWith<T, ListResponse<T>> get copyWith =>
      _$ListResponseCopyWithImpl<T, ListResponse<T>>(
          this as ListResponse<T>, _$identity);

  /// Serializes this ListResponse to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListResponse<T> &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality().equals(other.list, list) &&
            (identical(other.totalFeeSaved, totalFeeSaved) ||
                other.totalFeeSaved == totalFeeSaved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pageSize,
      pageNum,
      count,
      pageCount,
      const DeepCollectionEquality().hash(data),
      const DeepCollectionEquality().hash(list),
      totalFeeSaved);

  @override
  String toString() {
    return 'ListResponse<$T>(pageSize: $pageSize, pageNum: $pageNum, count: $count, pageCount: $pageCount, data: $data, list: $list, totalFeeSaved: $totalFeeSaved)';
  }
}

/// @nodoc
abstract mixin class $ListResponseCopyWith<T, $Res> {
  factory $ListResponseCopyWith(
          ListResponse<T> value, $Res Function(ListResponse<T>) _then) =
      _$ListResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'data') List<T>? data,
      @JsonKey(name: 'list') List<T>? list,
      @JsonKey(name: 'total_fee_saved') String? totalFeeSaved});
}

/// @nodoc
class _$ListResponseCopyWithImpl<T, $Res>
    implements $ListResponseCopyWith<T, $Res> {
  _$ListResponseCopyWithImpl(this._self, this._then);

  final ListResponse<T> _self;
  final $Res Function(ListResponse<T>) _then;

  /// Create a copy of ListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageSize = freezed,
    Object? pageNum = freezed,
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? data = freezed,
    Object? list = freezed,
    Object? totalFeeSaved = freezed,
  }) {
    return _then(_self.copyWith(
      pageSize: freezed == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNum: freezed == pageNum
          ? _self.pageNum
          : pageNum // ignore: cast_nullable_to_non_nullable
              as int?,
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      pageCount: freezed == pageCount
          ? _self.pageCount
          : pageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>?,
      list: freezed == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<T>?,
      totalFeeSaved: freezed == totalFeeSaved
          ? _self.totalFeeSaved
          : totalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ListResponse].
extension ListResponsePatterns<T> on ListResponse<T> {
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
    TResult Function(_ListResponse<T> value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListResponse() when $default != null:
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
    TResult Function(_ListResponse<T> value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListResponse():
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
    TResult? Function(_ListResponse<T> value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListResponse() when $default != null:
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
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'data') List<T>? data,
            @JsonKey(name: 'list') List<T>? list,
            @JsonKey(name: 'total_fee_saved') String? totalFeeSaved)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ListResponse() when $default != null:
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.list, _that.totalFeeSaved);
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
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'data') List<T>? data,
            @JsonKey(name: 'list') List<T>? list,
            @JsonKey(name: 'total_fee_saved') String? totalFeeSaved)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListResponse():
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.list, _that.totalFeeSaved);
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
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'data') List<T>? data,
            @JsonKey(name: 'list') List<T>? list,
            @JsonKey(name: 'total_fee_saved') String? totalFeeSaved)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ListResponse() when $default != null:
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.list, _that.totalFeeSaved);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _ListResponse<T> implements ListResponse<T> {
  const _ListResponse(
      {@JsonKey(name: 'page_size') this.pageSize,
      @JsonKey(name: 'page_num') this.pageNum,
      @JsonKey(name: 'count') this.count,
      @JsonKey(name: 'page_count') this.pageCount,
      @JsonKey(name: 'data') final List<T>? data,
      @JsonKey(name: 'list') final List<T>? list,
      @JsonKey(name: 'total_fee_saved') this.totalFeeSaved})
      : _data = data,
        _list = list;
  factory _ListResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$ListResponseFromJson(json, fromJsonT);

  @override
  @JsonKey(name: 'page_size')
  final int? pageSize;
  @override
  @JsonKey(name: 'page_num')
  final int? pageNum;
  @override
  @JsonKey(name: 'count')
  final int? count;
  @override
  @JsonKey(name: 'page_count')
  final int? pageCount;
  final List<T>? _data;
  @override
  @JsonKey(name: 'data')
  List<T>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<T>? _list;
  @override
  @JsonKey(name: 'list')
  List<T>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'total_fee_saved')
  final String? totalFeeSaved;

  /// Create a copy of ListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListResponseCopyWith<T, _ListResponse<T>> get copyWith =>
      __$ListResponseCopyWithImpl<T, _ListResponse<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$ListResponseToJson<T>(this, toJsonT);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListResponse<T> &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.totalFeeSaved, totalFeeSaved) ||
                other.totalFeeSaved == totalFeeSaved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pageSize,
      pageNum,
      count,
      pageCount,
      const DeepCollectionEquality().hash(_data),
      const DeepCollectionEquality().hash(_list),
      totalFeeSaved);

  @override
  String toString() {
    return 'ListResponse<$T>(pageSize: $pageSize, pageNum: $pageNum, count: $count, pageCount: $pageCount, data: $data, list: $list, totalFeeSaved: $totalFeeSaved)';
  }
}

/// @nodoc
abstract mixin class _$ListResponseCopyWith<T, $Res>
    implements $ListResponseCopyWith<T, $Res> {
  factory _$ListResponseCopyWith(
          _ListResponse<T> value, $Res Function(_ListResponse<T>) _then) =
      __$ListResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'data') List<T>? data,
      @JsonKey(name: 'list') List<T>? list,
      @JsonKey(name: 'total_fee_saved') String? totalFeeSaved});
}

/// @nodoc
class __$ListResponseCopyWithImpl<T, $Res>
    implements _$ListResponseCopyWith<T, $Res> {
  __$ListResponseCopyWithImpl(this._self, this._then);

  final _ListResponse<T> _self;
  final $Res Function(_ListResponse<T>) _then;

  /// Create a copy of ListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pageSize = freezed,
    Object? pageNum = freezed,
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? data = freezed,
    Object? list = freezed,
    Object? totalFeeSaved = freezed,
  }) {
    return _then(_ListResponse<T>(
      pageSize: freezed == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNum: freezed == pageNum
          ? _self.pageNum
          : pageNum // ignore: cast_nullable_to_non_nullable
              as int?,
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      pageCount: freezed == pageCount
          ? _self.pageCount
          : pageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      data: freezed == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<T>?,
      list: freezed == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<T>?,
      totalFeeSaved: freezed == totalFeeSaved
          ? _self.totalFeeSaved
          : totalFeeSaved // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
