import 'package:iginx/domain/user/entities/campaign_conf.dart';
import 'package:iginx/domain/user/entities/campaign_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_state.freezed.dart';

@freezed
abstract class CampaignState with _$CampaignState {
  const factory CampaignState({
    @Default(true) bool hasLoading,
    @Default(CampaignConf()) CampaignConf conf,
    @Default(CampaignUser()) CampaignUser user,
  }) = _CampaignState;
}
