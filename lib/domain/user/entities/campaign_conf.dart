import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_conf.freezed.dart';
part 'campaign_conf.g.dart';


@freezed
abstract class CampaignConf with _$CampaignConf {
  const factory CampaignConf({
    @JsonKey(name: 'begin_time') String? beginTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'stages') List<Stages>? stages,
  }) = _CampaignConf;

  factory CampaignConf.fromJson(Map<String, Object?> json) => _$CampaignConfFromJson(json);
}

@freezed
abstract class Stages with _$Stages {
  const factory Stages({
    @JsonKey(name: 'stage') int? stage,
    @JsonKey(name: 'deposit') String? deposit,
    @JsonKey(name: 'trade') Trade? trade,
    @JsonKey(name: 'voucher_amount') String? voucherAmount,
  }) = _Stages;

  factory Stages.fromJson(Map<String, Object?> json) => _$StagesFromJson(json);
}

@freezed
abstract class Trade with _$Trade {
  const factory Trade({
    @JsonKey(name: 'count') int? count,
    @JsonKey(name: 'amount') String? amount,
  }) = _Trade;

  factory Trade.fromJson(Map<String, Object?> json) => _$TradeFromJson(json);
}

extension StagesListExtension on List<Stages> {
  Stages? getStage(int stageNumber) {
    try {
      return firstWhere((stage) => stage.stage == stageNumber);
    } catch (e) {
      return null;
    }
  }
}

extension CampaignCampaignConfExtension on CampaignConf {
  bool get isCampaignActive {
    if (beginTime == null || endTime == null) return false;

    try {
      final now = DateTime.now();
      final begin = DateTime.parse(beginTime!);
      final end = DateTime.parse(endTime!);

      return now.isAfter(begin) && now.isBefore(end);
    } catch (e) {
      return false;
    }
  }

  double get totalVoucherAmount {
    return stages?.fold<double>(0, (sum, stage) {
      if (stage.voucherAmount == null) return sum;
      return sum + (double.tryParse(stage.voucherAmount!) ?? 0);
    }) ?? 0;
  }

  String? get lastVoucherAmount {
    return stages?.isEmpty ?? true ? "128" : stages?.last.voucherAmount ?? "128";
  }
}