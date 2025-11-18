import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_trade_state.freezed.dart';

@freezed
abstract class PublicTradeState with _$PublicTradeState {
  const factory PublicTradeState({
    @Default(true) bool hasLoadingPublicTrades,
    @Default([]) List<PublicTradeItem> publicTrades,
  }) = _PublicTradeState;
}
