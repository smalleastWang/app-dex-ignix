// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'position_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PositionListResponse {
  @JsonKey(name: 'page_size')
  int? get pageSize;
  @JsonKey(name: 'page_num')
  int? get pageNum;
  @JsonKey(name: 'count')
  int? get count;
  @JsonKey(name: 'page_count')
  int? get pageCount;
  @JsonKey(name: 'data')
  List<PositionItem>? get data;
  @JsonKey(name: 'cross_equities')
  List<CrossEquitiesItem>? get crossEquities;

  /// Create a copy of PositionListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionListResponseCopyWith<PositionListResponse> get copyWith =>
      _$PositionListResponseCopyWithImpl<PositionListResponse>(
          this as PositionListResponse, _$identity);

  /// Serializes this PositionListResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionListResponse &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality()
                .equals(other.crossEquities, crossEquities));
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
      const DeepCollectionEquality().hash(crossEquities));

  @override
  String toString() {
    return 'PositionListResponse(pageSize: $pageSize, pageNum: $pageNum, count: $count, pageCount: $pageCount, data: $data, crossEquities: $crossEquities)';
  }
}

/// @nodoc
abstract mixin class $PositionListResponseCopyWith<$Res> {
  factory $PositionListResponseCopyWith(PositionListResponse value,
          $Res Function(PositionListResponse) _then) =
      _$PositionListResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'data') List<PositionItem>? data,
      @JsonKey(name: 'cross_equities') List<CrossEquitiesItem>? crossEquities});
}

/// @nodoc
class _$PositionListResponseCopyWithImpl<$Res>
    implements $PositionListResponseCopyWith<$Res> {
  _$PositionListResponseCopyWithImpl(this._self, this._then);

  final PositionListResponse _self;
  final $Res Function(PositionListResponse) _then;

  /// Create a copy of PositionListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageSize = freezed,
    Object? pageNum = freezed,
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? data = freezed,
    Object? crossEquities = freezed,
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
              as List<PositionItem>?,
      crossEquities: freezed == crossEquities
          ? _self.crossEquities
          : crossEquities // ignore: cast_nullable_to_non_nullable
              as List<CrossEquitiesItem>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PositionListResponse].
extension PositionListResponsePatterns on PositionListResponse {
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
    TResult Function(_PositionListResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse() when $default != null:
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
    TResult Function(_PositionListResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse():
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
    TResult? Function(_PositionListResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse() when $default != null:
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
            @JsonKey(name: 'data') List<PositionItem>? data,
            @JsonKey(name: 'cross_equities')
            List<CrossEquitiesItem>? crossEquities)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse() when $default != null:
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.crossEquities);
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
            @JsonKey(name: 'data') List<PositionItem>? data,
            @JsonKey(name: 'cross_equities')
            List<CrossEquitiesItem>? crossEquities)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse():
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.crossEquities);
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
            @JsonKey(name: 'data') List<PositionItem>? data,
            @JsonKey(name: 'cross_equities')
            List<CrossEquitiesItem>? crossEquities)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionListResponse() when $default != null:
        return $default(_that.pageSize, _that.pageNum, _that.count,
            _that.pageCount, _that.data, _that.crossEquities);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PositionListResponse implements PositionListResponse {
  const _PositionListResponse(
      {@JsonKey(name: 'page_size') this.pageSize,
      @JsonKey(name: 'page_num') this.pageNum,
      @JsonKey(name: 'count') this.count,
      @JsonKey(name: 'page_count') this.pageCount,
      @JsonKey(name: 'data') final List<PositionItem>? data,
      @JsonKey(name: 'cross_equities')
      final List<CrossEquitiesItem>? crossEquities})
      : _data = data,
        _crossEquities = crossEquities;
  factory _PositionListResponse.fromJson(Map<String, dynamic> json) =>
      _$PositionListResponseFromJson(json);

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
  final List<PositionItem>? _data;
  @override
  @JsonKey(name: 'data')
  List<PositionItem>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CrossEquitiesItem>? _crossEquities;
  @override
  @JsonKey(name: 'cross_equities')
  List<CrossEquitiesItem>? get crossEquities {
    final value = _crossEquities;
    if (value == null) return null;
    if (_crossEquities is EqualUnmodifiableListView) return _crossEquities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of PositionListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PositionListResponseCopyWith<_PositionListResponse> get copyWith =>
      __$PositionListResponseCopyWithImpl<_PositionListResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PositionListResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PositionListResponse &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNum, pageNum) || other.pageNum == pageNum) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality()
                .equals(other._crossEquities, _crossEquities));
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
      const DeepCollectionEquality().hash(_crossEquities));

  @override
  String toString() {
    return 'PositionListResponse(pageSize: $pageSize, pageNum: $pageNum, count: $count, pageCount: $pageCount, data: $data, crossEquities: $crossEquities)';
  }
}

/// @nodoc
abstract mixin class _$PositionListResponseCopyWith<$Res>
    implements $PositionListResponseCopyWith<$Res> {
  factory _$PositionListResponseCopyWith(_PositionListResponse value,
          $Res Function(_PositionListResponse) _then) =
      __$PositionListResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_num') int? pageNum,
      @JsonKey(name: 'count') int? count,
      @JsonKey(name: 'page_count') int? pageCount,
      @JsonKey(name: 'data') List<PositionItem>? data,
      @JsonKey(name: 'cross_equities') List<CrossEquitiesItem>? crossEquities});
}

/// @nodoc
class __$PositionListResponseCopyWithImpl<$Res>
    implements _$PositionListResponseCopyWith<$Res> {
  __$PositionListResponseCopyWithImpl(this._self, this._then);

  final _PositionListResponse _self;
  final $Res Function(_PositionListResponse) _then;

  /// Create a copy of PositionListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pageSize = freezed,
    Object? pageNum = freezed,
    Object? count = freezed,
    Object? pageCount = freezed,
    Object? data = freezed,
    Object? crossEquities = freezed,
  }) {
    return _then(_PositionListResponse(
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
              as List<PositionItem>?,
      crossEquities: freezed == crossEquities
          ? _self._crossEquities
          : crossEquities // ignore: cast_nullable_to_non_nullable
              as List<CrossEquitiesItem>?,
    ));
  }
}

// dart format on
