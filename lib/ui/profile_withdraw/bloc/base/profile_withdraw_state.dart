import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_state.freezed.dart';

@freezed
abstract class ProfileWithdrawState with _$ProfileWithdrawState {
  const factory ProfileWithdrawState.initial() = Initial;

  const factory ProfileWithdrawState.validAddress() = ValidAddress;

  const factory ProfileWithdrawState.invalidAddress({required String message}) = InvalidAddress;

  const factory ProfileWithdrawState.validAmount() = ValidAmount;

  const factory ProfileWithdrawState.invalidAmount({required String message}) = InvalidAmount;

  const factory ProfileWithdrawState.formValid() = FormValid;

  const factory ProfileWithdrawState.loading() = Loading;

  const factory ProfileWithdrawState.loadingFailure(String message) = LoadingFailure;

  const factory ProfileWithdrawState.transferSuccess() = TransferSuccess;

  const factory ProfileWithdrawState.scanQrResult(String result) = ScanQrResult;

  const factory ProfileWithdrawState.installWithdrawParam(WithdrawData withdrawData) = InstallWithdrawParam;

  const factory ProfileWithdrawState.uploadReceiveAmount(String? receiveAmount) = UploadReceiveAmount;
}
