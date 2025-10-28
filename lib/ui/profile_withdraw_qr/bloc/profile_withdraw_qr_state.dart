import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_qr_state.freezed.dart';

@freezed
abstract class ProfileWithdrawQrState with _$ProfileWithdrawQrState {
  const factory ProfileWithdrawQrState.initial() = Initial;

  const factory ProfileWithdrawQrState.granted() = Granted;

  const factory ProfileWithdrawQrState.denied() = Denied;

  const factory ProfileWithdrawQrState.permanentlyDenied() = PermanentlyDenied;
}
