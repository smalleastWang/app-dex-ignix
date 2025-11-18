import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/domain/user/usecase/logout_use_case.dart';
import 'package:ignix/domain/user/usecase/save_has_seen_welcome_use_case.dart';
import 'package:ignix/domain/user/usecase/update_user_name_use_case.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_event.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:ignix/ui/settings/bloc/settings_event.dart';
import 'package:ignix/ui/settings/bloc/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final LogoutUseCase _logoutUseCase;
  final UpdateUserNameUseCase _updateUserNameUseCase;
  final SaveHasSeenWelcomeUseCase _saveHasSeenWelcomeUseCase;

  SettingsBloc(
    this._logoutUseCase,
    this._updateUserNameUseCase,
    this._saveHasSeenWelcomeUseCase,
  ) : super(SettingsState()) {
    on<InitialUserName>(_onInitialUserName);
    on<ValidateUserName>(_onValidateUserName);
    on<EditUserName>(_onEditUserName);
    on<GetVersionInfo>(_onGetVersionInfo);
    on<LogOut>(_onLogOut);

    add(SettingsEvent.getVersionInfo());
  }

  Future<void> _onInitialUserName(InitialUserName event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(invalidUserNameMessage: null, isFormValid: false));
  }

  Future<void> _onValidateUserName(ValidateUserName event, Emitter<SettingsState> emit) async {
    final trimmedUserName = event.userName.trim();

    if (trimmedUserName.isEmpty) {
      emit(state.copyWith(invalidUserNameMessage: event.emptyUserNameMessage, isFormValid: false));
    } else if (!RegExp(r'^[\u4e00-\u9fa5a-zA-Z0-9_.]{1,8}$').hasMatch(trimmedUserName)) {
      emit(state.copyWith(invalidUserNameMessage: event.invalidUserNameMessage, isFormValid: false));
    } else {
      emit(state.copyWith(invalidUserNameMessage: null, isFormValid: true));
    }
  }

  Future<void> _onEditUserName(EditUserName event, Emitter<SettingsState> emit) async {
    final resp = await _updateUserNameUseCase.call(params: event.nickName);
    resp.fold(
      (failure) {
        emit(state.copyWith(invalidUserNameMessage: failure.message));
      },
      (success) {
        event.context.pop();
        event.bloc.add(AccountEvent.refreshAccountInfo());
      },
    );
  }

  Future<void> _onGetVersionInfo(GetVersionInfo event, Emitter<SettingsState> emit) async {
    final packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;

    emit(state.copyWith(version: version));
  }

  Future<void> _onLogOut(LogOut event, Emitter<SettingsState> emit) async {
    await _logoutUseCase.call(params: null);
    await _saveHasSeenWelcomeUseCase.call(params: false);
    event.bloc.add(AccountEvent.refreshAccountInfo());
    getIt<AuthBloc>().add(AuthEvent.logout());
  }
}
