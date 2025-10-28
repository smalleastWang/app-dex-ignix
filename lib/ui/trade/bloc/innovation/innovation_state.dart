import 'package:Surf/core/extensions/context_ext.dart';
import 'package:Surf/core/utils/fee_mode_utils.dart';
import 'package:Surf/core/utils/open_order_type_utils.dart';
import 'package:Surf/core/utils/order_type_utils.dart';
import 'package:Surf/core/utils/position_mode_utils.dart';
import 'package:Surf/core/utils/position_type_utils.dart';
import 'package:Surf/core/utils/tpsl_type_utils.dart';
import 'package:Surf/domain/market/entities/k_line_item.dart';
import 'package:Surf/domain/pool/entities/pair_config.dart';
import 'package:Surf/domain/user/entities/position_item.dart';
import 'package:Surf/ui/common/bloc/toast/message.dart';
import 'package:Surf/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:Surf/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'innovation_state.freezed.dart';

@freezed
abstract class InnovationState with _$InnovationState {
  const factory InnovationState({
    @Default("") String pairId,
    @Default(false) bool isShowAlert,
    @Default(false) bool isDontShowAgain,
  }) = _InnovationState;
}
