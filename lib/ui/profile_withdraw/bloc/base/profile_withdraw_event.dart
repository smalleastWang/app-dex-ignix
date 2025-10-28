import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_event.freezed.dart';

@freezed
abstract class ProfileWithdrawEvent with _$ProfileWithdrawEvent {
  const factory ProfileWithdrawEvent.initialize({required String coinCode}) = Initialize;

  const factory ProfileWithdrawEvent.uploadChain({int? chainId}) = UploadChain;

  const factory ProfileWithdrawEvent.validateAddress({
    required String address,
    required String emptyAddressMessage,
    required String invalidAddressMessage,
  }) = ValidateAddress;

  const factory ProfileWithdrawEvent.validateAmount({
    required String amount,
    required String emptyAmountMessage,
    required String invalidAmountMessage,
  }) = ValidateAmount;

  const factory ProfileWithdrawEvent.transfer({
    required String coinCode,
    required String amount,
    required int chainId,
    required String targetAddress,
    String? comment,
  }) = Transfer;

  const factory ProfileWithdrawEvent.sendScanQrResult({
    required String result,
  }) = SendScanQrResult;
}
