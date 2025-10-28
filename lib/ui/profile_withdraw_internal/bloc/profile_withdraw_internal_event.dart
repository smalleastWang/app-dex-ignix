import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_internal_event.freezed.dart';

@freezed
abstract class ProfileWithdrawInternalEvent with _$ProfileWithdrawInternalEvent {
  const factory ProfileWithdrawInternalEvent.initialize({required String coinCode}) = Initialize;

  const factory ProfileWithdrawInternalEvent.validateUserId({
    required String userId,
    required String emptyUserIdMessage,
    required String invalidUserIdMessage,
  }) = ValidateUserId;

  const factory ProfileWithdrawInternalEvent.validateAmount({
    required String amount,
    required String emptyAmountMessage,
    required String invalidAmountMessage,
  }) = ValidateAmount;

  const factory ProfileWithdrawInternalEvent.transfer({
    required String accountId,
    required String coinCode,
    required String amount,
    required String toAccountId,
  }) = Transfer;
}
