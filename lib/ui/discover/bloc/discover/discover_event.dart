import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discover_event.freezed.dart';

@freezed
class DiscoverEvent with _$DiscoverEvent {
  ///
  const factory DiscoverEvent.initialize() = Initialize;

  /// 切换是否隐藏显示 金额
  const factory DiscoverEvent.authSwitchAmount() = AuthSwitchAmount;

  /// 切换是否展示 广告信息
  const factory DiscoverEvent.hiddenAdv({bool? isHidden}) = HiddenAdv;

  const factory DiscoverEvent.mergeAdv({bool? isMerge}) = MergeAdv;

  const factory DiscoverEvent.hiddenTradingCurve({bool? isTradingCurve}) = HiddenTradingCurve;

  ///
  const factory DiscoverEvent.innovationConfirmAlert(bool isDontShowAgain) = InnovationConfirmAlert;

  /// 获取成交数据
  const factory DiscoverEvent.pairsUpdated(List<PairListItem> pairs) = PairsUpdated;

  /// 获取收藏数据
  const factory DiscoverEvent.favoritesUpdated(List<PairListItem> favorites) = FavoritesUpdated;

  /// 获取热门数据
  const factory DiscoverEvent.newListingsUpdated(List<PairListItem> newListings) = NewListingsUpdated;

  /// 获取meme数据
  const factory DiscoverEvent.memesUpdated(List<PairListItem> memes) = MemesUpdated;

  /// 获取Innovations数据
  const factory DiscoverEvent.innovationsUpdated(List<PairListItem> innovations) = InnovationsUpdated;

  /// 刷新数据
  const factory DiscoverEvent.reloadAllPairs() = ReloadAllPairs;
  const factory DiscoverEvent.reloadPairs() = ReloadPairs;
  const factory DiscoverEvent.reloadNewListings() = ReloadNewListings;
  const factory DiscoverEvent.reloadMemes() = ReloadMemes;
  const factory DiscoverEvent.reloadInnovations() = ReloadInnovations;


  const factory DiscoverEvent.searchTermChanged(String searchTerm) = SearchTermChanged;

  /// 获取成交数据
  const factory DiscoverEvent.getHomePairs() = GetHomePairs;

  /// 获取公告列表
  const factory DiscoverEvent.getNotices() = GetNotices;
}
