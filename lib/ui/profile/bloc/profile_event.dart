import 'package:ignix/ui/profile/bloc/profile_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  ///
  const factory ProfileEvent.initialize() = Initialize;

  const factory ProfileEvent.reloadAccountPositions() = ReloadAccountPositions;

  const factory ProfileEvent.updateAccountPositions({required List<PositionItemWrap> items}) = UpdateAccountPositions;

  /// 切换是否隐藏显示 金额
  const factory ProfileEvent.authSwitchAmount() = AuthSwitchAmount;
}
