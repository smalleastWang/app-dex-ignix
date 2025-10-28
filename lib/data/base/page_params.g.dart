// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageParams _$PageParamsFromJson(Map<String, dynamic> json) => _PageParams(
      pageNumber: (json['page_number'] as num?)?.toInt() ?? 1,
      pageSize: (json['page_size'] as num?)?.toInt() ?? 10,
    );

Map<String, dynamic> _$PageParamsToJson(_PageParams instance) =>
    <String, dynamic>{
      'page_number': instance.pageNumber,
      'page_size': instance.pageSize,
    };
