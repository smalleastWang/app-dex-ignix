import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_state.freezed.dart';

@freezed
abstract class AccountState with _$AccountState {
  const factory AccountState({
    @Default(false) bool isLogin,
    @Default(AccountInfo()) AccountInfo accountInfo,
    @Default(UserAssets()) UserAssets userAssets,
    @Default("0") String totalBalance,
    @Default(true) bool futureFlag,
    @Default(true) bool hasLoadingUserAssets,
  }) = _AccountState;
}
