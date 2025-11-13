import 'dart:async';
import 'dart:io';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/env.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/domain/user/entities/account_info.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:iginx/domain/user/usecase/get_account_info_use_case.dart';
import 'package:iginx/domain/user/usecase/get_future_flag_use_case.dart';
import 'package:iginx/domain/user/usecase/is_login_use_case.dart';
import 'package:iginx/domain/user/usecase/set_future_flag_end_use_case.dart';
import 'package:iginx/service/user_assets_service.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:iginx/ui/quick_survey/dialog/quick_survey_dialog.dart';
import 'package:iginx/ui/settings/bloc/account_event.dart';
import 'package:iginx/ui/settings/bloc/account_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final GetFutureFlagUseCase _getFutureFlagUseCase;
  final SetFutureFlagEndUseCase _setFutureFlagEndUseCase;
  final IsLoginUseCase _isLoginUseCase;
  final GetAccountInfoUseCase _getAccountInfoUseCase;
  StreamSubscription<UserAssets>? _userAssetSubscription;

  AccountBloc()
      : _getFutureFlagUseCase = getIt<GetFutureFlagUseCase>(),
        _setFutureFlagEndUseCase = getIt<SetFutureFlagEndUseCase>(),
        _isLoginUseCase = getIt<IsLoginUseCase>(),
        _getAccountInfoUseCase = getIt<GetAccountInfoUseCase>(),
        super(AccountState()) {
    on<Initialize>(_onInitialize);
    on<RefreshUserAssets>(_onRefreshUserAssets);
    on<UserAssetsUpdated>(_onUserAssetsUpdated);
    on<GetAccountInfo>(_onGetAccountInfo);
    on<GetIsLogin>(_onGetIsLogin);
    on<RefreshAccountInfo>(_onRefreshAccountInfo);
    on<UploadFutureFlag>(_onUploadFutureFlag);

    add(AccountEvent.initial());
    add(AccountEvent.refreshAccountInfo());
  }

  @override
  Future<void> close() {
    _userAssetSubscription?.cancel();
    return super.close();
  }

  Future<void> _onInitialize(Initialize event, Emitter<AccountState> emit) async {
    _userAssetSubscription?.cancel();
    _userAssetSubscription = getIt<UserAssetsService>()
        .userAssetStream
        .stream
        .listen((assets) => add(AccountEvent.userAssetsUpdated(assets)));

    _uploadFutureFlag();
  }

  Future<void> _uploadFutureFlag() async {
    if (Platform.isIOS && (Env.isProd || Env.isV2)) {
      _setFutureFlagEndUseCase.call(params: null);
      if (state.isLogin) {
        add(AccountEvent.uploadFutureFlag(state.accountInfo.address == Env.address));
      } else {
        add(AccountEvent.uploadFutureFlag(await _getFutureFlagUseCase.call(params: (flag) {
          if (state.isLogin) {
            add(AccountEvent.uploadFutureFlag(state.accountInfo.address == Env.address));
          } else {
            add(AccountEvent.uploadFutureFlag(flag));
          }
        })));
      }
    } else {
      add(AccountEvent.uploadFutureFlag(false));
    }
  }

  Future<void> _quickSurvey() async {
    /// 是否提示问卷调查
    if (state.accountInfo.canSurvey == true) {
      QuickSurveyDialog.show();
    }
  }

  Future<void> _onRefreshUserAssets(RefreshUserAssets event, Emitter<AccountState> emit) async {
    emit(state.copyWith(hasLoadingUserAssets: true));
    await getIt<UserAssetsService>().forceRefreshCache();
  }

  Future<void> _onUserAssetsUpdated(UserAssetsUpdated event, Emitter<AccountState> emit) async {
    final list = event.userAssets.list ?? [];

    String totalBalance = list
        .where((e) => e.availableBalance != null)
        .map((e) => NumberUtils.multiply(e.coinSubInfo?.price ?? "0", e.availableBalance ?? "0"))
        .fold("0", (sum, price) => NumberUtils.add(sum, price));
    emit(state.copyWith(userAssets: event.userAssets, totalBalance: totalBalance, hasLoadingUserAssets: false));
  }

  Future<void> _onGetAccountInfo(GetAccountInfo event, Emitter<AccountState> emit) async {
    final resp = await _getAccountInfoUseCase.call(params: null);
    resp.fold(
      (failure) => emit(state.copyWith(isLogin: false)),
      (success) {
        emit(state.copyWith(accountInfo: success, isLogin: true));
        _uploadFutureFlag();
        _quickSurvey();
      },
    );
  }

  Future<void> _onGetIsLogin(GetIsLogin event, Emitter<AccountState> emit) async {
    bool isLogin = await _isLoginUseCase.call(params: null);
    emit(state.copyWith(isLogin: isLogin));
  }

  Future<void> _onRefreshAccountInfo(RefreshAccountInfo event, Emitter<AccountState> emit) async {
    add(AccountEvent.getIsLogin());
    bool isLogin = await _isLoginUseCase.call(params: null);
    if (isLogin) {
      add(AccountEvent.getAccountInfo());
      add(AccountEvent.refreshUserAssets());
    } else {
      emit(state.copyWith(userAssets: UserAssets(), totalBalance: "0", accountInfo: AccountInfo(), isLogin: isLogin));
      _uploadFutureFlag();
    }
  }

  Future<void> _onUploadFutureFlag(UploadFutureFlag event, Emitter<AccountState> emit) async {
    emit(state.copyWith(futureFlag: event.flag));
  }
}
