// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WithdrawData _$WithdrawDataFromJson(Map<String, dynamic> json) =>
    _WithdrawData(
      availableBalance: json['available_balance'] as String?,
      feeRate: json['fee_rate'] as String?,
      minAmount: json['min_amount'] as String?,
      maxAmountPerDay: json['max_amount_per_day'] as String?,
      currAmount: json['curr_amount'] as String?,
      availableWithdrawBalance: json['available_withdraw_balance'] as String?,
      maxTimesPerDay: (json['max_times_per_day'] as num?)?.toInt(),
      currTimes: (json['curr_times'] as num?)?.toInt(),
      hasPosition: json['has_position'] as bool?,
      unPnl: json['un_pnl'] as String?,
      fee: json['fee'] as String?,
    );

Map<String, dynamic> _$WithdrawDataToJson(_WithdrawData instance) =>
    <String, dynamic>{
      'available_balance': instance.availableBalance,
      'fee_rate': instance.feeRate,
      'min_amount': instance.minAmount,
      'max_amount_per_day': instance.maxAmountPerDay,
      'curr_amount': instance.currAmount,
      'available_withdraw_balance': instance.availableWithdrawBalance,
      'max_times_per_day': instance.maxTimesPerDay,
      'curr_times': instance.currTimes,
      'has_position': instance.hasPosition,
      'un_pnl': instance.unPnl,
      'fee': instance.fee,
    };
