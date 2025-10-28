import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_data.freezed.dart';
part 'withdraw_data.g.dart';

@freezed
abstract class WithdrawData with _$WithdrawData {
  const factory WithdrawData({
    @JsonKey(name: 'available_balance') String? availableBalance,
    @JsonKey(name: 'fee_rate') String? feeRate,
    @JsonKey(name: 'min_amount') String? minAmount,
    @JsonKey(name: 'max_amount_per_day') String? maxAmountPerDay,
    @JsonKey(name: 'curr_amount') String? currAmount,
    @JsonKey(name: 'available_withdraw_balance') String? availableWithdrawBalance,
    @JsonKey(name: 'max_times_per_day') int? maxTimesPerDay,
    @JsonKey(name: 'curr_times') int? currTimes,
    @JsonKey(name: 'has_position') bool? hasPosition,
    @JsonKey(name: 'un_pnl') String? unPnl,
    @JsonKey(name: 'fee') String? fee,
  }) = _WithdrawData;

  factory WithdrawData.fromJson(Map<String, Object?> json) => _$WithdrawDataFromJson(json);
}
