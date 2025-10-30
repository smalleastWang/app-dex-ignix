// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_assets.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserAssets _$UserAssetsFromJson(Map<String, dynamic> json) => _UserAssets(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => UserAssetsItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserAssetsToJson(_UserAssets instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_UserAssetsItem _$UserAssetsItemFromJson(Map<String, dynamic> json) =>
    _UserAssetsItem(
      coinAddress: json['coin_address'] as String?,
      coinCode: json['coin_code'] as String?,
      availableBalance: json['available_balance'] as String?,
      freezeBalance: json['freeze_balance'] as String?,
      maxWithdrawAmount: json['max_withdraw_amount'] as String?,
      simulationBalance: json['simulation_balance'] as String?,
      unPnl: json['un_pnl'] as String?,
      wdFrz: json['wd_frz'] as String?,
      croUnPnl: json['cro_un_pnl'] as String?,
      isolUnPnl: json['isol_un_pnl'] as String?,
      isolFrz: json['isol_frz'] as String?,
      coinName: json['coin_name'] as String?,
      coinSubInfo: json['coin_sub_info'] == null
          ? null
          : CoinSubInfo.fromJson(json['coin_sub_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserAssetsItemToJson(_UserAssetsItem instance) =>
    <String, dynamic>{
      'coin_address': instance.coinAddress,
      'coin_code': instance.coinCode,
      'available_balance': instance.availableBalance,
      'freeze_balance': instance.freezeBalance,
      'max_withdraw_amount': instance.maxWithdrawAmount,
      'simulation_balance': instance.simulationBalance,
      'un_pnl': instance.unPnl,
      'wd_frz': instance.wdFrz,
      'cro_un_pnl': instance.croUnPnl,
      'isol_un_pnl': instance.isolUnPnl,
      'isol_frz': instance.isolFrz,
      'coin_name': instance.coinName,
      'coin_sub_info': instance.coinSubInfo,
    };

_CoinSubInfo _$CoinSubInfoFromJson(Map<String, dynamic> json) => _CoinSubInfo(
      price: json['price'] as String?,
      logo: json['logo'] as String?,
    );

Map<String, dynamic> _$CoinSubInfoToJson(_CoinSubInfo instance) =>
    <String, dynamic>{
      'price': instance.price,
      'logo': instance.logo,
    };
