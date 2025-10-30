// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_chain_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoinChainItem _$CoinChainItemFromJson(Map<String, dynamic> json) =>
    _CoinChainItem(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$CoinChainItemToJson(_CoinChainItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
    };
