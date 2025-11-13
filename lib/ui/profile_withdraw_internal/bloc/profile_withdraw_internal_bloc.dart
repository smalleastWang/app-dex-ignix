import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/domain/shared/entities/decimal_config_item.dart';
import 'package:iginx/domain/transfer/entities/withdraw_data.dart';
import 'package:iginx/domain/transfer/req/transfer_req.dart';
import 'package:iginx/domain/transfer/usecase/get_withdraw_param_use_case.dart';
import 'package:iginx/domain/transfer/usecase/withdraw_submit_internal_use_case.dart';
import 'package:iginx/service/decimal_config_service.dart';
import 'package:iginx/service/user_assets_service.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_withdraw_internal_event.dart';
import 'profile_withdraw_internal_state.dart';

class ProfileWithdrawInternalBloc extends Bloc<ProfileWithdrawInternalEvent, ProfileWithdrawInternalState> {
  final GetWithdrawParamUseCase _getWithdrawParamUseCase;
  final WithdrawSubmitInternalUseCase _withdrawSubmitInternalUseCase;

  WithdrawData? _withdrawData;

  bool _isUserIdValid = false;
  bool _isAmountValid = false;

  bool get _isFormValid => _isUserIdValid && _isAmountValid;

  ProfileWithdrawInternalBloc(
    this._getWithdrawParamUseCase,
    this._withdrawSubmitInternalUseCase,
  ) : super(ProfileWithdrawInternalState.initial()) {
    on<Initialize>(_onInitialize);
    on<ValidateUserId>(_onValidateUserId);
    on<ValidateAmount>(_validateAmount);
    on<Transfer>(_transfer);
  }

  Future<void> _onInitialize(Initialize event, Emitter<ProfileWithdrawInternalState> emit) async {
    emit(ProfileWithdrawInternalState.loading());
    final resp = await _getWithdrawParamUseCase.call(params: event.coinCode);
    resp.fold(
      (failure) => emit(ProfileWithdrawInternalState.loadingFailure(failure.message)),
      (success) {
        DecimalConfigItem item = getIt<DecimalConfigService>().queryByPairId(event.coinCode);
        final value = success.availableWithdrawBalance?.formatNumber(decimalDigits: item.balanceDecimal);
        _withdrawData = success.copyWith(availableWithdrawBalance: value);
        emit(ProfileWithdrawInternalState.getWithdrawParam(_withdrawData));
      },
    );
  }

  Future<void> _onValidateUserId(ValidateUserId event, Emitter<ProfileWithdrawInternalState> emit) async {
    final trimmedUserId = event.userId.trim();

    if (trimmedUserId.isEmpty) {
      _isUserIdValid = false;
      emit(ProfileWithdrawInternalState.invalidUserId(message: event.emptyUserIdMessage));
    } else if (!RegExp(r'^[0-9]').hasMatch(trimmedUserId)) {
      _isUserIdValid = false;
      emit(ProfileWithdrawInternalState.invalidUserId(message: event.invalidUserIdMessage));
    } else {
      _isUserIdValid = true;

      if (_isFormValid) {
        emit(ProfileWithdrawInternalState.formValid());
      } else {
        emit(ProfileWithdrawInternalState.validUserId());
      }
    }
  }

  Future<void> _validateAmount(ValidateAmount event, Emitter<ProfileWithdrawInternalState> emit) async {
    final trimmedAmount = event.amount.trim();

    final available = _withdrawData?.availableWithdrawBalance.toDouble ?? 0;
    final inputValue = trimmedAmount.toDouble;

    if (trimmedAmount.isEmpty) {
      _isAmountValid = false;
      emit(ProfileWithdrawInternalState.uploadReceiveAmount(null));
      emit(ProfileWithdrawInternalState.invalidAmount(message: event.emptyAmountMessage));
    } else if (!RegExp(r'^\d').hasMatch(trimmedAmount) || inputValue > available) {
      _isAmountValid = false;
      emit(ProfileWithdrawInternalState.uploadReceiveAmount(null));
      emit(ProfileWithdrawInternalState.invalidAmount(message: event.invalidAmountMessage));
    } else {
      _isAmountValid = true;
      emit(ProfileWithdrawInternalState.uploadReceiveAmount("$inputValue"));

      if (_isFormValid) {
        emit(ProfileWithdrawInternalState.formValid());
      } else {
        emit(ProfileWithdrawInternalState.validAmount());
      }
    }
  }

  Future<void> _transfer(Transfer event, Emitter<ProfileWithdrawInternalState> emit) async {
    emit(ProfileWithdrawInternalState.loading());
    final result = await _withdrawSubmitInternalUseCase.call(
      params: TransferReq(
        amount: event.amount,
        coinCode: event.coinCode,
        toAccountId: event.toAccountId,
        fromAccountId: event.accountId,
      ),
    );
    result.fold(
      (failure) => emit(ProfileWithdrawInternalState.loadingFailure(failure.message)),
      (token) {
        emit(ProfileWithdrawInternalState.transferSuccess());
        getIt<UserAssetsService>().forceRefreshCache();
      },
    );
  }
}
