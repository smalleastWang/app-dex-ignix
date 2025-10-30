// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'position_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PositionListResponse _$PositionListResponseFromJson(
        Map<String, dynamic> json) =>
    _PositionListResponse(
      pageSize: (json['page_size'] as num?)?.toInt(),
      pageNum: (json['page_num'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      pageCount: (json['page_count'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PositionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      crossEquities: (json['cross_equities'] as List<dynamic>?)
          ?.map((e) => CrossEquitiesItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PositionListResponseToJson(
        _PositionListResponse instance) =>
    <String, dynamic>{
      'page_size': instance.pageSize,
      'page_num': instance.pageNum,
      'count': instance.count,
      'page_count': instance.pageCount,
      'data': instance.data,
      'cross_equities': instance.crossEquities,
    };
