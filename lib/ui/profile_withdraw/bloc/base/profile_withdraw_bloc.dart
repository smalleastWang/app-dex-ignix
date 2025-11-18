import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/domain/transfer/req/withdraw_submit_req.dart';
import 'package:ignix/domain/transfer/usecase/get_withdraw_param_use_case.dart';
import 'package:ignix/domain/transfer/usecase/withdraw_submit_use_case.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/profile_withdraw/bloc/base/profile_withdraw_event.dart';
import 'package:ignix/ui/profile_withdraw/bloc/base/profile_withdraw_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileWithdrawBloc extends Bloc<ProfileWithdrawEvent, ProfileWithdrawState> {
  final GetWithdrawParamUseCase _getWithdrawParamUseCase;
  final WithdrawSubmitUseCase _withdrawSubmitUseCase;

  String? _coinCode;
  WithdrawData? _withdrawData;

  bool _isAddressValid = false;
  bool _isAmountValid = false;
  bool _isSelectedChain = false;

  bool get _isFormValid => _isAddressValid && _isAmountValid && _isSelectedChain;

  ProfileWithdrawBloc(
    this._getWithdrawParamUseCase,
    this._withdrawSubmitUseCase,
  ) : super(ProfileWithdrawState.initial()) {
    on<Initialize>(_onInitialize);
    on<Transfer>(_onTransfer);

    on<ValidateAddress>(_onValidateAddress);
    on<ValidateAmount>(_onValidateAmount);
    on<UploadChain>(_onUploadChain);
    on<SendScanQrResult>(_onSendScanQrResult);
  }

  Future<void> _onInitialize(Initialize event, Emitter<ProfileWithdrawState> emit) async {
    _coinCode = event.coinCode;
    final param = await _getWithdrawParamUseCase.call(params: _coinCode ?? "");
    param.fold(
      (failure) {},
      (success) {
        DecimalConfigItem item = getIt<DecimalConfigService>().queryByPairId(event.coinCode);
        final value = success.availableWithdrawBalance?.formatNumber(decimalDigits: item.balanceDecimal);
        _withdrawData = success.copyWith(availableWithdrawBalance: value);
        emit(
          ProfileWithdrawState.installWithdrawParam(success),
        );
      },
    );
  }

  Future<void> _onUploadChain(UploadChain event, Emitter<ProfileWithdrawState> emit) async {
    _isSelectedChain = true;
    if (_isFormValid) {
      emit(ProfileWithdrawState.formValid());
    }
  }

  Future<void> _onValidateAddress(ValidateAddress event, Emitter<ProfileWithdrawState> emit) async {
    final trimmedAddress = event.address.trim();

    if (trimmedAddress.isEmpty) {
      _isAddressValid = false;
      emit(ProfileWithdrawState.invalidAddress(message: event.emptyAddressMessage));
    } else if (!RegExp(r'^[a-zA-Z0-9]').hasMatch(trimmedAddress)) {
      _isAddressValid = false;
      emit(ProfileWithdrawState.invalidAddress(message: event.invalidAddressMessage));
    } else {
      _isAddressValid = true;

      if (_isFormValid) {
        emit(ProfileWithdrawState.formValid());
      } else {
        emit(ProfileWithdrawState.validAddress());
      }
    }
  }

  Future<void> _onValidateAmount(ValidateAmount event, Emitter<ProfileWithdrawState> emit) async {
    final trimmedAmount = event.amount.trim();

    final fee = _withdrawData?.fee.toDouble ?? 0;
    final available = _withdrawData?.availableWithdrawBalance.toDouble ?? 0;
    final minAmount = _withdrawData?.minAmount.toDouble ?? 0;
    final inputValue = trimmedAmount.toDouble;

    if (trimmedAmount.isEmpty) {
      _isAmountValid = false;
      emit(ProfileWithdrawState.uploadReceiveAmount(null));
      emit(ProfileWithdrawState.invalidAmount(message: event.emptyAmountMessage));
    } else if (!RegExp(r'^\d').hasMatch(trimmedAmount) ||
        inputValue < fee ||
        inputValue > available ||
        inputValue < minAmount) {
      _isAmountValid = false;
      emit(ProfileWithdrawState.uploadReceiveAmount(null));
      emit(ProfileWithdrawState.invalidAmount(message: event.invalidAmountMessage));
    } else {
      _isAmountValid = true;
      emit(ProfileWithdrawState.uploadReceiveAmount("${inputValue - fee}"));

      if (_isFormValid) {
        emit(ProfileWithdrawState.formValid());
      } else {
        emit(ProfileWithdrawState.validAmount());
      }
    }
  }

  Future<void> _onTransfer(Transfer event, Emitter<ProfileWithdrawState> emit) async {
    final result = await _withdrawSubmitUseCase.call(
      params: WithdrawSubmitReq(
        symbol: event.coinCode,
        amount: event.amount,
        chainId: event.chainId,
        targetAddress: event.targetAddress,
        comment: event.comment,
      ),
    );
    result.fold(
      (failure) => emit(ProfileWithdrawState.loadingFailure(failure.message)),
      (success) {
        emit(ProfileWithdrawState.transferSuccess());
        getIt<UserAssetsService>().forceRefreshCache();
      },
    );
  }

  Future<void> _onSendScanQrResult(SendScanQrResult event, Emitter<ProfileWithdrawState> emit) async {
    emit(ProfileWithdrawState.scanQrResult(event.result));
    add(ProfileWithdrawEvent.validateAddress(
        address: event.result, emptyAddressMessage: "", invalidAddressMessage: ""));
  }
}
