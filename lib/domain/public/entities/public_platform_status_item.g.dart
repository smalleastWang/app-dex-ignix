// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_platform_status_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicPlatformStatus _$PublicPlatformStatusFromJson(
        Map<String, dynamic> json) =>
    _PublicPlatformStatus(
      totalTradingVolume: (json['total_trading_volume'] as num?)?.toDouble(),
      totalUsers: (json['total_users'] as num?)?.toDouble(),
      savedFees: (json['saved_fees'] as num?)?.toDouble(),
      userSavedFees: (json['user_saved_fees'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PublicPlatformStatusToJson(
        _PublicPlatformStatus instance) =>
    <String, dynamic>{
      'total_trading_volume': instance.totalTradingVolume,
      'total_users': instance.totalUsers,
      'saved_fees': instance.savedFees,
      'user_saved_fees': instance.userSavedFees,
    };
