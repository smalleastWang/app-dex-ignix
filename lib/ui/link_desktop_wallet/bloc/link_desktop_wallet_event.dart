import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_desktop_wallet_event.freezed.dart';

@freezed
abstract class LinkDesktopWalletEvent with _$LinkDesktopWalletEvent {
  const factory LinkDesktopWalletEvent.initialize() = Initialize;

  const factory LinkDesktopWalletEvent.scan({required String code}) = Scan;

  const factory LinkDesktopWalletEvent.linkSuccess() = LinkSuccess;

  const factory LinkDesktopWalletEvent.linkFailure({required String message}) = LinkFailure;
}
