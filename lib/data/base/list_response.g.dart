// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListResponse<T> _$ListResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _ListResponse<T>(
      pageSize: (json['page_size'] as num?)?.toInt(),
      pageNum: (json['page_num'] as num?)?.toInt(),
      count: (json['count'] as num?)?.toInt(),
      pageCount: (json['page_count'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)?.map(fromJsonT).toList(),
      list: (json['list'] as List<dynamic>?)?.map(fromJsonT).toList(),
      totalFeeSaved: json['total_fee_saved'] as String?,
    );

Map<String, dynamic> _$ListResponseToJson<T>(
  _ListResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'page_size': instance.pageSize,
      'page_num': instance.pageNum,
      'count': instance.count,
      'page_count': instance.pageCount,
      'data': instance.data?.map(toJsonT).toList(),
      'list': instance.list?.map(toJsonT).toList(),
      'total_fee_saved': instance.totalFeeSaved,
    };
