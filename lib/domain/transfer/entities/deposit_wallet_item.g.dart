// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_wallet_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DepositWalletItem _$DepositWalletItemFromJson(Map<String, dynamic> json) =>
    _DepositWalletItem(
      chainId: (json['chain_id'] as num?)?.toInt(),
      accountId: (json['account_id'] as num?)?.toInt(),
      address: json['address'] as String?,
      comment: json['comment'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
    );

Map<String, dynamic> _$DepositWalletItemToJson(_DepositWalletItem instance) =>
    <String, dynamic>{
      'chain_id': instance.chainId,
      'account_id': instance.accountId,
      'address': instance.address,
      'comment': instance.comment,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
    };
