import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_response.freezed.dart';
part 'list_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ListResponse<T> with _$ListResponse<T> {
  const factory ListResponse({
    @JsonKey(name: 'page_size') int? pageSize,
    @JsonKey(name: 'page_num') int? pageNum,
    @JsonKey(name: 'count') int? count,
    @JsonKey(name: 'page_count') int? pageCount,
    @JsonKey(name: 'data') List<T>? data,
    @JsonKey(name: 'list') List<T>? list,
    @JsonKey(name: 'total_fee_saved') String? totalFeeSaved,

  }) = _ListResponse<T>;

  factory ListResponse.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$ListResponseFromJson(json, fromJsonT);
}
