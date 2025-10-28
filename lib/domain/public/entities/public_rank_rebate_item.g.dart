// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_rank_rebate_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicRankRebateItem _$PublicRankRebateItemFromJson(
        Map<String, dynamic> json) =>
    _PublicRankRebateItem(
      accountId: json['account_id'] as String?,
      referralLevel: (json['referral_level'] as num?)?.toInt(),
      referralNum: (json['referral_num'] as num?)?.toInt(),
      referralRebate: json['referral_rebate'] as String?,
      userName: json['user_name'] as String?,
    );

Map<String, dynamic> _$PublicRankRebateItemToJson(
        _PublicRankRebateItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'referral_level': instance.referralLevel,
      'referral_num': instance.referralNum,
      'referral_rebate': instance.referralRebate,
      'user_name': instance.userName,
    };
