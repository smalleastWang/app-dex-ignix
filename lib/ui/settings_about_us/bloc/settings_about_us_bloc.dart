import 'dart:async';

import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/domain/public/usecase/get_app_info_use_case.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_event.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsAboutUsBloc extends Bloc<SettingsAboutUsEvent, SettingsAboutUsState> {
  final GetAppInfoUseCase _getAppInfoUseCase;

  SettingsAboutUsBloc(
    this._getAppInfoUseCase,
  ) : super(SettingsAboutUsState()) {
    on<GetVersionInfo>(_onGetVersionInfo);
    on<InitializeVersion>(_onInitializeVersion);

    add(SettingsAboutUsEvent.initialize());
  }

  Future<void> _onInitializeVersion(InitializeVersion event, Emitter<SettingsAboutUsState> emit) async {
    String version = await RequestHeadersUtils.getVersionName();
    String code = await RequestHeadersUtils.getVersionCode();
    emit(state.copyWith(oldVersion: "$version ($code)"));
  }

  Future<void> _onGetVersionInfo(GetVersionInfo event, Emitter<SettingsAboutUsState> emit) async {
    emit(state.copyWith(isLoading: true, failureMessage: null));
    String code = await RequestHeadersUtils.getVersionCode();
    final currentVersionCode = int.parse(code);
    final resp = await _getAppInfoUseCase.call(params: null);
    resp.fold(
      (failure) {
        emit(state.copyWith(isLoading: false, failureMessage: failure.message));
      },
      (success) {
        emit(
          state.copyWith(
            appInfo: success,
            isNew: (success.versionCode ?? 0) > currentVersionCode,
            isLoading: false,
            failureMessage: null,
          ),
        );
      },
    );
  }
}
