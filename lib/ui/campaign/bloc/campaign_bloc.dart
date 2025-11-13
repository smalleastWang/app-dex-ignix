import 'dart:async';

import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/campaign_conf.dart';
import 'package:iginx/domain/user/entities/campaign_user.dart';
import 'package:iginx/domain/user/usecase/get_campaign_conf_use_case.dart';
import 'package:iginx/domain/user/usecase/get_campaign_user_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'campaign_event.dart';
import 'campaign_state.dart';

class CampaignBloc extends Bloc<CampaignEvent, CampaignState> {
  final GetCampaignConfUseCase _getCampaignConfUseCase;
  final GetCampaignUserUseCase _getCampaignUserUseCase;

  CampaignBloc(this._getCampaignConfUseCase,
      this._getCampaignUserUseCase,) : super(const CampaignState()) {
    on<Initialize>(_onInitialize);
  }

  Future<void> _onInitialize(Initialize event, Emitter<CampaignState> emit) async {
    emit(state.copyWith(hasLoading: true));
    final respConf = await _getCampaignConfUseCase.call(params: null);
    final respUser = await _getCampaignUserUseCase.call(params: null);
    if (respConf.isRight() && respUser.isRight()) {
      final conf = (respConf as Right<Failure, CampaignConf>).value;
      final user = (respUser as Right<Failure, CampaignUser>).value;
      emit(state.copyWith(conf: conf, user: user, hasLoading: false));
    }
    else {
      emit(state.copyWith(hasLoading: false));
    }
  }
}
