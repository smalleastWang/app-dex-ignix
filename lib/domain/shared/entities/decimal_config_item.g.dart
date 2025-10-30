// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'decimal_config_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DecimalConfigItem _$DecimalConfigItemFromJson(Map<String, dynamic> json) =>
    _DecimalConfigItem(
      coinCode: json['coin_code'] as String?,
      balanceDecimal: (json['balance_decimal'] as num?)?.toInt() ??
          DecimalConfigConstants.defaultBalanceDecimal,
      priceDecimal: (json['price_decimal'] as num?)?.toInt() ??
          DecimalConfigConstants.defaultPriceDecimal,
      coinName: json['coin_name'] as String?,
    );

Map<String, dynamic> _$DecimalConfigItemToJson(_DecimalConfigItem instance) =>
    <String, dynamic>{
      'coin_code': instance.coinCode,
      'balance_decimal': instance.balanceDecimal,
      'price_decimal': instance.priceDecimal,
      'coin_name': instance.coinName,
    };
