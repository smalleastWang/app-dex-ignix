// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_rank_account_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicRankAccountItem _$PublicRankAccountItemFromJson(
        Map<String, dynamic> json) =>
    _PublicRankAccountItem(
      accountId: json['account_id'] as String?,
      totalSize: json['total_size'] as String?,
      totalPnl: json['total_pnl'] as String?,
      userName: json['user_name'] as String?,
    );

Map<String, dynamic> _$PublicRankAccountItemToJson(
        _PublicRankAccountItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'total_size': instance.totalSize,
      'total_pnl': instance.totalPnl,
      'user_name': instance.userName,
    };
