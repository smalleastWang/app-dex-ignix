import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(0) double pnl,
    @Default(false) bool hasHiddenAmounted,
    @Default([]) List<PositionItemWrap> positionsList,
  }) = _ProfileState;
}

@freezed
abstract class PositionItemWrap with _$PositionItemWrap {
  const factory PositionItemWrap({
    required PositionItem position,
    required String roi,
    required String pnl,
  }) = _PositionItemWrap;
}
