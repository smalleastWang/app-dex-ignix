import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_event.freezed.dart';

@freezed
class CampaignEvent with _$CampaignEvent {
  const factory CampaignEvent.initialize() = Initialize;
}
