import 'dart:async';

import 'package:iginx/domain/settings/usecase/get_new_listing_use_case.dart';
import 'package:iginx/domain/settings/usecase/get_position_status_use_case.dart';
import 'package:iginx/domain/settings/usecase/set_new_listing_use_case.dart';
import 'package:iginx/domain/settings/usecase/set_position_status_use_case.dart';
import 'package:iginx/ui/settings_notification/bloc/settings_notification_event.dart';
import 'package:iginx/ui/settings_notification/bloc/settings_notification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsNotificationBloc extends Bloc<SettingsNotificationEvent, SettingsNotificationState> {
  final GetPositionStatusUseCase _getPositionStatusUseCase;
  final SetPositionStatusUseCase _setPositionStatusUseCase;
  final GetNewListingUseCase _getNewListingUseCase;
  final SetNewListingUseCase _setNewListingUseCase;

  SettingsNotificationBloc(
    this._getPositionStatusUseCase,
    this._setPositionStatusUseCase,
    this._getNewListingUseCase,
    this._setNewListingUseCase,
  ) : super(SettingsNotificationState()) {
    on<SettingsNotificationInitial>(_onInitial);
    on<SetPositionStatus>(_onSetPositionStatus);
    on<SetNewListing>(_onSetNewListing);

    add(SettingsNotificationInitial());
  }

  Future<void> _onInitial(SettingsNotificationInitial event, Emitter<SettingsNotificationState> emit) async {
    bool isPositionStatus = await _getPositionStatusUseCase.call(params: null);
    emit(state.copyWith(isPositionStatus: isPositionStatus));

    bool isNewListing = await _getNewListingUseCase.call(params: null);
    emit(state.copyWith(isNewListing: isNewListing));
  }

  Future<void> _onSetPositionStatus(SetPositionStatus event, Emitter<SettingsNotificationState> emit) async {
    _setPositionStatusUseCase.call(params: event.isPositionStatus);
    emit(state.copyWith(isPositionStatus: event.isPositionStatus));
  }

  Future<void> _onSetNewListing(SetNewListing event, Emitter<SettingsNotificationState> emit) async {
    _setNewListingUseCase.call(params: event.isNewListing);
    emit(state.copyWith(isNewListing: event.isNewListing));
  }
}
