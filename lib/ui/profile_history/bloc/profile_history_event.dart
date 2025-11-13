import 'package:iginx/domain/user/entities/assets_record_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_history_event.freezed.dart';

@freezed
class ProfileHistoryEvent with _$ProfileHistoryEvent {
  const factory ProfileHistoryEvent.getAssetsRecordByActions({required AssetsRecordType type}) =
      GetAssetRecordByActions;

  const factory ProfileHistoryEvent.getAssetsRecord({required AssetsRecordType action}) = GetAssetRecord;
}
