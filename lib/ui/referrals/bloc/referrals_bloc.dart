import 'dart:async';

import 'package:ignix/core/env.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/set_referral_code_request.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/usecase/get_invitee_list_use_case.dart';
import 'package:ignix/domain/user/usecase/get_rebate_info_use_case.dart';
import 'package:ignix/domain/user/usecase/get_rebate_list_use_case.dart';
import 'package:ignix/domain/user/usecase/set_referral_code_use_case.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import 'referrals_event.dart';
import 'referrals_state.dart';

class ReferralsBloc extends Bloc<ReferralsEvent, ReferralsState> {
  final GetRebateInfoUseCase _getRebateInfoUseCase;
  final GetRebateListUseCase _getRebateListUseCase;
  final GetInviteeListUseCase _getInviteeListUseCase;
  final SetReferralCodeUseCase _setReferralCodeUseCase;

  ReferralsBloc(
      this._getRebateInfoUseCase,
      this._getRebateListUseCase,
      this._getInviteeListUseCase,
      this._setReferralCodeUseCase,) : super(ReferralsState()) {
    on<ReferralsInitial>(_onReferralsInitial);
    on<GetInviteeList>(_onGetInviteeList);
    on<GetRebateHistory>(_onGetRebateHistory);
    on<OpenReferralsManagementDashboardWeb>(_onLaunchUrl);
    on<InitialReferralCode>(_onInitialReferralCode);
    on<ValidateReferralCode>(_onValidateReferralCode);
    on<SetReferralCode>(_onSetReferralCode);

    add(ReferralsEvent.initial());
    add(ReferralsEvent.getInviteeList());
    add(ReferralsEvent.getRebateHistory());
  }

  Future<void> _onReferralsInitial(ReferralsInitial event, Emitter<ReferralsState> emit) async {
    final rebateInfo = await _getRebateInfoUseCase.call(params: null);
    if (rebateInfo.isRight()) {
      final rebateInfoItem = (rebateInfo as Right<Failure, RebateInfoItem>).value;
      emit(state.copyWith(rebateInfo: rebateInfoItem));
    }
  }

  Future<void> _onGetInviteeList(GetInviteeList event, Emitter<ReferralsState> emit) async {
    emit(state.copyWith(hasLoadingInvitee: true));
    final inviteeList = await _getInviteeListUseCase.call(params: null);
    inviteeList.fold(
          (failure) => emit(state.copyWith(hasLoadingInvitee: false)),
          (success) => emit(state.copyWith(inviteeList: success, hasLoadingInvitee: false)),
    );
  }

  Future<void> _onGetRebateHistory(GetRebateHistory event, Emitter<ReferralsState> emit) async {
    emit(state.copyWith(hasLoadingRebate: true));
    final rebateList = await _getRebateListUseCase.call(params: null);
    rebateList.fold(
          (failure) => emit(state.copyWith(hasLoadingRebate: false)),
          (success) => emit(state.copyWith(rebateList: success, hasLoadingRebate: false)),
    );
  }

  Future<void> _onInitialReferralCode(InitialReferralCode event, Emitter<ReferralsState> emit) async {
    emit(state.copyWith(invalidetReferralCodeMessage: null, isFormValid: false));
  }

  Future<void> _onValidateReferralCode(ValidateReferralCode event, Emitter<ReferralsState> emit) async {
    final trimmedReferralCode = event.referralCode.trim();

    if (trimmedReferralCode.isEmpty) {
      emit(state.copyWith(invalidetReferralCodeMessage: event.emptyReferralCodeMessage, isFormValid: false));
    } else if (!RegExp(r'^[a-zA-Z0-9]{8}$').hasMatch(trimmedReferralCode)) {
      emit(state.copyWith(invalidetReferralCodeMessage: event.invalidReferralCodeMessage, isFormValid: false));
    } else {
      emit(state.copyWith(invalidetReferralCodeMessage: null, isFormValid: true));
    }
  }

  Future<void> _onSetReferralCode(SetReferralCode event, Emitter<ReferralsState> emit) async {
    emit(state.copyWith(hasLoadingSetReferralCode: true));
    final accountId = getIt<AccountBloc>().state.accountInfo.thirdParty?.accountId;
    SetReferralCodeRequest params = SetReferralCodeRequest(
      accountId: accountId,
      referralCode: event.code,
    );
    final rebateList = await _setReferralCodeUseCase.call(params: params);
    rebateList.fold(
          (failure) => emit(state.copyWith(invalidetReferralCodeMessage: failure.message, hasLoadingSetReferralCode: false)),
          (success) {
            emit(state.copyWith(hasLoadingSetReferralCode: false));
            event.context.pop();
            add(ReferralsInitial());
          },
    );
  }

  Future<void> _onLaunchUrl(OpenReferralsManagementDashboardWeb event, Emitter<ReferralsState> emit) async {
    final url = Env.referralsManagementDashboardUrl;
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

}
