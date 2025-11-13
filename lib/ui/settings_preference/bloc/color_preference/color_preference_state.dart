import 'package:iginx/domain/settings/entities/k_line_color_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'color_preference_state.freezed.dart';

@freezed
abstract class ColorPreferenceState with _$ColorPreferenceState {
  const factory ColorPreferenceState({
    @Default(KLineColorModel.greenUp) KLineColorModel color,
  }) = _ColorPreferenceState;
}
