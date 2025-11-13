import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_search_state.freezed.dart';

@freezed
abstract class ProfileSearchState with _$ProfileSearchState {
  const factory ProfileSearchState({
    @Default(TransferActionType.deposit) TransferActionType type,
    @Default(false) bool hasEdit,
    @Default([]) List<String> historys,
    @Default([]) List<PublicCoinItem> trending,
    @Default([]) List<PublicCoinItem> resultsOfTrending,
    @Default([]) List<UserAssetsItem> userAssets,
    @Default([]) List<UserAssetsItem> resultsOfUserAssets,
  }) = _ProfileSearchState;
}
