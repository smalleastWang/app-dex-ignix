import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_qr_event.freezed.dart';

@freezed
abstract class ProfileWithdrawQrEvent with _$ProfileWithdrawQrEvent {
  const factory ProfileWithdrawQrEvent.uploadCameraPermission() = UploadCameraPermission;
}
