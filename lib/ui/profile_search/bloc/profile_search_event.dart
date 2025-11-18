import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_search_event.freezed.dart';

@freezed
class ProfileSearchEvent with _$ProfileSearchEvent {
  const factory ProfileSearchEvent.initialize({required TransferActionType type, UserAssets? userAssets}) = Initialize;

  const factory ProfileSearchEvent.editStatus({required bool hasEdit}) = EditStatus;

  const factory ProfileSearchEvent.uploadList(List<PublicCoinItem> list) = UploadList;

  const factory ProfileSearchEvent.search(String key) = Search;

  const factory ProfileSearchEvent.loadHistory() = LoadHistory;

  const factory ProfileSearchEvent.deleteHistory() = DeleteHistory;

  const factory ProfileSearchEvent.updateUserAssets({required UserAssets? userAssets}) = UpdateUserAssets;
}
