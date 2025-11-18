import 'package:ignix/domain/settings/usecase/get_language_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_language_use_case.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_event.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  final GetLanguageCodeUseCase _getLanguageCodeUseCase;
  final SetLanguageCodeUseCase _setLanguageUseCase;

  LanguageBloc(
    this._getLanguageCodeUseCase,
    this._setLanguageUseCase,
  ) : super(const LanguageState()) {
    on<LanguageInitial>(_onLanguageInitial);
    on<Language>(_onLanguage);

    add(LanguageInitial());
  }

  Future<void> _onLanguageInitial(LanguageInitial event, Emitter<LanguageState> emit) async {
    final languageCode = await _getLanguageCodeUseCase.call(params: null);
    emit(state.copyWith(languageCode: languageCode));
  }

  Future<void> _onLanguage(Language event, Emitter<LanguageState> emit) async {
    await _setLanguageUseCase.call(params: event.languageCode);
    emit(state.copyWith(languageCode: event.languageCode));
  }
}
