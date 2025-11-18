import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_event.freezed.dart';

@freezed
abstract class AccountEvent with _$AccountEvent {
  const factory AccountEvent.initial() = Initialize;

  const factory AccountEvent.refreshUserAssets() = RefreshUserAssets;

  const factory AccountEvent.userAssetsUpdated(UserAssets userAssets) = UserAssetsUpdated;

  const factory AccountEvent.getIsLogin() = GetIsLogin;

  const factory AccountEvent.getAccountInfo() = GetAccountInfo;

  const factory AccountEvent.refreshAccountInfo() = RefreshAccountInfo;

  const factory AccountEvent.uploadFutureFlag(bool flag) = UploadFutureFlag;


}
