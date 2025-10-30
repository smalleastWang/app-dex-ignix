// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_coin_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicCoinItem _$PublicCoinItemFromJson(Map<String, dynamic> json) =>
    _PublicCoinItem(
      coinCode: json['coin_code'] as String?,
      chainId: (json['chain_id'] as num?)?.toInt(),
      tokenName: json['token_name'] as String?,
      tokenSlug: json['token_slug'] as String?,
      tokenAddress: json['token_address'] as String?,
      chainName: json['chain_name'] as String?,
      logo: json['logo'] as String?,
      minDeposit: json['min_deposit'] as String?,
    );

Map<String, dynamic> _$PublicCoinItemToJson(_PublicCoinItem instance) =>
    <String, dynamic>{
      'coin_code': instance.coinCode,
      'chain_id': instance.chainId,
      'token_name': instance.tokenName,
      'token_slug': instance.tokenSlug,
      'token_address': instance.tokenAddress,
      'chain_name': instance.chainName,
      'logo': instance.logo,
      'min_deposit': instance.minDeposit,
    };
