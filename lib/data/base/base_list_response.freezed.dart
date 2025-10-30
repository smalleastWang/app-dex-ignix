// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BaseListResponse<T> {
  @JsonKey(name: 'count')
  int? get count;
  @JsonKey(name: 'page_count')
  int? get pageCount;
  @JsonKey(name: 'page_num')
  int? get pageNum;
  @JsonKey(name: 'page_size')
  int? get pageSize;
  @JsonKey(name: 'data')
  T? get data;

  /// Create a copy of BaseListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseListResponseCopyWith<T, BaseListResponse<T>> get copyWith =>
      _$BaseListResponseCopyWithImpl<T, BaseListResponse<T>>(
          this as BaseListResponse<T>, _$identity);

  /// Serializes this BaseListResponse to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseListResponse<T> &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, pageCount, pageNum,
      pageSize, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseListResponse<$T>(count: $count, pageCount: $pageCount, pageNum: $pageNum, pageSize: $pageSize, data: $data)';
  }
}

/// @nodoc
abstract mixin class $BaseListResponseCopyWith<T, $Res> {
  factory $BaseListResponseCopyWith(
          BaseListResponse<T> value, $Res Function(BaseListResponse<T>) _then) =
      _$BaseListResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'data') T? data});
}

/// @nodoc
class _$BaseListResponseCopyWithImpl<T, $Res>
    implements $BaseListResponseCopyWith<T, $Res> {
  _$BaseListResponseCopyWithImpl(this._self, this._then);

  final BaseListResponse<T> _self;
  final $Res Function(BaseListResponse<T>) _then;

  /// Create a copy of BaseListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? pageNum = freezed,
    Object? pageSize = freezed,
    Object? data = freezed,
  }) {
    return _then(_self.copyWith(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      pageCount: freezed == pageCount
          ? _self.pageCount
          : pageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNum: freezed == pageNum
          ? _self.pageNum
          : pageNum // ignore: cast_nullable_to_non_nullable
              as int?,
      pageSize: freezed == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BaseListResponse].
extension BaseListResponsePatterns<T> on BaseListResponse<T> {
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
    TResult Function(_BaseListResponse<T> value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse() when $default != null:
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
    TResult Function(_BaseListResponse<T> value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse():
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
    TResult? Function(_BaseListResponse<T> value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse() when $default != null:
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
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'data') T? data)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse() when $default != null:
        return $default(_that.count, _that.pageCount, _that.pageNum,
            _that.pageSize, _that.data);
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
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'data') T? data)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse():
        return $default(_that.count, _that.pageCount, _that.pageNum,
            _that.pageSize, _that.data);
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
            @JsonKey(name: 'count') int? count,
            @JsonKey(name: 'page_count') int? pageCount,
            @JsonKey(name: 'page_num') int? pageNum,
            @JsonKey(name: 'page_size') int? pageSize,
            @JsonKey(name: 'data') T? data)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BaseListResponse() when $default != null:
        return $default(_that.count, _that.pageCount, _that.pageNum,
            _that.pageSize, _that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _BaseListResponse<T> implements BaseListResponse<T> {
  const _BaseListResponse(
      {@JsonKey(name: 'count') this.count,
      @JsonKey(name: 'page_count') this.pageCount,
      @JsonKey(name: 'page_num') this.pageNum,
      @JsonKey(name: 'page_size') this.pageSize,
      @JsonKey(name: 'data') this.data});
  factory _BaseListResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$BaseListResponseFromJson(json, fromJsonT);

  @override
  @JsonKey(name: 'count')
  final int? count;
  @override
  @JsonKey(name: 'page_count')
  final int? pageCount;
  @override
  @JsonKey(name: 'page_num')
  final int? pageNum;
  @override
  @JsonKey(name: 'page_size')
  final int? pageSize;
  @override
  @JsonKey(name: 'data')
  final T? data;

  /// Create a copy of BaseListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BaseListResponseCopyWith<T, _BaseListResponse<T>> get copyWith =>
      __$BaseListResponseCopyWithImpl<T, _BaseListResponse<T>>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$BaseListResponseToJson<T>(this, toJsonT);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BaseListResponse<T> &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, pageCount, pageNum,
      pageSize, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseListResponse<$T>(count: $count, pageCount: $pageCount, pageNum: $pageNum, pageSize: $pageSize, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$BaseListResponseCopyWith<T, $Res>
    implements $BaseListResponseCopyWith<T, $Res> {
  factory _$BaseListResponseCopyWith(_BaseListResponse<T> value,
          $Res Function(_BaseListResponse<T>) _then) =
      __$BaseListResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'data') T? data});
}

/// @nodoc
class __$BaseListResponseCopyWithImpl<T, $Res>
    implements _$BaseListResponseCopyWith<T, $Res> {
  __$BaseListResponseCopyWithImpl(this._self, this._then);

  final _BaseListResponse<T> _self;
  final $Res Function(_BaseListResponse<T>) _then;

  /// Create a copy of BaseListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? pageNum = freezed,
    Object? pageSize = freezed,
    Object? data = freezed,
  }) {
    return _then(_BaseListResponse<T>(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      pageCount: freezed == pageCount
          ? _self.pageCount
          : pageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNum: freezed == pageNum
          ? _self.pageNum
          : pageNum // ignore: cast_nullable_to_non_nullable
              as int?,
      pageSize: freezed == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
    ));
  }
}

// dart format on
