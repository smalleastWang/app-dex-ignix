import 'package:freezed_annotation/freezed_annotation.dart';

part 'deposit_submit_req.freezed.dart';
part 'deposit_submit_req.g.dart';

@freezed
abstract class DepositSubmitReq with _$DepositSubmitReq {
  const factory DepositSubmitReq({
    @JsonKey(name: 'chain_coin_list') required List<ChainCoinReq> list,
  }) = _DepositSubmitReq;

  factory DepositSubmitReq.fromJson(Map<String, Object?> json) => _$DepositSubmitReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => (this as _DepositSubmitReq).toJson();
}

@freezed
abstract class ChainCoinReq with _$ChainCoinReq {
  const factory ChainCoinReq({
    @JsonKey(name: 'chain_id') required int chainId,
    @JsonKey(name: 'coin_code') required String coinCode,
  }) = _ChainCoinReq;

  factory ChainCoinReq.fromJson(Map<String, Object?> json) => _$ChainCoinReqFromJson(json);
}
