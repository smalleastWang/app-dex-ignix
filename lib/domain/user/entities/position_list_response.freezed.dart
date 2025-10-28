// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
