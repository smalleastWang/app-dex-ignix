import 'package:iginx/domain/user/entities/cross_equities_item.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_list_response.freezed.dart';
part 'position_list_response.g.dart';

@freezed
abstract class PositionListResponse with _$PositionListResponse {
  const factory PositionListResponse({
    @JsonKey(name: 'page_size') int? pageSize,
    @JsonKey(name: 'page_num') int? pageNum,
    @JsonKey(name: 'count') int? count,
    @JsonKey(name: 'page_count') int? pageCount,
    @JsonKey(name: 'data') List<PositionItem>? data,
    @JsonKey(name: 'cross_equities') List<CrossEquitiesItem>? crossEquities,
  }) = _PositionListResponse;

  factory PositionListResponse.fromJson(Map<String, Object?> json) => _$PositionListResponseFromJson(json);
}
