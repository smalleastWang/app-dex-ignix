import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_desktop_wallet_state.freezed.dart';

@freezed
abstract class LinkDesktopWalletState with _$LinkDesktopWalletState {
  const factory LinkDesktopWalletState.initial() = Initial;

  const factory LinkDesktopWalletState.failure(String message) = Failure;

  const factory LinkDesktopWalletState.scanning() = Scanning;

  const factory LinkDesktopWalletState.linking() = Linking;

  const factory LinkDesktopWalletState.waiting() = Waiting;

  const factory LinkDesktopWalletState.loginSuccess() = LoginSuccess;

  const factory LinkDesktopWalletState.granted() = Granted;

  const factory LinkDesktopWalletState.denied() = Denied;

  const factory LinkDesktopWalletState.permanentlyDenied() = PermanentlyDenied;
}
