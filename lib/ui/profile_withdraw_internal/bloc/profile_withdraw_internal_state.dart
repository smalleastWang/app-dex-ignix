import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_internal_state.freezed.dart';

@freezed
abstract class ProfileWithdrawInternalState with _$ProfileWithdrawInternalState {
  const factory ProfileWithdrawInternalState.initial() = Initial;

  const factory ProfileWithdrawInternalState.validUserId() = ValidUserId;

  const factory ProfileWithdrawInternalState.invalidUserId({required String message}) = InvalidUserId;

  const factory ProfileWithdrawInternalState.validAmount() = ValidAmount;

  const factory ProfileWithdrawInternalState.invalidAmount({required String message}) = InvalidAmount;

  const factory ProfileWithdrawInternalState.formValid() = FormValid;

  const factory ProfileWithdrawInternalState.loading() = Loading;

  const factory ProfileWithdrawInternalState.loadingFailure(String message) = LoadingFailure;

  const factory ProfileWithdrawInternalState.transferSuccess() = TransferSuccess;

  const factory ProfileWithdrawInternalState.getWithdrawParam(WithdrawData? withdrawData) = GetWithdrawParam;

  const factory ProfileWithdrawInternalState.uploadReceiveAmount(String? receiveAmount) = UploadReceiveAmount;
}
