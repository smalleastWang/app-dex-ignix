import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_list_response.freezed.dart';
part 'base_list_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class BaseListResponse<T> with _$BaseListResponse<T> {
  const factory BaseListResponse({
    @JsonKey(name: 'count') int? count,
    @JsonKey(name: 'page_count') int? pageCount,
    @JsonKey(name: 'page_num') int? pageNum,
    @JsonKey(name: 'page_size') int? pageSize,
    @JsonKey(name: 'data') T? data,
  }) = _BaseListResponse<T>;

  factory BaseListResponse.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$BaseListResponseFromJson(json, fromJsonT);
}
