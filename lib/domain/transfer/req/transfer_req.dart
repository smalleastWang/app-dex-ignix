import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_req.freezed.dart';
part 'transfer_req.g.dart';

@freezed
abstract class TransferReq with _$TransferReq {
  const factory TransferReq({
    @JsonKey(name: 'amount') required String amount,
    @JsonKey(name: 'coin_code') required String coinCode,
    @JsonKey(name: 'from_account_id') required String fromAccountId,
    @JsonKey(name: 'to_account_id') required String toAccountId,
  }) = _TransferReq;

  factory TransferReq.fromJson(Map<String, Object?> json) => _$TransferReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => (this as _TransferReq).toJson();
}
