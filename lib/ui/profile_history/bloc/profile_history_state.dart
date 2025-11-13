import 'package:iginx/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:iginx/domain/user/entities/assets_record_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_history_state.freezed.dart';

@freezed
abstract class ProfileHistoryState with _$ProfileHistoryState {
  const factory ProfileHistoryState({
    String? failureMessage,
    @Default([]) List<AssetsRecordItem> deposits,
    @Default([]) List<AssetsRecordItem> withdraws,
    @Default([]) List<AssetsRecordByActionsItem> internalDeposits,
    @Default([]) List<AssetsRecordByActionsItem> internalWithdraws,
    @Default(true) bool hasLoadingDeposits,
    @Default(true) bool hasLoadingWithdraws,
    @Default(true) bool hasLoadingInternalDeposits,
    @Default(true) bool hasLoadingInternalWithdraws,
  }) = _ProfileHistoryState;
}
