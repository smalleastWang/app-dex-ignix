import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_trade_event.freezed.dart';

@freezed
class PublicTradeEvent with _$PublicTradeEvent {
  ///
  const factory PublicTradeEvent.initialize() = Initialize;

  /// 获取公共交易数据
  const factory PublicTradeEvent.publicTradeUpdated(List<PublicTradeItem> trades) = PublicTradeUpdated;

  /// 刷新数据
  const factory PublicTradeEvent.reloadPublicTrade() = ReloadPublicTrade;
}
