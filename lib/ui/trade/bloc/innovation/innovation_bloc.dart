import 'dart:async';

import 'package:iginx/core/constants.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/user/usecase/get_user_selected_innovation_use_case.dart';
import 'package:iginx/domain/user/usecase/get_user_selected_pair_id_use_case.dart';
import 'package:iginx/domain/user/usecase/save_user_selected_innovation_use_case.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/service/innovation_service.dart';
import 'package:iginx/ui/common/shared/ui_alert_dialog.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'innovation_event.dart';
import 'innovation_state.dart';

class InnovationBloc extends Bloc<InnovationEvent, InnovationState> {
  final GetUserSelectedPairIdUseCase _getUserSelectedPairIdUseCase;
  final InnovationService _innovationService;
  final GetUserSelectedInnovationUseCase _getUserSelectedInnovationUseCase;
  final SaveUserSelectedInnovationUseCase _saveUserSelectedInnovationUseCase;

  late String pairId;

  InnovationBloc(
    this._getUserSelectedPairIdUseCase,
    this._innovationService,
    this._getUserSelectedInnovationUseCase,
    this._saveUserSelectedInnovationUseCase,
  ) : super(InnovationState()) {
    on<Initialize>(_onInitialized);
    on<ToggleDontShowAgainAlert>(_onToggleDontShowAgainAlert);
    on<ColseDontShowAgainAlert>(_onColseDontShowAgainAlert);
    on<ConfirmDontShowAgainAlert>(_onConfirmDontShowAgainAlert);
  }

  Future<void> _onInitialized(Initialize event, Emitter<InnovationState> emit) async {
    pairId = event.pairId ?? await _getUserSelectedPairIdUseCase.call(params: null) ?? TradeConfigConstants.defaultBtcUsdtPairId;

    // await _innovationService.reloadAllData();
    final isInnovation = _innovationService.isByPairId(pairId);
    BuildContext? context = event.context;
    if (context != null) {
      if (isInnovation) {
        final isHiddenAlert = await _getUserSelectedInnovationUseCase.call(params: pairId);
        if (isHiddenAlert) {
          if (context.mounted) {
            TradeScreenRoute(pairId: pairId).go(event.context!);
            if (event.isSheet == true) context.pop();
          }
        } else {
          if (context.mounted) {
            UiAlertDialog.show(
              context: context,
              title: context.text.discover_pairs_innovation_zone_risk_alert,
              wContent: BlocProvider.value(
                value: context.read<InnovationBloc>(),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      UiText.text2(
                        context.text.discover_pairs_innovation_zone_risk_alert_info,
                        color: context.colorScheme.onSecondary,
                        height: 1.3,
                        maxLines: 10,
                      ),
                      UiSizeBox.gapVertical(12.w),
                      BlocSelector<InnovationBloc, InnovationState, bool>(
                        selector: (state) => state.isDontShowAgain,
                        builder: (context, isDontShowAgain) {
                          return InkWell(
                            onTap: () => add(InnovationEvent.toggleDontShowAgainAlert()),
                            child: Row(
                              children: [
                                (isDontShowAgain
                                        ? Assets.images_icons_ic_checkbox_check
                                        : Assets.images_icons_ic_checkbox_uncheck)
                                    .svg(
                                  width: 20.w,
                                  height: 20.w,
                                  colorFilter: ColorFilter.mode(
                                    context.colorScheme.onSecondary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                UiText.text2(context.text.discover_pairs_innovation_dont_show_again),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              butDone: context.text.discover_pairs_innovation_confirm_to_procceed,
              onDone: () {
                add(InnovationEvent.confirmDontShowAgainAlert());
                TradeScreenRoute(pairId: pairId).go(context);
                if (event.isSheet == true) context.pop();
                UiAlertDialog.disLoading(context: context);
              },
              isClose: true,
              onClose: () {
                add(InnovationEvent.closeDontShowAgainAlert());
                if (event.isSheet == true) context.pop();
                UiAlertDialog.disLoading(context: context);
              },
            );
          }
          emit(state.copyWith(isShowAlert: !isHiddenAlert));
        }
      } else {
        if (context.mounted) {
          TradeScreenRoute(pairId: pairId).go(context);
          if (event.isSheet == true) context.pop();
        }
      }
    }
  }

  Future<void> _onToggleDontShowAgainAlert(ToggleDontShowAgainAlert event, Emitter<InnovationState> emit) async {
    emit(state.copyWith(isDontShowAgain: !state.isDontShowAgain));
  }

  Future<void> _onColseDontShowAgainAlert(ColseDontShowAgainAlert event, Emitter<InnovationState> emit) async {
    emit(state.copyWith(isShowAlert: false, isDontShowAgain: false));
  }

  Future<void> _onConfirmDontShowAgainAlert(ConfirmDontShowAgainAlert event, Emitter<InnovationState> emit) async {
    if (state.isDontShowAgain) {
      await _saveUserSelectedInnovationUseCase.call(params: pairId);
    }
    emit(state.copyWith(isShowAlert: false, isDontShowAgain: false));
  }
}
