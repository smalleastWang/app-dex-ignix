import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_submit_req.freezed.dart';
part 'withdraw_submit_req.g.dart';

@freezed
abstract class WithdrawSubmitReq with _$WithdrawSubmitReq {
  const factory WithdrawSubmitReq({
    /// --coincode
    @JsonKey(name: 'symbol') String? symbol,

    /// --提现金额
    @JsonKey(name: 'amount') String? amount,

    /// --选择的链id
    @JsonKey(name: 'chain_id') int? chainId,

    ///   --提现地址
    @JsonKey(name: 'target_address') String? targetAddress,

    /// --这个是针对ton链的 其它链为空
    @JsonKey(name: 'comment') String? comment,
  }) = _WithdrawSubmitReq;

  factory WithdrawSubmitReq.fromJson(Map<String, Object?> json) => _$WithdrawSubmitReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => (this as _WithdrawSubmitReq).toJson();
}
