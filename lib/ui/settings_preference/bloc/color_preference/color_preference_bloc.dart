import 'package:iginx/domain/settings/usecase/get_color_preference_use_case.dart';
import 'package:iginx/domain/settings/usecase/set_color_preference_use_case.dart';
import 'package:iginx/ui/settings_preference/bloc/color_preference/color_preference_event.dart';
import 'package:iginx/ui/settings_preference/bloc/color_preference/color_preference_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ColorPreferenceBloc extends Bloc<ColorPreferenceEvent, ColorPreferenceState> {
  final GetColorPreferenceUseCase _getColorPreferenceUseCase;
  final SetColorPreferenceUseCase _setColorPreferenceUseCase;

  ColorPreferenceBloc(
    this._getColorPreferenceUseCase,
    this._setColorPreferenceUseCase,
  ) : super(const ColorPreferenceState()) {
    on<KLineColorInitial>(_onKLineColorInitial);
    on<KLineColor>(_onKLineColor);

    add(KLineColorInitial());
  }

  Future<void> _onKLineColorInitial(KLineColorInitial event, Emitter<ColorPreferenceState> emit) async {
    final color = await _getColorPreferenceUseCase.call(params: null);
    emit(state.copyWith(color: color));
  }

  Future<void> _onKLineColor(KLineColor event, Emitter<ColorPreferenceState> emit) async {
    await _setColorPreferenceUseCase.call(params: event.model);
    emit(state.copyWith(color: event.model));
  }
}
