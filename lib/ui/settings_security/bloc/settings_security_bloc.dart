import 'package:iginx/domain/settings/usecase/delete_account_related_use_case.dart';
import 'package:iginx/domain/settings/usecase/get_account_related_use_case.dart';
import 'package:iginx/ui/settings_security/bloc/settings_security_event.dart';
import 'package:iginx/ui/settings_security/bloc/settings_security_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsSecurityBloc extends Bloc<SettingsSecurityEvent, SettingsSecurityState> {
  final GetAccountRelatedUseCase _getAccountRelatedUseCase;
  final DeleteAccountRelatedUseCase _deleteAccountRelatedUseCase;

  SettingsSecurityBloc(
    this._getAccountRelatedUseCase,
    this._deleteAccountRelatedUseCase,
  ) : super(const SettingsSecurityState()) {
    on<SecurityInitial>(_onSecurityInitial);
    on<DeleteDevice>(_onDeleteDevice);

    add(SecurityInitial());
  }

  Future<void> _onSecurityInitial(SecurityInitial event, Emitter<SettingsSecurityState> emit) async {
    await _getAccountRelatedUseCase.call(params: null);
    emit(state.copyWith(list: []));
  }

  Future<void> _onDeleteDevice(DeleteDevice event, Emitter<SettingsSecurityState> emit) async {
    await _deleteAccountRelatedUseCase.call(params: event.deviceId);
    add(SecurityInitial());
  }
}
