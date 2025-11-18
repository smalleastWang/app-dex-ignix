import 'package:ignix/domain/settings/entities/k_line_color_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'color_preference_event.freezed.dart';

@freezed
class ColorPreferenceEvent with _$ColorPreferenceEvent {
  const factory ColorPreferenceEvent.initial() = KLineColorInitial;

  const factory ColorPreferenceEvent.setKLineColor({required KLineColorModel model}) = KLineColor;
}
