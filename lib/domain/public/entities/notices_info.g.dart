// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticesInfo _$NoticesInfoFromJson(Map<String, dynamic> json) => _NoticesInfo(
      items: json['list'] == null
          ? null
          : NoticesItems.fromJson(json['list'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NoticesInfoToJson(_NoticesInfo instance) =>
    <String, dynamic>{
      'list': instance.items,
    };

_NoticesItems _$NoticesItemsFromJson(Map<String, dynamic> json) =>
    _NoticesItems(
      billboard: (json['billboard'] as List<dynamic>?)
          ?.map((e) => Billboard.fromJson(e as Map<String, dynamic>))
          .toList(),
      listPair: (json['list_pair'] as List<dynamic>?)
          ?.map((e) => ListPair.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticesItemsToJson(_NoticesItems instance) =>
    <String, dynamic>{
      'billboard': instance.billboard,
      'list_pair': instance.listPair,
    };

_Billboard _$BillboardFromJson(Map<String, dynamic> json) => _Billboard(
      title: json['title'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$BillboardToJson(_Billboard instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
    };

_ListPair _$ListPairFromJson(Map<String, dynamic> json) => _ListPair(
      title: json['title'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$ListPairToJson(_ListPair instance) => <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
    };

_ListPairInfo _$ListPairInfoFromJson(Map<String, dynamic> json) =>
    _ListPairInfo(
      pairId: json['pair_id'] as String?,
      pairName: json['pair_name'] as String?,
      pairLogo: json['pair_logo'] as String?,
    );

Map<String, dynamic> _$ListPairInfoToJson(_ListPairInfo instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'pair_name': instance.pairName,
      'pair_logo': instance.pairLogo,
    };

_BillboardInfo _$BillboardInfoFromJson(Map<String, dynamic> json) =>
    _BillboardInfo(
      text: json['text'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$BillboardInfoToJson(_BillboardInfo instance) =>
    <String, dynamic>{
      'text': instance.text,
      'icon': instance.icon,
    };
